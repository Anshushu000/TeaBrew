//
//  TimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

/// Timer View
struct TimerView: View {
    @State var index = 0
    @State var selectedStudyTime: Double = 600
    @State var selectedRestTime: Double = 300
    @State var selectedTea = 0
    @State private var showingEditTimeSheet: Bool = false
    @ObservedObject var viewModel: CoredataViewModel
    /// Owns the timer state so it survives switching between Study and Rest
    @StateObject private var timerManager = TimerManager()
    
    var body: some View {
        NavigationStack{
            VStack{
                // leaf Coins
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("\(viewModel.coins?.coins ?? 0)")
                        .foregroundStyle(.text2)
                        .bold()
                        .padding(.trailing)
                }
                .padding(.horizontal)
                
                // Custom Picker button
                HStack{
                    Button(action: {
                        self.index = 0
                        
                    }, label: {
                        Text("Study Time")
                            .foregroundStyle(self.index == 0 ? .white : .gray)
                            .bold()
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity) // share the width equally, no UIScreen
                        
                    })
                    .background(self.index == 0 ? .text1 : .clear)
                    .clipShape(Capsule())
                    
                    Button(action: {
                        self.index = 1
                        
                    }, label: {
                        Text("Rest Time")
                            .foregroundStyle(self.index == 1 ? .white : .gray)
                            .bold()
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity) // share the width equally, no UIScreen
                        
                    })
                    .background(self.index == 1 ? .text1 : .clear)
                    .clipShape(Capsule())
                }
                .background(Color.black.opacity(0.1))
                .clipShape(Capsule())
                // Same side margins as before, without reading the screen size
                .padding(.horizontal, 25)
                .padding(.vertical)
                
                
                VStack{
                    if index == 0{
                        StudyTimeView(viewModel: viewModel, timerManager: timerManager, selectedTea: $selectedTea, selectedStudyTime: $selectedStudyTime)
                            .padding()
                        
                    } else{
                        RestTimerView(timerManager: timerManager, selectedTea: $selectedTea, selectedRestTime: $selectedRestTime)
                            .padding()
                    }
                    
                    //Edit Timer
                    HStack{
                        Text("Edit your timer")
                        Image(systemName: "pencil")
                    }
                    .foregroundStyle(.accent)
                    .onTapGesture {
                        showingEditTimeSheet.toggle()
                    }
                }
                .sheet(isPresented: $showingEditTimeSheet){
                    EditTimerView(viewModel: viewModel, selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime, selectedTea: $selectedTea)
                }
                
                Spacer()
            }
            .navigationTitle("Timer")
            .background(Color.background)
            .onAppear(){
                viewModel.getCoins()
            }
        }
        
    }
    
    
}


//#Preview {
//    TimerView()
//}
