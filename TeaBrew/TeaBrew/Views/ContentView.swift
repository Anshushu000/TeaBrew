//
//  ContentView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct ContentView: View {
    
    /// The single view model shared by the whole app.
    /// `@StateObject` keeps the same instance alive instead of creating new ones on every update.
    @StateObject private var coreDataViewModel = CoredataViewModel()
    let navigationTitleColor = NavigationTitleColor()
    
    // Default coins / tea are now created in CoredataViewModel.init()
    init() {
        /// TabBar background color
        UITabBar.appearance().backgroundColor = .text1
    }
    
    var body: some View {
        TabView{
            Group{
                TimerView(viewModel: coreDataViewModel)
                    .tabItem{
                        Label("Timer", systemImage: "leaf.fill")
                    }
                
                CalendarView(viewModel: coreDataViewModel)
                    .tabItem{
                        Label("Calendar", systemImage: "laurel.trailing")
                    }

                
                AchievementView(viewModel: coreDataViewModel)
                    .tabItem{
                        Label("Achievement", systemImage: "tree.fill")
                    }
            }
            /// TabBar background color
            .toolbar(.visible, for: .tabBar)
            .toolbarBackground(
                Color.text1,
                for: .tabBar)
        }
    }
}

#Preview {
    ContentView()
}
