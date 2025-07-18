//
//  ColorImageView.swift
//  TeaBrew
//
//  Created by anshu Li on 17/07/25.
//

import SwiftUI

struct MyColor: Identifiable {
    var id: UUID = UUID()
    var collor: String
    var isSelected: Bool = false
}

@Observable
class MyColores{
    var colors: [MyColor] =
    [MyColor(collor: "tea1", isSelected: true),
     MyColor(collor: "tea2"),
     MyColor(collor: "tea3"),
     MyColor(collor: "tea4"),
     MyColor(collor: "tea5"),
     MyColor(collor: "tea6")
    ]
    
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



struct ColorImageView: View {
    var color : String

    
    
    var body: some View {
//        Circle()
//            .foregroundStyle(Color(color))
//            .frame(width: 50)
//            .overlay(
//                Circle()
//                    .stroke(.accent, lineWidth: 5)
//            )
//            .onTapGesture {
//                
//            }

            
       
    }
}

#Preview {
    ColorImageView(color: "tea1")
}
