//
//  AppDelegate.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 4/24/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    let LibraryPath = NSSearchPathForDirectoriesInDomains(.libraryDirectory, .userDomainMask, true)[0]
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        
        // デフォルト値
        UserDefaults.standard.register(defaults: ["MyName": "あなた"])
        
        let fileURL = URL(fileURLWithPath: LibraryPath).appendingPathComponent("UserIcon")
        
        let imageData = UIImage(named: "あなた.png")!.pngData()
        
        do {
            //do-catchを使ってるので書込みエラーが起きるとcatchに移ってくれる
            try imageData?.write(to: fileURL, options: .atomic)
            //書き込み成功時の処理
        } catch let error {
            //書き込み失敗時の処理
            print("画像保存失敗 \(error)")
        }
        
        UserDefaults.standard.set("あなた", forKey: "MyName")
        UserDefaults.standard.set("あなた.png", forKey: "MyIcon")
        
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

