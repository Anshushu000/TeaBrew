//
//  ShoppingView.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

/// Shopping View
///
/// Unlock button
/// - If the game coins are greater than the unlocking amount, the coins will be reduced and new tea will be unlocked
struct ShoppingView: View {
    @ObservedObject var viewModel: CoredataViewModel
    
    // Products prices
    let blackTeaValue:Int16 = 100
    let whiteTeaValue:Int16 = 1000
    
    /// Shows an alert when the user doesn't have enough coins
    @State private var showNotEnoughCoins = false
    /// Message shown in the "not enough coins" alert
    @State private var notEnoughCoinsMessage = ""
    /// Changes after every successful purchase to play a success haptic
    @State private var purchaseCount = 0
    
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
                
                //Teas products
                ShoppingComponent(isUnlocked: viewModel.tea?.greenTea ?? true, teaName: "Green Tea", value: 0)
                
                
                // Use optional values instead of `tea!` / `coins!` so a missing record can't crash the app
                if viewModel.tea?.blackTea ?? false{
                    ShoppingComponent(isUnlocked: true, teaName: "Black Tea", value: blackTeaValue)
                } else{
                    Button(action: {
                        buyTea(name: "Black Tea", price: blackTeaValue) { tea in
                            viewModel.updateBlackTea(tea: tea, blackTea: true)
                        }
                    }, label: {
                        ShoppingComponent(isUnlocked: false, teaName: "Black Tea", value: blackTeaValue)
                    })
                }
                
                if viewModel.tea?.whiteTea ?? false {
                    ShoppingComponent(isUnlocked: true, teaName: "White Tea", value: whiteTeaValue)
                } else{
                    Button(action: {
                        buyTea(name: "White Tea", price: whiteTeaValue) { tea in
                            viewModel.updateWhiteTea(tea: tea, whiteTea: true)
                        }
                    }, label: {
                        ShoppingComponent(isUnlocked: false, teaName: "White Tea", value: whiteTeaValue)
                    })
                }
                Spacer()
                
            }
            .navigationTitle("Shopping")
            .frame(maxWidth: .infinity) // no UIScreen
            .background(Color.background)
            .refreshable {
                viewModel.getTea()
                viewModel.getCoins()
                
            }
            .onAppear(){
                viewModel.getTea()
                viewModel.getCoins()
            }
            // Tell the user why nothing was unlocked
            .alert("Not enough leaf coins", isPresented: $showNotEnoughCoins) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(notEnoughCoinsMessage)
            }
            // Haptic feedback: error when the purchase fails, success when a tea is unlocked
            .sensoryFeedback(.error, trigger: showNotEnoughCoins) { _, isShowing in isShowing }
            .sensoryFeedback(.success, trigger: purchaseCount)
        }
    }
    
    /// Tries to unlock a tea with leaf coins.
    ///
    /// - If the balance is at least the price, the coins are spent and the tea is unlocked.
    /// - Otherwise an alert tells the user how many coins are missing.
    /// - Parameters:
    ///   - name: Tea name shown in the alert
    ///   - price: Price in leaf coins
    ///   - unlock: Marks the tea as unlocked in Core Data
    private func buyTea(name: String, price: Int16, unlock: (Tea) -> Void) {
        guard let coins = viewModel.coins, let tea = viewModel.tea else { return }
        
        // Use >= so having exactly the price is enough
        guard coins.coins >= price else {
            notEnoughCoinsMessage = "You need \(price - coins.coins) more leaf coins to unlock \(name)."
            showNotEnoughCoins = true
            return
        }
        
        viewModel.updateCoins(coins: coins, coinsValue: coins.coins - price)
        unlock(tea)
        
        // Reload so the coin count and the unlocked tea update on screen right away
        viewModel.getCoins()
        viewModel.getTea()
        purchaseCount += 1
    }
}

//#Preview {
//    ShoppingView()
//}
