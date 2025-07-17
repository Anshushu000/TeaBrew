//
//  CoreDataModel.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import CoreData
import Foundation

class CoreDataModel{
    public static let shared = CoreDataModel()
    
    private let persistentContainer: NSPersistentContainer
    
    public var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "Model")
        
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Could not load CoreData stack: \(error.localizedDescription)")
            }
        }
    }
    
    public func saveContext(){
        if viewContext.hasChanges{
            do{
                try viewContext.save()
            } catch{
                print("Error saving context: \(error.localizedDescription)")
            }
        }
    }
    
    public func fetchAllSchedule() -> [Schedule]{
        let fetchRequest: NSFetchRequest<Schedule> = Schedule.fetchRequest()
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            return result
        } catch {
            print("Error fetching ToDos: \(error.localizedDescription)")
            return []
        }
    }
    
    public func createSchedule(title:String, desc:String, date:Date, color: String, duration: Int16) -> Schedule {
        let schedule = Schedule(context: viewContext)
        
        schedule.title = title
        schedule.desc = desc
        schedule.date = date
        schedule.color = color
        schedule.duration = duration
        
        saveContext()
        return schedule
    }
    
    public func deleteSchedule(_ schedule: Schedule){
        viewContext.delete(schedule)
        saveContext()
    }
    
}
