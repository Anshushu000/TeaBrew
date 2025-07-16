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
    
    let hours = Calendar.current.hourOfDay
    
    var body: some View {
        NavigationStack{
            
            VStack(alignment: .leading){
                
                
                DatePicker("Select Date:", selection: $selecDate, displayedComponents: [.date])
                    .padding(.bottom)
                HStack{
                    Text("Today:")
                        .bold()
                    Text("\(Date.now.formatted(date: .long, time: .shortened))")
                }
                
                ScrollView(showsIndicators:false){
                    ForEach(hours, id: \.self){
                        time in
                        TimeLine(time:time)
                    }
                    
                    
                    
                    
                    //                    List(viewModel.schedules){
                    //                        schedule in
                    //                        Section {
                    //                            ScheduleView(schedule: schedule)
                    //                        }
                    //
                    //                    }
                    //                    .scrollContentBackground(.hidden)
                    //
                }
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
