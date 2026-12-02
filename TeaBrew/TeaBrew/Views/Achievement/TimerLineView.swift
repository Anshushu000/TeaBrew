//
//  TimerLineView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

/// Time Line View
struct TimerLineView: View {
    @ObservedObject var viewModel = CoredataViewModel()
    @ObservedObject var coredataModel: CoredataViewModel
    
    /// Leaf coins needed to delete one record from the history
    private let deleteCost: Int16 = 60
    /// Shows an alert when the user doesn't have enough coins to delete
    @State private var showNotEnoughCoins = false
    
    var body: some View {
        NavigationStack{
            VStack{
                //leaf coins
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("\(coredataModel.coins?.coins ?? 2)")
                        .foregroundStyle(.text2)
                        .bold()
                        .padding(.trailing)
                }
                .padding(.horizontal)
                
                //listed pomodoro component
                List(viewModel.pomodoro){
                    i in
                    TimeLineComponent(pomodoro: i)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        .swipeActions {
                            // Deleting a record costs 60 coins.
                            // Not using `role: .destructive`, because that animates the row away
                            // even when the delete is refused; the red tint keeps the same look.
                            Button {
                                // Use >= so having exactly 60 coins is enough
                                if let coins = coredataModel.coins, coins.coins >= deleteCost{
                                    coredataModel.updateCoins(coins: coins, coinsValue: coins.coins - deleteCost)
                                    viewModel.deletePomodoro(i)
                                    // Reload so the row disappears and the coin count updates
                                    viewModel.getPomodoro()
                                    coredataModel.getCoins()
                                } else {
                                    showNotEnoughCoins = true
                                }
                            } label: {
                                Image(systemName: "trash")
                            }
                            .tint(.red)
                        }
                }
                .scrollContentBackground(.hidden)
                .refreshable {
                    viewModel.getCoins()
                    viewModel.getPomodoro()
                }
            }
            .onAppear(){
                viewModel.getPomodoro()
            }
            .navigationTitle("Time Line")
            .background(Color.background)
            // Tell the user why the record was not deleted
            .alert("Not enough leaf coins", isPresented: $showNotEnoughCoins) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Deleting a record costs \(deleteCost) leaf coins. You have \(coredataModel.coins?.coins ?? 0).")
            }
            // Error haptic when the delete is refused
            .sensoryFeedback(.error, trigger: showNotEnoughCoins) { _, isShowing in isShowing }
        }
    }
}

//#Preview {
//    TimerLineView()
//}
