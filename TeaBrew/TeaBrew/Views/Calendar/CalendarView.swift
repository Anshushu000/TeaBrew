//
//  CalendarView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

//MARK: - Calendar View
struct CalendarView: View {
    @State public var selectDate = Date()
    @ObservedObject var viewModel = CoredataViewModel()
    
    let hours = Calendar.current.hourOfDay // hour list

    var body: some View {
        NavigationStack{
            VStack{
                VStack(alignment: .leading){
                    //Select Day
                    DatePicker("Select Date:", selection: $selectDate, displayedComponents: [.date])
                        .padding(.bottom)
                        .foregroundStyle(.text2)

                    HStack{
                        Text("Today:")
                            .bold()
                            .foregroundStyle(.text2)
                        Text("\(Date.now.formatted(date: .long, time: .shortened))")
                            .foregroundStyle(.text2)

                    }
                }
                .padding(.horizontal)
                
                //List hour of day with schedule component
                List(hours, id: \.self){
                    time in
                    TimeLine(time:time, selectdate: selectDate)
                        .listRowBackground(Color.background)
                }
                .scrollContentBackground(.hidden)
                .listStyle(.plain)
            }
            .background(Color.background)
            .navigationTitle("Calendar")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    //Add New Schedule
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
