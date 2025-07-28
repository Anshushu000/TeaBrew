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
//    @AppStorage("coins") var coins = 0
    
    @State var selectedStudyTime: Double = 120
    @State var selectedRestTime: Double = 20
    @State private var showingEditTimeSheet: Bool = false
    @ObservedObject var viewModel: CoredataViewModel
    
    var body: some View {
        NavigationStack{
            VStack{
                // leaf Coins
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("\(viewModel.coins?.coins ?? 2)")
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
                            .frame(width: (UIScreen.main.bounds.width - 50)/2)
                        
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
                            .frame(width: (UIScreen.main.bounds.width - 50)/2)
                        
                    })
                    .background(self.index == 1 ? .text1 : .clear)
                    .clipShape(Capsule())
                }
                .background(Color.black.opacity(0.1))
                .clipShape(Capsule())
                .padding(.vertical)
                    
                if index == 0{
                    VStack{
                        StudyTimeView(viewModel: viewModel, selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime)
                            .padding()
                        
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
                        EditTimerView(selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime)
                    }
                    
                } else{
                    VStack{
                        RestTimerView(selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime)
                            .padding()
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
                        EditTimerView(selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime)
                        
                    }
                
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
