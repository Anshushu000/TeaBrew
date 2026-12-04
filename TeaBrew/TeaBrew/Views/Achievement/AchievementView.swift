//
//  AchievementView.swift
//  TeaBrew
//
//  Created by anshu Li on 24/07/25.
//

import SwiftUI

/// Achievement View
///
/// This View dasplay two Navigation Link, Connecting ``ShoppingView`` and ``TimerLineView``
struct AchievementView: View {
    /// same view model (coins)
    @ObservedObject var viewModel: CoredataViewModel
    
    var body: some View {
        NavigationStack{
            VStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .frame(height: 50)
                        .foregroundStyle(.leaf)
                    HStack{
                        Text("Time Line")
                            .foregroundStyle(.text2)
                            .font(.title2)
                            .padding()
                        
                        Spacer()
                        
                        NavigationLink(destination: TimerLineView(viewModel: viewModel),
                                       label: {
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.text2)
                                .font(.title2)
                                .padding()
                        })
                        
                    }
                    .padding(.horizontal)
                }
                .padding(.horizontal)
                .padding(.top)
                
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .frame(height: 50) // flexible width instead of a fixed 350pt
                        .foregroundStyle(.leaf)
                    HStack{
                        Text("Shopping")
                            .foregroundStyle(.text2)
                            .font(.title2)
                            .padding()
                        Spacer()
                        
                        NavigationLink(destination: ShoppingView(viewModel: viewModel), label: {
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.text2)
                                .font(.title2)
                                .padding()
                        })
                        
                    }
                    .padding(.horizontal)
                }
                .padding(.horizontal)
                .padding(.top)
                Spacer()
            }
            .navigationTitle("Achievement")
            .background(Color.background)
            .onAppear(){
                viewModel.getCoins()
            }
        }
    }
}

#Preview("Achievement tab") {
    AchievementView(viewModel: .preview())
}
