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
                        // Only unlock when both records exist and there are enough coins
                        if let coins = viewModel.coins, let tea = viewModel.tea, coins.coins > blackTeaValue{
                            let leafCoins = coins.coins - blackTeaValue
                            viewModel.updateCoins(coins: coins, coinsValue: leafCoins)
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
                        // Only unlock when both records exist and there are enough coins
                        if let coins = viewModel.coins, let tea = viewModel.tea, coins.coins > whiteTeaValue{
                            let leafCoins = coins.coins - whiteTeaValue
                            viewModel.updateCoins(coins: coins, coinsValue: leafCoins)
                            viewModel.updateWhiteTea(tea: tea, whiteTea: true)
                        }
                    }, label: {
                        ShoppingComponent(isUnlocked: false, teaName: "White Tea", value: whiteTeaValue)
                    })
                }
                Spacer()
                
            }
            .navigationTitle("Shopping")
            .frame(width: UIScreen.main.bounds.width)
            .background(Color.background)
            .refreshable {
                viewModel.getTea()
                viewModel.getCoins()
                
            }
            .onAppear(){
                viewModel.getTea()
                viewModel.getCoins()
            }
        }
    }
}

//#Preview {
//    ShoppingView()
//}
