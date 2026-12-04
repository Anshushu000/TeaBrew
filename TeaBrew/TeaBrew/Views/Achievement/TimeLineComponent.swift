//
//  TimeLineComponent.swift
//  TeaBrew
//
//  Created by anshu Li on 21/07/25.
//

import SwiftUI

/// Time Line Component
///
/// Display the end time of ``pomodoro``
struct TimeLineComponent: View {
    @ObservedObject public var pomodoro: Pomodoro
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 10)
                .frame(height: 100) // flexible width instead of a fixed 350pt
                .foregroundStyle( pomodoro.isDone ? .leaf : .failure)
            
            HStack{
                VStack(alignment: .leading){
                    Text(pomodoro.timeDate?.formatted(date: .long, time: .omitted) ?? "")
                        .font(.title)
                        .padding(.bottom, 0.5)
                        .foregroundStyle(.text1)
                    
                    Text(minuteString(from: Int(pomodoro.time)))
                        .padding(.top, 0.5)
                        .foregroundStyle(.text1)
                }
                .padding(.trailing, 40)
                
                VStack{
                    Image(systemName: pomodoro.isDone ? "cup.and.heat.waves" : "leaf")
                        .font(.largeTitle)
                        .foregroundStyle(.text2)
                    
                    Text( pomodoro.isDone ? "Success" : "Failure")
                        .font(.title2)
                        .foregroundStyle(.text2)
                }
                .padding(.leading, 30)
            }
        }
    }
}

#Preview("Record") {
    let viewModel = CoredataViewModel.preview()
    // Shows the success and failure styles
    VStack {
        ForEach(viewModel.pomodoro) { pomodoro in
            TimeLineComponent(pomodoro: pomodoro)
        }
    }
    .padding()
    .background(Color.background)
}
