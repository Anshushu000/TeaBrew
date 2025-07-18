//
//  ScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 16/07/25.
//

import SwiftUI

//MARK: - Created Schedule Componente and Display
struct ScheduleView: View {
    @ObservedObject public var schedule: Schedule
    @ObservedObject var viewModel = CoredataViewModel()
    
    var body: some View {
        Grid (alignment: .leading) {
            HStack{
                VStack(alignment: .leading){
                    Text(schedule.title ?? "No Title")
                        .font(.title3)
                        .bold()
                        .padding(.bottom, 0.5)
                    Text(schedule.desc ?? "No description")
                        .font(.callout)
                        .padding(.top, 0.5)
                }
                Spacer()
                Text("\(schedule.duration, specifier: "%.0f")min")
                    .font(.callout)
                    .padding(.bottom, 0.5)
            }
            .padding()
            
    }
        .background(
            ZStack{
                Rectangle()
                    .fill(Color(schedule.color ?? "leaf").opacity(0.5))
            }
        )
        .onAppear(){
            viewModel.getSchedule()
        }
    }
}

