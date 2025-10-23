package com.humhum.partner.services;

import android.app.PendingIntent;
import android.content.ContentResolver;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;

import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;

import com.google.firebase.messaging.FirebaseMessagingService;
import com.google.firebase.messaging.RemoteMessage;
import com.humhum.partner.R;
import com.humhum.partner.activities.MainActivity;
import com.humhum.partner.misc.Const;
import com.humhum.partner.misc.SessionService;

import java.util.Map;
import java.util.Random;

public class HumHumMessagingService extends FirebaseMessagingService {

    private static final String TAG = HumHumMessagingService.class.getSimpleName();
    private static Random random = new Random();

    private SessionService sessionService;

    @Override
    public void onCreate() {
        super.onCreate();

        sessionService = new SessionService(this);
    }

    @Override
    public void onNewToken(String token) {
        super.onNewToken(token);

        SessionService sessionService = new SessionService(this);
        sessionService.setToken(token);
    }

    @Override
    public void onMessageReceived(RemoteMessage remoteMessage) {
        Log.d(TAG, "From: " + remoteMessage.getFrom());

        if (!sessionService.getEnableNotifications()) {
            return;
        }

        boolean showedNotification;

        if (remoteMessage.getNotification() != null) {
            String link = remoteMessage.getData().get(Const.Notifications.Link);
            String event = remoteMessage.getData().get(Const.Notifications.EVENT);

            showNotification(remoteMessage.getNotification().getTitle(), remoteMessage.getNotification().getBody(),
                    link, event);

            showedNotification = true;
        } else {
            showedNotification = false;
        }

        if (remoteMessage.getData() == null) {
            return;
        }

        Map<String, String> remoteMessageData = remoteMessage.getData();

        String uid = remoteMessageData.get(Const.Notifications.UID);

        if (!TextUtils.isEmpty(uid) && !sessionService.getUid().equals(uid)) {
            return;
        }

        String event = remoteMessageData.get(Const.Notifications.EVENT);

        if (event == null)
            return;

        try {
            Intent intent = new Intent(Const.UPDATE_STATE_ACTION);
            intent.putExtra(Const.Notifications.EVENT, event);

            if (remoteMessageData.containsKey(Const.Notifications.DATA))
                intent.putExtra(Const.Notifications.DATA, remoteMessageData.get(Const.Notifications.DATA));

            sendBroadcast(intent);
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        if (showedNotification) {
            return;
        }

        try {
            if (!remoteMessageData.containsKey(Const.Notifications.TITLE) &&
                    !remoteMessageData.containsKey(Const.Notifications.BODY)) {
                return;
            }

            String title = remoteMessageData.get(Const.Notifications.TITLE);
            String body = remoteMessageData.get(Const.Notifications.BODY);
            String link = remoteMessage.getData().get(Const.Notifications.Link);

            showNotification(title, body, link, event);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private boolean showNotification(String title, String message, String link, String event) {
        try {
            String channelId;
            int soundFile;

            if (event != null && Const.Notifications.CAPTAIN_ACCEPTED_ORDER_EVENT.equals(event)) {
                channelId = Const.NEW_ORDERS_NOTIFICATIONS_CHANNEL;
                soundFile = R.raw.orders_notification;
            } else {
                channelId = Const.APP_NOTIFICATIONS_CHANNEL;
                soundFile = R.raw.notification;
            }

            Uri sound = Uri.parse(ContentResolver.SCHEME_ANDROID_RESOURCE + "://" + getPackageName() + "/" + soundFile);

            NotificationCompat.Builder notificationBuilder = new NotificationCompat.Builder(this, channelId)
                    .setSmallIcon(R.mipmap.ic_notification)
                    .setVibrate(new long[]{100, 500})
                    .setAutoCancel(true)
                    .setStyle(new NotificationCompat.BigTextStyle()
                            .bigText(message))
                    .setSound(sound)
                    .setPriority(NotificationCompat.PRIORITY_HIGH);

            if (title != null) {
                notificationBuilder.setContentTitle(title);
            }

            if (message != null) {
                notificationBuilder.setContentText(message);
            }

            Intent intent;

            if (link != null) {
                intent = new Intent(Intent.ACTION_VIEW, Uri.parse(link));
            } else {
                intent = new Intent(this, MainActivity.class);
            }

            PendingIntent pendingIntent = PendingIntent.getActivity(this, 0, intent, PendingIntent.FLAG_ONE_SHOT | PendingIntent.FLAG_IMMUTABLE);

            notificationBuilder.setContentIntent(pendingIntent);

            NotificationManagerCompat notificationManager = NotificationManagerCompat.from(this);

            int id = random.nextInt(9999 - 1000) + 1000;

            notificationManager.notify(id, notificationBuilder.build());

            return true;
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return false;
    }
}
