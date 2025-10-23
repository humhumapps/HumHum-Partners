package com.humhum.partner.misc;

import android.content.Context;
import android.content.SharedPreferences;

public class SessionService {

    private static final String SESSION_TOKEN = "session_token";

    private static final String TOKEN = "token";

    private static final String ENABLE_NOTIFICATIONS = "enable_notifications";

    private static final String LANGUAGE = "language";

    private static final String IS_FIRST_LAUNCH = "is_first_launch";

    private static final String USER = "user";

    private static final String UID = "uid";

    private final SharedPreferences pref;

    public SessionService(Context context) {
        pref = context.getSharedPreferences("humhum_partner_preferences", Context.MODE_PRIVATE);
    }

    public String getSessionToken() {
        String sessionToken = Const.Data.getSessionToken();

        if (sessionToken != null && !sessionToken.isEmpty()) {
            return sessionToken;
        }

        try {
            sessionToken = pref.getString(SESSION_TOKEN, "");

            sessionToken = sessionToken == null ? "" : sessionToken;

            Const.Data.setSessionToken(sessionToken);
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return sessionToken;
    }

    public void setSessionToken(String sessionToken) {
        Const.Data.setSessionToken(sessionToken);

        try {
            pref.edit().putString(SESSION_TOKEN, sessionToken).apply();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public String getToken() {
        return pref.getString(TOKEN, "");
    }

    public void setToken(String token) {
        pref.edit().putString(TOKEN, token).apply();
    }

    public boolean getEnableNotifications() {
        return pref.getBoolean(ENABLE_NOTIFICATIONS, true);
    }

    public void setEnableNotifications(boolean enableNotifications) {
        pref.edit().putBoolean(ENABLE_NOTIFICATIONS, enableNotifications).apply();
    }

    public String getLanguage() {
        return pref.getString(LANGUAGE, Const.ARABIC);
    }

    public void setLanguage(String uid) {
        pref.edit().putString(LANGUAGE, uid).apply();
    }

    public String getUser() {
        return pref.getString(USER, null);
    }

    public void setUser(String user) {
        pref.edit().putString(USER, user).apply();
    }

    public boolean getIsFirstLaunch() {
        return pref.getBoolean(IS_FIRST_LAUNCH, true);
    }

    public void setIsFirstLaunch(boolean isFirstLaunch) {
        pref.edit().putBoolean(IS_FIRST_LAUNCH, isFirstLaunch).apply();
    }

    public String getUid() {
        return pref.getString(UID, "");
    }

    public void setUid(String uid) {
        pref.edit().putString(UID, uid).apply();
    }

    public Object getSettingsValue(String key) {
        switch (key) {
            case SESSION_TOKEN:
                return getSessionToken();
            case TOKEN:
                return getToken();
            case ENABLE_NOTIFICATIONS:
                return getEnableNotifications();
            case LANGUAGE:
                return getLanguage();
            case IS_FIRST_LAUNCH:
                return getIsFirstLaunch();
            case USER:
                return getUser();
            case UID:
                return getUid();
            default:
                return null;
        }
    }

    public void setSettingsValue(String key, Object value) {
        switch (key) {
            case SESSION_TOKEN:
                setSessionToken((String) value);
                break;
            case TOKEN:
                setToken((String) value);
                break;
            case ENABLE_NOTIFICATIONS:
                setEnableNotifications((boolean) value);
                break;
            case LANGUAGE:
                setLanguage((String) value);
                break;
            case IS_FIRST_LAUNCH:
                setIsFirstLaunch((boolean) value);
                break;
            case USER:
                setUser((String) value);
                break;
            case UID:
                setUid((String) value);
                break;
            default:
                break;
        }
    }

}
