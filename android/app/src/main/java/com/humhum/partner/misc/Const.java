package com.humhum.partner.misc;

public class Const {

    public static final String APP_NOTIFICATIONS_CHANNEL = "humhum_partner_channel";
    public static final String NEW_ORDERS_NOTIFICATIONS_CHANNEL = "humhum_partner_new_orders_channel";

    public static final String UPDATE_STATE_ACTION = "com.humhum.partner.STATUS_CHANGED_ACTION";

    public static final String ARABIC = "ar";
    public static final String ENGLISH = "en";

    public static class Data {
        private volatile static String SESSION_TOKEN = "";

        public static String getSessionToken() {
            return SESSION_TOKEN;
        }

        public synchronized static void setSessionToken(String sessionToken) {
            SESSION_TOKEN = sessionToken;
        }
    }

    public static class Notifications {
        public static final String ALL_PARTNERS_ARABIC_TOPIC = "all_partners_ar";
        public static final String ALL_PARTNERS_ENGLISH_TOPIC = "all_partners_en";

        public static final String TITLE = "Title";
        public static final String BODY = "Body";
        public static final String EVENT = "Event";
        public static final String DATA = "Data";
        public static final String Link = "Link";
        public static final String UID = "Uid";

        public static final String CAPTAIN_ACCEPTED_ORDER_EVENT = "captain_accepted_order_event";
        public static final String CAPTAIN_PICKED_UP_ORDER_EVENT = "captain_picked_up_order_event";
        public static final String CAPTAIN_FINISHED_ORDER_EVENT = "captain_finished_order_event";
        public static final String CLIENT_CANCELLED_ORDER_EVENT = "client_cancelled_order_event";
        public static final String CAPTAIN_CANCELLED_ORDER_EVENT = "captain_cancelled_order_event";
        public static final String EMPLOYEE_NEW_SUPPORT_CHAT_MESSAGE_EVENT = "employee_new_support_chat_message_event";
    }
}
