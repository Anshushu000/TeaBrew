//
//  TimerLineView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

//MARK: - Time Line View
struct TimerLineView: View {
    @ObservedObject var viewModel = CoredataViewModel()
    @ObservedObject var coredataModel: CoredataViewModel
    
    var body: some View {
        NavigationStack{
            VStack{
                //leaf coins
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("\(coredataModel.coins?.coins ?? 2)")
                        .foregroundStyle(.text2)
                        .bold()
                        .padding(.trailing)
                }
                .padding(.horizontal)
                
                //listed pomodoro component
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

//#Preview {
//    TimerLineView()
//}
