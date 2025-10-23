import UIKit
import Flutter
import UserNotifications
import FirebaseCore
import FirebaseMessaging
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    
    static let sessionService = SessionService()
    
    var appMethodChannel: FlutterMethodChannel?

    var homeScreenMethodChannel: FlutterMethodChannel?
    var orderDetailsScreenMethodChannel: FlutterMethodChannel?
    var technicalSupportScreenMethodChannel: FlutterMethodChannel?
    
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      GMSServices.provideAPIKey("AIzaSyAvPj7DQtMBjAu0qTdQcr-43uLTkyC2YD8")
      
      FirebaseApp.configure()
      
      Messaging.messaging().delegate = self
      
      let controller : FlutterViewController = window?.rootViewController as! FlutterViewController

      self.initializeMethodChannels(binaryMessenger: controller.binaryMessenger)

      appMethodChannel?.setMethodCallHandler({
          (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
          
          switch(call.method) {
          case "get_settings_value":
              let key = call.arguments as! String
              let value = AppDelegate.sessionService.getSettingsValue(key: key)
              
              result(value)
              break
          case "set_settings_value":
              if let args = call.arguments as? Dictionary<String, Any> {
                  let key = args["key"] as! String
                  let value = args["value"]
                  
                  AppDelegate.sessionService.setSettingsValue(key: key, value: value)
                  
                  switch (key) {
                      case "language":
                          let language = value as! String;

                      self.languageHasChanged(language);
                          break
                      case "enable_notifications":
                          let enableNotifications = value as! Bool

                      self.notificationsSettingsChanged(enableNotifications)
                          break
                  default:
                      break
                  }
                  
                  result(true)
              }
              break
          default:
              break
          }
          
      })
      
      if #available(iOS 10.0, *) {
          // For iOS 10 display notification (sent via APNS)
          UNUserNotificationCenter.current().delegate = self
          
          let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
          UNUserNotificationCenter.current().requestAuthorization(
              options: authOptions,
              completionHandler: { _, _ in }
          )
      } else {
          let settings: UIUserNotificationSettings =
              UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
          application.registerUserNotificationSettings(settings)
      }
      
      application.registerForRemoteNotifications()
      
      GeneratedPluginRegistrant.register(with: self)

      return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

    func initializeMethodChannels(binaryMessenger: FlutterBinaryMessenger) {
        appMethodChannel = FlutterMethodChannel(name: "com.humhum.partner/method_channel", binaryMessenger: binaryMessenger)

        homeScreenMethodChannel = FlutterMethodChannel(name: "com.humhum.partner/home_screen_method_channel", binaryMessenger: binaryMessenger)
        orderDetailsScreenMethodChannel = FlutterMethodChannel(name: "com.humhum.partner/order_details_screen_method_channel", binaryMessenger: binaryMessenger)
        technicalSupportScreenMethodChannel = FlutterMethodChannel(name: "com.humhum.partner/technical_support_screen_method_channel", binaryMessenger: binaryMessenger)
    }
    
    func languageHasChanged(_ language: String) {
        switch (language) {
            case Const.ARABIC:
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC)

                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC)
                break
            case Const.ENGLISH:
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC)

                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC)
                break
            default:
                break
        }
    }

    func notificationsSettingsChanged(_ enableNotifications: Bool) {
        let language = AppDelegate.sessionService.getLanguage()

        if (enableNotifications) {
            if (language == Const.ENGLISH) {
                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC)
            } else {
                subscribeToTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC)
            }
        } else {
            if (language == Const.ENGLISH) {
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ENGLISH_TOPIC)
            } else {
                unsubscribeFromTopic(Const.Notifications.ALL_PARTNERS_ARABIC_TOPIC)
            }
        }
    }

    func subscribeToTopic(_ topic: String) {
        Messaging.messaging().subscribe(toTopic: topic)
    }
    
    func unsubscribeFromTopic(_ topic: String) {
        Messaging.messaging().unsubscribe(fromTopic: topic)
    }
    
    override func applicationWillEnterForeground(_ application: UIApplication) {
        super.applicationWillEnterForeground(application)
        
        homeScreenMethodChannel?.invokeMethod("app_will_enter_foreground", arguments: nil)
        orderDetailsScreenMethodChannel?.invokeMethod("app_will_enter_foreground", arguments: nil)
        technicalSupportScreenMethodChannel?.invokeMethod("app_will_enter_foreground", arguments: nil)
    }
}
