//
//  ColorImageView.swift
//  TeaBrew
//
//  Created by anshu Li on 17/07/25.
//

import SwiftUI

struct ColorImageView: View {
    var color : Color
    var isClicked
    
    
    var body: some View {
        Circle()
            .foregroundStyle(color)
            .frame(width: 50)
            .onTapGesture {
                <#code#>
            }
            
       
    }
}

#Preview {
    ColorImageView(color: .tea1)
}
