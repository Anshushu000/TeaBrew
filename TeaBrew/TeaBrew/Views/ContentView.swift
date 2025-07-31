//
//  ContentView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct ContentView: View {
    
    var coreDataViewModel = CoredataViewModel()
    let navigationTitleColor = NavigationTitleColor()
    
    /// Init Coins and Tea. If they don't exist, create one
    init() {
        coreDataViewModel.getCoins()
        coreDataViewModel.getTea()
        if coreDataViewModel.coins == nil {
            coreDataViewModel.createCoins(coinsValue: 0)
        }
        
        if coreDataViewModel.tea == nil {
            coreDataViewModel.createTea(greenTea: true, blackTea: false, whiteTea: false)
        }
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
                
                CalendarView()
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
