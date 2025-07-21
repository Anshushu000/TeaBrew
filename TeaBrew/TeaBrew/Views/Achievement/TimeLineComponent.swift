//
//  TimeLineComponent.swift
//  TeaBrew
//
//  Created by anshu Li on 21/07/25.
//

import SwiftUI

struct TimeLineComponent: View {
    var dateTime = Date.now
    var timeDone = 20
    var isSuccess = Bool()
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 10)
                .frame(width: 350, height: 100)
                .foregroundStyle(.leaf)
                .overlay{
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(lineWidth: 2)
                        .frame(width: 350, height: 100)
                        .foregroundStyle(.text2)
                }
            
            HStack{
                VStack(alignment: .leading){
                    Text(dateTime.formatted(date: .long, time: .omitted))
                        .font(.title)
                        .padding(.bottom, 0.5)
                    Text("\(timeDone)min")
                        .padding(.top, 0.5)
                    
                }
                .padding(.trailing, 40)
                
                VStack{
                    if isSuccess{
                        Image(systemName: "cup.and.heat.waves")
                            .font(.largeTitle)
                        Text("Success")
                            .font(.title2)
                    }else{
                        
                        Image(systemName: "leaf")
                            .font(.largeTitle)
                        Text("Failure")
                            .font(.title2)
                    }
                    
                }
                .padding(.leading, 30)
            }
            
        }
        
            
    }
}

#Preview {
    TimeLineComponent(isSuccess: true)
}
