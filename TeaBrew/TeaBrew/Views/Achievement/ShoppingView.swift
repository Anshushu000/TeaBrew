//
//  ShoppingView.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

struct ShoppingView: View {
    @State var isLocked = false
    
    @ObservedObject var viewModel: CoredataViewModel
    
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("\(viewModel.coins?.coins ?? 2)")
                        .foregroundStyle(.text2)
                        .bold()
                        .padding(.trailing)
                }
                .padding(.horizontal)
                
                ShoppingComponent(isLocked: viewModel.tea!.greenTea, teaName: "Green Tea", value: 0)
                ShoppingComponent(isLocked: viewModel.tea!.blackTea, teaName: "Black Tea", value: 100)
                ShoppingComponent(isLocked: viewModel.tea!.whiteTea, teaName: "White Tea", value: 1000)
                
                Spacer()
                
            }
            .navigationTitle("Shopping")
            .frame(width: UIScreen.main.bounds.width)
            .background(Color.background)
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
