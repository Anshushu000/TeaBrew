//
//  CalendarView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct CalendarView: View {
    
    @State public var date = Date()
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack{
                    DatePicker("Select Date:", selection: $date, displayedComponents: [.date])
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
        }
    }
}

#Preview {
    CalendarView()
}
