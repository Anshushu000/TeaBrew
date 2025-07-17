//
//  CalendarView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct CalendarView: View {
    
    @State public var selectDate = Date()
    @ObservedObject var viewModel = CoredataViewModel()
    
    let hours = Calendar.current.hourOfDay
    
    
    
    var body: some View {
        NavigationStack{
            
            VStack{
                
                VStack(alignment: .leading){
                    DatePicker("Select Date:", selection: $selectDate, displayedComponents: [.date])
                        .padding(.bottom)
                    HStack{
                        Text("Today:")
                            .bold()
                        Text("\(Date.now.formatted(date: .long, time: .shortened))")
                    }
                }
                .padding(.horizontal)
                
                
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
