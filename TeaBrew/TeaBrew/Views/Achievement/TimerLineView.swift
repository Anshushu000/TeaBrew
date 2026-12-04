//
//  TimerLineView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

/// Time Line View
struct TimerLineView: View {
    /// Shared view model (used to be two separate ones: one for pomodoro, one for coins)
    @ObservedObject var viewModel: CoredataViewModel
    
    /// Leaf coins needed to delete one record (defined in CoinWallet)
    private let deleteCost = CoinWallet.deleteRecordCost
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
                    
                    Text("\(viewModel.coins?.coins ?? 0)")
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
                            Button {
                                // Paying and deleting happen in the view model
                                if case .notEnough = viewModel.deletePomodoroPaying(i) {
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
                Text("Deleting a record costs \(deleteCost) leaf coins. You have \(viewModel.coins?.coins ?? 0).")
            }
            // Error haptic when the delete is refused
            .sensoryFeedback(.error, trigger: showNotEnoughCoins) { _, isShowing in isShowing }
        }
    }
}

#Preview("Time Line") {
    TimerLineView(viewModel: .preview(coins: 200))
}

#Preview("Time Line - empty") {
    TimerLineView(viewModel: .preview(withHistory: false))
}
