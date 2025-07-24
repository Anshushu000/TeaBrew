//
//  AchievementView.swift
//  TeaBrew
//
//  Created by anshu Li on 24/07/25.
//

import SwiftUI

struct AchievementView: View {
    
    @ObservedObject var viewModel: CoredataViewModel
    
    var body: some View {
        NavigationStack{
            VStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .frame(width: 350, height: 50)
                        .foregroundStyle(.leaf)
                        .overlay{
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(lineWidth: 2)
                                .frame(width: 350, height: 50)
                                .foregroundStyle(.text2)
                        }
                    HStack{
                        Text("Time Line")
                            .foregroundStyle(.text2)
                            .font(.title2)
                            .padding()
                        Spacer()
                        NavigationLink(destination: TimerLineView(), label: {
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
                        .frame(width: 350, height: 50)
                        .foregroundStyle(.leaf)
                        .overlay{
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(lineWidth: 2)
                                .frame(width: 350, height: 50)
                                .foregroundStyle(.text2)
                        }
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

