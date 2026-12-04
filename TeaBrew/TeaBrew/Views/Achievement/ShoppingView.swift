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
    
    // Prices are defined in TeaKind
    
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
                // Buying logic lives in the view model; the view only shows the result
                ForEach(TeaKind.allCases, id: \.self) { kind in
                    if viewModel.isUnlocked(kind) {
                        ShoppingComponent(isUnlocked: true, teaName: kind.name, value: kind.price)
                    } else {
                        Button(action: {
                            buy(kind)
                        }, label: {
                            ShoppingComponent(isUnlocked: false, teaName: kind.name, value: kind.price)
                        })
                    }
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
    
    /// Asks the view model to buy a tea and shows feedback for the result
    private func buy(_ kind: TeaKind) {
        switch viewModel.buyTea(kind) {
        case .success:
            // Success haptic
            purchaseCount += 1
        case .notEnough(let missing):
            notEnoughCoinsMessage = "You need \(missing) more leaf coins to unlock \(kind.name)."
            showNotEnoughCoins = true
        }
    }
}

#Preview("Shop - few coins") {
    // Tapping a locked tea shows the "not enough coins" alert
    ShoppingView(viewModel: .preview(coins: 50))
}

#Preview("Shop - can buy") {
    ShoppingView(viewModel: .preview(coins: 1200))
}

#Preview("Shop - all unlocked") {
    ShoppingView(viewModel: .preview(coins: 300, unlockAllTeas: true))
}
