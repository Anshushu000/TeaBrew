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
        }else if coreDataViewModel.tea == nil {
            coreDataViewModel.createTea(greenTea: true, blackTea: false, whiteTea: false)
        }
    }
    
    var body: some View {
        TabView{
            TimerView(viewModel: coreDataViewModel)
                .tabItem{
                    Label("Timer", systemImage: "leaf.fill")
                }
                .toolbarBackground(.text1, for: .tabBar)
            CalendarView()
                .tabItem{
                    Label("Calendar", systemImage: "laurel.trailing")
                }
                .toolbarBackground(.clear, for: .tabBar)
            
            AchievementView(viewModel: coreDataViewModel)
                .tabItem{
                    Label("Achievement", systemImage: "tree.fill")
                }
                .toolbarBackground(.text1, for: .tabBar)
        }
    }
}

#Preview {
    ContentView()
}
