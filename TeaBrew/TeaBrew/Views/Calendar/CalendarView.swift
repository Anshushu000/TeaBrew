//
//  CalendarView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI


/// Calendar View
///
/// - Display `DatePicker` to select date
/// - List hour of day with schedule component
/// - Add New Schedule
struct CalendarView: View {
    @State public var selectDate = Date()
    /// Shared view model passed from ContentView (no longer creates its own copy)
    @ObservedObject var viewModel: CoredataViewModel
    
    /// hour list
    let hours = Calendar.current.hourOfDay

    var body: some View {
        NavigationStack{
            VStack{
                VStack(alignment: .leading){
                    
                    DatePicker("Select Date:", selection: $selectDate, displayedComponents: [.date])
                        .padding(.bottom)
                        .foregroundStyle(.text2)
                        .colorInvert()
                        .colorMultiply(Color.accentColor)
                            

                    HStack{
                        Text("Today:")
                            .bold()
                            .foregroundStyle(.text2)
                        Text("\(Date.now.formatted(date: .long, time: .shortened))")
                            .foregroundStyle(.text2)

                    }
                }
                .padding(.horizontal)
                
                List(hours, id: \.self){
                    time in
                    ScheduleTimeLine(viewModel: viewModel, time: time, selectdate: selectDate)
                        .listRowBackground(Color.background)
                }
                .scrollContentBackground(.hidden)
                .listStyle(.plain)
            }
            .background(Color.background)
            .navigationTitle("Calendar")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    NavigationLink(destination: NewScheduleView(viewModel: viewModel)){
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

#Preview("Calendar tab") {
    CalendarView(viewModel: .preview())
}
