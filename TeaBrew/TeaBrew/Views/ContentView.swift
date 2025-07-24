//
//  ContentView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct ContentView: View {

    var coreDataViewModel = CoredataViewModel()
    
    init() {
        coreDataViewModel.getCoins()
        if coreDataViewModel.coins == nil {
            coreDataViewModel.createCoins(coinsValue: 0)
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
                .toolbarBackground(.text1, for: .tabBar)
            
            TimerLineView()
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
