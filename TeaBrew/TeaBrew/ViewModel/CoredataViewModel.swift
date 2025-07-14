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
    
    func createSchedule(title: String, descriptions: String, date: Date){
        let result = CoreDataModel.shared.createSchedule(title: title, descriptions: descriptions, date: date)
        self.schedules.append(result)
    }
    
    func deleteToDo(_ schedule: Schedule) {
        CoreDataModel.shared.deleteSchedule(schedule)
    }
    
}
