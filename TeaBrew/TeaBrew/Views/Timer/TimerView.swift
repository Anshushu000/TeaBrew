//
//  TimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI

struct TimerView: View {
    var body: some View {
        NavigationStack{
            
            VStack{
                
            }
            .background(Color.background)
            
            .navigationTitle("Timer")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    NavigationLink(destination: EditTimerView()){
                        Image(systemName: "slider.horizontal.3")
                    }
                }
            }
        }
    }
}

#Preview {
    TimerView()
}
