//
//  Const.swift
//  Runner
//
//  Created by Mcoder on 3/28/22.
//

class Const {
    static let ARABIC = "ar"
    static let ENGLISH = "en"
    
    final class Data {
        private static var SESSION_TOKEN = ""
        
        private init() {
            
        }
        
        static func getSessionToken() -> String {
            return Data.SESSION_TOKEN
        }
        
        static func setSessionToken(sessionToken: String) {
            Data.SESSION_TOKEN = sessionToken
        }
    }
    
    class Notifications {
        static let ALL_PARTNERS_ARABIC_TOPIC = "all_partners_ar"
        static let ALL_PARTNERS_ENGLISH_TOPIC = "all_partners_en"
        
        static let EVENT = "Event"
        static let DATA = "Data"
        static let UID = "Uid"
        
        static let NOTIFY_ALL_EVENT = "notify_all_event"
        static let NOTIFY_ALL_CAPTAINS_EVENT = "notify_all_captains_event"
        static let NOTIFY_ALL_CLIENTS_EVENT = "notify_all_clients_event"
        static let NOTIFY_CAPTAINS_EVENT = "notify_captains_event"
        static let NOTIFY_CLIENTS_EVENT = "notify_clients_event"
        
        static let CAPTAIN_ACCEPTED_ORDER_EVENT = "captain_accepted_order_event"
        static let CAPTAIN_PICKED_UP_ORDER_EVENT = "captain_picked_up_order_event"
        static let CAPTAIN_FINISHED_ORDER_EVENT = "captain_finished_order_event"
        static let CLIENT_CANCELLED_ORDER_EVENT = "client_cancelled_order_event"
        static let CAPTAIN_CANCELLED_ORDER_EVENT = "captain_cancelled_order_event"
        static let EMPLOYEE_NEW_SUPPORT_CHAT_MESSAGE_EVENT = "employee_new_support_chat_message_event"
    }
}
