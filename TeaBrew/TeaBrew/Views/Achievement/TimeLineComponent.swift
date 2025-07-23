//
//  TimeLineComponent.swift
//  TeaBrew
//
//  Created by anshu Li on 21/07/25.
//

import SwiftUI

struct TimeLineComponent: View {
    @ObservedObject public var pomodoro: Pomodoro
    @ObservedObject var viewModel = CoredataViewModel()
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 10)
                .frame(width: 350, height: 100)
                .foregroundStyle( pomodoro.isDone ? .leaf : .cinza)
                .overlay{
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(lineWidth: 2)
                        .frame(width: 350, height: 100)
                        .foregroundStyle(.text2)
                }
            
            HStack{
                VStack(alignment: .leading){
                    Text((pomodoro.timeDate?.formatted(date: .long, time: .omitted))!)
                        .font(.title)
                        .padding(.bottom, 0.5)
                        .foregroundStyle(.text2)

                    Text(minuteString(from: Int(pomodoro.time)))
                        .padding(.top, 0.5)
                        .foregroundStyle(.text2)

                    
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
        .onAppear(){
            viewModel.getPomodoro()
        }
        
            
    }
}

