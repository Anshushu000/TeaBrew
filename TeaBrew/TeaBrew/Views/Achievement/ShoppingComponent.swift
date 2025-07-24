//
//  ShoppingComponent.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

struct ShoppingComponent: View {
    @State var isLocked: Bool
    
    var body: some View {
        
        ZStack{
            RoundedRectangle(cornerRadius: 10)
                .frame(width: 350, height: 100)
                .foregroundStyle( isLocked ? .leaf : .cinza)
                .overlay{
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(lineWidth: 2)
                        .frame(width: 350, height: 100)
                        .foregroundStyle(.text2)
                }
            
            if isLocked{
                HStack{
                    Image(systemName: "leaf")
                        .foregroundStyle(.text2)
                        .font(.largeTitle)
                        .padding()
                    
                    Text("Green Tea")
                        .foregroundStyle(.text2)
                        .font(.title)
                        .padding(.trailing, 100)
                }
            }
            else{
                HStack{
                    Image(systemName: "leaf")
                        .foregroundStyle(.text2)
                        .font(.largeTitle)
                        .padding()
                    
                    Text("Green Tea")
                        .foregroundStyle(.text2)
                        .font(.title)
                        .padding(.trailing)
                    
                    VStack{
                        Image(systemName: "lock.fill")
                            .font(.title)
                            .padding(.bottom, 0.5)
                            .foregroundStyle(.text1)
                        HStack{
                            Image(systemName: "leaf.fill")
                                .foregroundStyle(.leaf)
                            Text("1000")
                                .foregroundStyle(.text2)
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    ShoppingComponent(isLocked: false)
}
