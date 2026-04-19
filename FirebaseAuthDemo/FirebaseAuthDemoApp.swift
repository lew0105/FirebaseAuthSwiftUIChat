//
//  FirebaseAuthDemoApp.swift
//  FirebaseAuthDemo
//
//  Created by user289249 on 4/18/26.
//

import SwiftUI

@main
struct FirebaseAuthDemoApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject var authViewModel = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
        }
    }
}
