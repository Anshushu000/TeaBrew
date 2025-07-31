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
                            //Delete time when the game coin are greater than the 60, then the coins reduce 60 and the pomodoro item deleted
                            Button(role: .destructive) {
                                if coredataModel.coins?.coins ?? 0 > 60{
                                    let leafcoins = (coredataModel.coins!.coins) - 60
                                    coredataModel.updateCoins(coins: coredataModel.coins!, coinsValue: leafcoins)
                                    viewModel.deletePomodoro(i)
                                }
                            } label: {
                                Image(systemName: "trash")
                            }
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
        }
    }
}

//#Preview {
//    TimerLineView()
//}
