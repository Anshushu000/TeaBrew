//
//  ScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 15/07/25.
//

import SwiftUI

struct ScheduleView: View {
    
    @ObservedObject public var schedule: Schedule
    @ObservedObject var viewModel = CoredataViewModel()
    
    var body: some View {
        Grid (alignment: .leading) {
            Text(schedule.title ?? "No name found.")
                .font(.title3)
                .bold()
                .padding(.top, 0.5)
            Text(schedule.desc ?? "No description")
                .font(.callout)
                .padding(.bottom, 0.5)
            Text(schedule.date?.formatted(date: .long, time: .shortened) ?? "No date")
                .font(.callout)
                .padding(.bottom)
        }
        .onAppear(){
            viewModel.getSchedule()
        }
    }
}



