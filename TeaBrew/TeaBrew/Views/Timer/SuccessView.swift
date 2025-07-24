//
//  SuccessView.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

struct SuccessView: View {
    var body: some View {
            VStack{
                Image("success")
                    .padding()
                Text("Awesome!")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.text1)
                Text("You've successfully brewed a perfect cup of tea -- time to relax and enjoy the moment!")
                    .font(.callout)
                    .foregroundStyle(.text1)
                    .padding()
                    
            }
            .padding()


        
    }
}

#Preview {
    SuccessView()
}
