//
//  BN_BudgetraApp.swift
//  BN-Budgetra
//
//  Created by Simon Bakhanets on 12.02.2026.
//

import SwiftUI

@main
struct BN_BudgetraApp: App {
    @StateObject private var dataService = DataService.shared
    
    var body: some Scene {
        WindowGroup {
            if dataService.hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingView()
            }
        }
    }
}
