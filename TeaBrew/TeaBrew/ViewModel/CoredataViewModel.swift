//
//  CoredataViewModel.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import Foundation

class CoredataViewModel: ObservableObject{
    @Published var schedules: [Schedule] = []
    
    func getSchedule(){
        schedules = CoreDataModel.shared.fetchAllSchedule()
    }
    
    func createSchedule(title: String, desc: String, date: Date, color: String){
        let result = CoreDataModel.shared.createSchedule(title: title, desc: desc, date: date, color:color)
        self.schedules.append(result)
    }
    
    func deleteSchedule(_ schedule: Schedule) {
        CoreDataModel.shared.deleteSchedule(schedule)
    }
    
}
