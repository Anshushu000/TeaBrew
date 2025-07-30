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
                    
                    if viewModel.tea!.blackTea{
                        ShoppingComponent(isUnlocked: viewModel.tea!.blackTea, teaName: "Black Tea", value: blackTeaValue)
                    } else{
                        Button(action: {
                            if viewModel.coins?.coins ?? 0 > blackTeaValue{
                                let leafCoins = (viewModel.coins!.coins) - blackTeaValue
                                viewModel.updateCoins(coins: viewModel.coins!, coinsValue: leafCoins)
                                viewModel.updateBlackTea(tea: viewModel.tea!, blackTea: true)
                            }
                        }, label: {
                            ShoppingComponent(isUnlocked: viewModel.tea!.blackTea, teaName: "Black Tea", value: blackTeaValue)
                        })
                    }
                    
                    if viewModel.tea!.whiteTea {
                        ShoppingComponent(isUnlocked: viewModel.tea!.whiteTea, teaName: "White Tea", value: whiteTeaValue)
                    } else{
                        Button(action: {
                            if viewModel.coins?.coins ?? 0 > whiteTeaValue{
                                let leafCoins = (viewModel.coins!.coins) - whiteTeaValue
                                viewModel.updateCoins(coins: viewModel.coins!, coinsValue: leafCoins)
                                viewModel.updateWhiteTea(tea: viewModel.tea!, whiteTea: true)
                            }
                        }, label: {
                            ShoppingComponent(isUnlocked: viewModel.tea!.whiteTea, teaName: "White Tea", value: whiteTeaValue)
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
