//
//  FailureView.swift
//  TeaBrew
//
//  Created by anshu Li on 23/07/25.
//

import SwiftUI

//MARK: - Failure View
struct FailureView: View {
    var body: some View {
        VStack{
            Image("failure")
                .padding()
            Text("That's ok!")
                .font(.title)
                .bold()
                .foregroundStyle(.text1)
            Text("One cup didn't go as planned -- take a deep breath, and let's try again.")
                .font(.callout)
                .foregroundStyle(.text1)
                .padding()
                
        }
        .padding()
    }
}

#Preview {
    FailureView()
}
