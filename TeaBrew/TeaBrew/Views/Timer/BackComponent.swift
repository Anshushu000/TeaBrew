//
//  BackComponent.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

// MARK: - Back button component
struct BackComponent: View {
    var body: some View {
        VStack{
            Text("Back")
                .bold()
                .foregroundStyle(.white)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .frame(width: 150, height: 50)
                        .foregroundStyle(.text2)
                )
                .padding(.bottom, 100)
        }
    }
}

#Preview {
    BackComponent()
}
