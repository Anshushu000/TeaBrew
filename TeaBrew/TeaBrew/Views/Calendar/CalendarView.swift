//
//  CalendarView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct CalendarView: View {
    
    @State public var selecDate = Date()
    @ObservedObject var viewModel = CoredataViewModel()
    
    var body: some View {
        NavigationStack{
                VStack{
                    DatePicker("Select Date:", selection: $selecDate, displayedComponents: [.date])
                    
                    List(viewModel.schedules){
                        schedule in
                        Section {
                            ScheduleView(schedule: schedule)
                        }
                        
                    }
                    .scrollContentBackground(.hidden)
                    
                }
            
            .navigationTitle("Calendar")
            .padding()
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    NavigationLink(destination: NewScheduleView()){
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                viewModel.getSchedule()
            }
        }
        
    }
}

#Preview {
    CalendarView()
}
