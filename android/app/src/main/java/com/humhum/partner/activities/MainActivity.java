package com.humhum.partner.activities;

import android.app.NotificationManager;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioAttributes;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.core.app.NotificationChannelCompat;
import androidx.core.app.NotificationManagerCompat;

import com.google.android.gms.maps.MapsInitializer;
import com.google.android.gms.maps.MapsInitializer.Renderer;
import com.google.android.gms.maps.OnMapsSdkInitializedCallback;
import com.google.firebase.messaging.FirebaseMessaging;
import com.humhum.partner.R;
import com.humhum.partner.misc.Const;
import com.humhum.partner.misc.SessionService;

import java.util.HashMap;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity implements OnMapsSdkInitializedCallback {

    private static final String TAG = MainActivity.class.getSimpleName();

    private SessionService sessionService;

    private MethodChannel appMethodChannel;

    private MethodChannel homeScreenMethodChannel;
    private MethodChannel orderDetailsScreenMethodChannel;
    private MethodChannel technicalSupportScreenMethodChannel;

    private BroadcastReceiver statusReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            try {
                String event = intent.getStringExtra(Const.Notifications.EVENT);

                HashMap<String, String> data = new HashMap<>();
                data.put(Const.Notifications.EVENT, event);

                if (intent.getExtras().containsKey(Const.Notifications.DATA)) {
                    data.put(Const.Notifications.DATA, intent.getExtras().getString(Const.Notifications.DATA));
                }

                switch (event) {
                    case Const.Notifications.CAPTAIN_ACCEPTED_ORDER_EVENT:
                        homeScreenMethodChannel.invokeMethod("update_state_event", data);
                        break;
                    case Const.Notifications.CAPTAIN_PICKED_UP_ORDER_EVENT:
                    case Const.Notifications.CAPTAIN_FINISHED_ORDER_EVENT:
                    case Const.Notifications.CLIENT_CANCELLED_ORDER_EVENT:
                    case Const.Notifications.CAPTAIN_CANCELLED_ORDER_EVENT:
                        homeScreenMethodChannel.invokeMethod("update_state_event", data);
                        orderDetailsScreenMethodChannel.invokeMethod("update_state_event", data);
                        break;
                    case Const.Notifications.EMPLOYEE_NEW_SUPPORT_CHAT_MESSAGE_EVENT:
                        technicalSupportScreenMethodChannel.invokeMethod("update_state_event", data);
                        break;
                    default:
                        break;
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    };

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        MapsInitializer.initialize(getApplicationContext(), Renderer.LATEST, this);

        sessionService = new SessionService(this);

        setUpNotifications();

        checkLinkInIntent(getIntent());
    }

    @Override
    public void onMapsSdkInitialized(@NonNull Renderer renderer) {
        if (renderer == Renderer.LATEST) {
            Log.d(TAG, "The latest version of the renderer is used.");
        } else {
            Log.d(TAG, "The legacy version of the renderer is used.");
        }
    }

    @Override
    protected void onNewIntent(@NonNull Intent intent) {
        super.onNewIntent(intent);

        checkLinkInIntent(intent);
    }

    private void checkLinkInIntent(Intent intent) {
        try {
            if (intent != null && intent.getExtras().containsKey("Link")) {
                String link = intent.getStringExtra("Link");

                Intent linkIntent = new Intent(Intent.ACTION_VIEW, Uri.parse(link));

                startActivity(linkIntent);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private void setUpNotifications() {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                createNotificationChannel(Const.APP_NOTIFICATIONS_CHANNEL, getString(R.string.app_name),
                        getString(R.string.channel_description), R.raw.notification);

                createNotificationChannel(Const.NEW_ORDERS_NOTIFICATIONS_CHANNEL, getString(R.string.new_orders),
                        getString(R.string.new_orders_channel_description), R.raw.orders_notification);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        try {
            new Thread(() -> FirebaseMessaging.getInstance().getToken()
                    .addOnSuccessListener((String token) -> sessionService.setToken(token))).start();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private void createNotificationChannel(String id, String name, String description, int soundFile) {
        AudioAttributes audioAttributes = new AudioAttributes.Builder()
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .setUsage(AudioAttributes.USAGE_NOTIFICATION_EVENT)
                .build();

        Uri sound = Uri.parse(ContentResolver.SCHEME_ANDROID_RESOURCE + "://" + getPackageName() + "/" + soundFile);

        NotificationChannelCompat.Builder channel = new NotificationChannelCompat.Builder(id,
                NotificationManager.IMPORTANCE_HIGH)
                .setName(name)
                .setDescription(description).setLightsEnabled(true)
                .setVibrationEnabled(true)
                .setVibrationPattern(new long[]{100, 500})
                .setSound(sound, audioAttributes);

        NotificationManagerCompat notificationManager = NotificationManagerCompat.from(this);
        notificationManager.createNotificationChannel(channel.build());
    }

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        initializeMethodChannels(flutterEngine);

        appMethodChannel.setMethodCallHandler(
                (call, rawResult) -> {
                    switch (call.method) {
                        case "get_settings_value":
                            String getKey = call.arguments();
                            rawResult.success(sessionService.getSettingsValue(getKey));
                            break;
                        case "set_settings_value":
                            String setKey = call.argument("key");
                            Object setValue = call.argument("value");

                            sessionService.setSettingsValue(setKey, setValue);

                            switch (setKey) {
                                case "language":
                                    String language = (String) setValue;

                                    languageHasChanged(language);
                                    break;
                                case "enable_notifications":
                                    boolean enableNotifications = (boolean) setValue;

                                    notificationsSettingsChanged(enableNotifications);
                                    break;
                            }

                            rawResult.success(true);
                            break;
                        case "send_to_background":
                            moveTaskToBack(true);
                            break;
                        default:
                            break;
                    }
                }
        );

        registerReceiver(statusReceiver, new IntentFilter(Const.UPDATE_STATE_ACTION));
    }

    private void initializeMethodChannels(FlutterEngine flutterEngine) {
        appMethodChannel = new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), "com.humhum.partner/method_channel");

        homeScreenMethodChannel = new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), "com.humhum.partner/home_screen_method_channel");
        orderDetailsScreenMethodChannel = new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), "com.humhum.partner/order_details_screen_method_channel");
        technicalSupportScreenMethodChannel = new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), "com.humhum.partner/technical_support_screen_method_channel");
    }

    private void languageHasChanged(String language) {
        switch (language) {
            case Const.ARABIC:
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC);

                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC);
                break;
            case Const.ENGLISH:
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC);

                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC);
                break;
            default:
                break;
        }
    }

    private void notificationsSettingsChanged(boolean enableNotifications) {
        String language = sessionService.getLanguage();

        if (enableNotifications) {
            if (language == Const.ENGLISH) {
                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC);
            } else {
                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC);
            }
        } else {
            if (language == Const.ENGLISH) {
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC);
            } else {
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC);
            }
        }
    }

    private void subscribeToTopic(String topic) {
        try {
            FirebaseMessaging.getInstance().subscribeToTopic(topic);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private void unsubscribeFromTopic(String topic) {
        try {
            FirebaseMessaging.getInstance().unsubscribeFromTopic(topic);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();

        unregisterReceiver(statusReceiver);
    }
}
