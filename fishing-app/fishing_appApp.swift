//
//  fishing_appApp.swift
//  fishing-app
//
//  Created by Paurakh Pyakurel on 09/02/2026.
//

import SwiftUI

@main
struct fishing_appApp: App {
    init() {
        setupAppearance()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
    
    private func setupAppearance() {
        // Customize TabBar appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Theme.Colors.surface)
        
        // Active Item
        let itemAppearance = UITabBarItemAppearance()
        itemAppearance.selected.iconColor = UIColor(Theme.Colors.onSecondaryContainer)
        itemAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(Theme.Colors.onSecondaryContainer)]
        
        // Inactive Item
        itemAppearance.normal.iconColor = UIColor(Theme.Colors.onSurfaceVariant)
        itemAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor(Theme.Colors.onSurfaceVariant)]
        
        appearance.stackedLayoutAppearance = itemAppearance
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}
