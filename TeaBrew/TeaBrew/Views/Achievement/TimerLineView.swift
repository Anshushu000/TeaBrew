//
//  TimerLineView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

struct TimerLineView: View {
    @ObservedObject var viewModel = CoredataViewModel()
    
    var body: some View {
        NavigationStack{
            VStack{
                List(viewModel.pomodoro){
                    i in
                        TimeLineComponent(pomodoro: i)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                }
                .scrollContentBackground(.hidden)
                
            }
            .onAppear(){
                viewModel.getPomodoro()
            }
            .navigationTitle("Time Line")
            .background(Color.background)
        }
    }
}

#Preview {
    TimerLineView()
}
