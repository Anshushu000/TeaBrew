//
//  ColorImageView.swift
//  TeaBrew
//
//  Created by anshu Li on 17/07/25.
//

import SwiftUI


///Task Color
struct MyColor: Identifiable {
    var id: UUID = UUID()
    var collor: String
    var isSelected: Bool = false
}

/// Color List and functions. The @Observable Macro will observe any properties inside the MyColor instance and trigger necessary SwiftUI redraws if the state changes.
@Observable
class MyColores{
    /// array of ``MyColor``
    var colors: [MyColor] =
    [MyColor(collor: "tea1", isSelected: true),
     MyColor(collor: "tea2"),
     MyColor(collor: "tea3"),
     MyColor(collor: "tea4"),
     MyColor(collor: "tea5"),
     MyColor(collor: "tea6")
    ]
    
    /// Compare selected color to convert isSelected(true/false)
    /// - Parameter color: Receives color selected
    func chooseColor(color:String){
        for  i in colors.indices {
            if colors[i].collor == color{
                colors[i].isSelected = true
            }else{
                colors[i].isSelected = false
            }

        }
    }
}

