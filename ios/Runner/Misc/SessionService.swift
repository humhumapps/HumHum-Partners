//
//  SessionService.swift
//  Runner
//
//  Created by Mcoder on 3/28/22.
//

import Foundation

class SessionService {
    
    private static let SESSION_TOKEN = "session_token"
    
    private static let TOKEN = "token"
    
    private static let ENABLE_NOTIFICATIONS = "enable_notifications"
    
    private static let LANGUAGE = "language"
    
    private static let IS_FIRST_LAUNCH = "is_first_launch"
    
    private static let USER = "user"
    
    private static let UID = "uid"
    
    let pref: UserDefaults
    
    init() {
        pref = UserDefaults.standard
    }
    
    func getSessionToken() -> String? {
        var sessionToken = Const.Data.getSessionToken()
        
        if (!sessionToken.isEmptyOrWhiteSpace) {
            return sessionToken
        }
        
        sessionToken = pref.string(forKey: SessionService.SESSION_TOKEN) ?? ""
        
        Const.Data.setSessionToken(sessionToken: sessionToken)
        
        return sessionToken
    }
    
    func setSessionToken(_ sessionToken: String) {
        Const.Data.setSessionToken(sessionToken: sessionToken)
        
        pref.set(sessionToken, forKey: SessionService.SESSION_TOKEN)
    }
    
    func getToken() -> String? {
        return pref.string(forKey: SessionService.TOKEN)
    }
    
    func setToken(_ token: String?) {
        pref.set(token, forKey: SessionService.TOKEN)
    }
    
    func getEnableNotifications() -> Bool {
        return pref.object(forKey: SessionService.ENABLE_NOTIFICATIONS) as? Bool ?? true
    }
    
    func setEnableNotifications(_ enableNotifications: Bool) {
        pref.set(enableNotifications, forKey: SessionService.ENABLE_NOTIFICATIONS)
    }
    
    func getLanguage() -> String {
        return pref.string(forKey: SessionService.LANGUAGE) ?? Const.ARABIC
    }
    
    func setLanguage(_ language: String) {
        pref.set(language, forKey: SessionService.LANGUAGE)
    }
    
    func getUser() -> String? {
        return pref.string(forKey: SessionService.USER)
    }
    
    func setUser(_ user: String?) {
        pref.set(user, forKey: SessionService.USER)
    }
    
    func getIsFirstLaunch() -> Bool {
        return pref.object(forKey: SessionService.IS_FIRST_LAUNCH) as? Bool ?? true
    }
    
    func setIsFirstLaunch(_ isFirstLaunch: Bool) {
        return pref.set(isFirstLaunch, forKey: SessionService.IS_FIRST_LAUNCH)
    }
    
    func getUid() -> String {
        return pref.string(forKey: SessionService.UID) ?? ""
    }
    
    func setUid(_ uid: String) {
        pref.set(uid, forKey: SessionService.UID)
    }
    
    func getSettingsValue(key: String) -> Any? {
        switch (key) {
        case SessionService.SESSION_TOKEN:
            return self.getSessionToken()
        case SessionService.TOKEN:
            return self.getToken()
        case SessionService.ENABLE_NOTIFICATIONS:
            return self.getEnableNotifications()
        case SessionService.LANGUAGE:
            return self.getLanguage()
        case SessionService.IS_FIRST_LAUNCH:
            return self.getIsFirstLaunch()
        case SessionService.USER:
            return self.getUser()
        case SessionService.UID:
            return self.getUid()
        default:
            return nil
        }
    }
    
    func setSettingsValue(key: String, value: Any?) {
        switch (key) {
        case SessionService.SESSION_TOKEN:
            let sessionToken = value as? String ?? ""
            self.setSessionToken(sessionToken)
            break
        case SessionService.TOKEN:
            self.setToken(value as? String)
            break
        case SessionService.ENABLE_NOTIFICATIONS:
            let enableNotifications = value as? Bool ?? true
            self.setEnableNotifications(enableNotifications)
            break
        case SessionService.LANGUAGE:
            let labguage = value as? String ?? Const.ARABIC
            self.setLanguage(labguage)
            break
        case SessionService.IS_FIRST_LAUNCH:
            let isFirstLaunch = value as? Bool ?? true
            self.setIsFirstLaunch(isFirstLaunch)
            break
        case SessionService.USER:
            self.setUser(value as? String)
            break
        case SessionService.UID:
            let uid = value as? String ?? ""
            self.setUid(uid)
            break
        default:
            break
        }
    }
}
