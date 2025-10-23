//
//  AppDelegate+Extensions.swift
//  Runner
//
//  Created by Mcoder on 3/28/22.
//

import UserNotifications
import FirebaseMessaging
import FirebaseCrashlytics

extension AppDelegate {
    override func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any]) {
        
        handleRemoteMessage(userInfo: userInfo)
    }
    
    override func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        
        handleRemoteMessage(userInfo: userInfo)
        
        completionHandler(UIBackgroundFetchResult.newData)
    }
    
    override func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        Crashlytics.crashlytics().log("Failed to register: \(error)")
    }}

@available(iOS 10, *)
extension AppDelegate {
    // Receive displayed notifications for iOS 10 devices.
    override func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions)
                                -> Void) {
        let userInfo = notification.request.content.userInfo
        
        handleRemoteMessage(userInfo: userInfo)
        
        completionHandler([[.alert, .sound, .badge]])
    }
    
    override func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        
        if let link = response.notification.request.content.userInfo["Link"] as? String, let url = URL(string: link) {
            UIApplication.shared.open(url)
        }
        
        completionHandler()
    }
}

// [END ios_10_message_handling]

extension AppDelegate: MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        AppDelegate.sessionService.setToken(fcmToken)
        
        let language = AppDelegate.sessionService.getLanguage()
        
        languageHasChanged(language)
    }
    
    func handleRemoteMessage(userInfo: [AnyHashable : Any]) {
        do {
            let encodedDictionary = try JSONSerialization.data(withJSONObject: userInfo, options: [])
            print(encodedDictionary)
        } catch {
            print("Json Error: \(error)")
        }
        
        let uid = userInfo[Const.Notifications.UID] as? String
        
        if(!uid.isNilOrEmpty && uid != AppDelegate.sessionService.getUid()) {
            return
        }
        
        guard let event = userInfo[Const.Notifications.EVENT] as? String else {
            return
        }
        
        var notificationData :  [String: Any] = [
            Const.Notifications.EVENT : event
        ]
        
        if let data = userInfo[Const.Notifications.DATA] {
            notificationData[Const.Notifications.DATA] = data
        }

        switch (event) {
            case Const.Notifications.CAPTAIN_ACCEPTED_ORDER_EVENT:
                homeScreenMethodChannel?.invokeMethod("update_state_event", arguments: notificationData)
                break;
            case Const.Notifications.CAPTAIN_PICKED_UP_ORDER_EVENT,
            Const.Notifications.CAPTAIN_FINISHED_ORDER_EVENT,
            Const.Notifications.CLIENT_CANCELLED_ORDER_EVENT,
            Const.Notifications.CAPTAIN_CANCELLED_ORDER_EVENT:
                homeScreenMethodChannel?.invokeMethod("update_state_event", arguments: notificationData)
                orderDetailsScreenMethodChannel?.invokeMethod("update_state_event", arguments: notificationData)
                break;
            case Const.Notifications.EMPLOYEE_NEW_SUPPORT_CHAT_MESSAGE_EVENT:
                technicalSupportScreenMethodChannel?.invokeMethod("update_state_event", arguments: notificationData)
                break;
            default:
                break;
        }
    }
}

