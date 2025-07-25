//
//  ShoppingComponent.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

//MARK: - Shopping Component
struct ShoppingComponent: View {
    @State var isUnlocked: Bool
    var teaName: String
    var value: Int16
    
    var body: some View {
        
        ZStack{
            RoundedRectangle(cornerRadius: 10)
                .frame(width: 350, height: 100)
                .foregroundStyle( isUnlocked ? .leaf : .cinza)
            
            
            HStack{
                Image(systemName: "leaf")
                    .foregroundStyle(.text2)
                    .font(.largeTitle)
                    .padding(.trailing)
                
                Text(teaName)
                    .foregroundStyle(.text2)
                    .font(.title)
                    .padding(.trailing)
                
                ///Locked item
                if !isUnlocked{
                    VStack{
                        Image(systemName: "lock.fill")
                            .font(.title)
                            .padding(.bottom, 0.5)
                            .foregroundStyle(.text1)
                        HStack{
                            Image(systemName: "leaf.fill")
                                .foregroundStyle(.leaf)
                            Text("\(value)")
                                .foregroundStyle(.text2)
                        }
                        .padding(.trailing)
                    }
                }
                
            }
            .padding()
        }
    }
}

#Preview {
    ShoppingComponent(isUnlocked: false, teaName: "Black Tea", value: 1000)
}
