//
//  TimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

struct TimerView: View {
    @State var index = 0
    
    @ObservedObject var viewModel = CoredataViewModel()
    
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("100")
                        .foregroundStyle(.text2)
                        .bold()
                        .padding(.trailing)
                }
                .padding()
                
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
                    StudyTimeView()
                        .padding()
                } else{
                    RestTimerView()
                        .padding()
                }
                
                
            }
            .navigationTitle("Timer")
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .background(Color.background)
        }
    }
}

#Preview {
    TimerView()
}
