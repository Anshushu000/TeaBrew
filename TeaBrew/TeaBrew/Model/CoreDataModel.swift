//
//  CoreDataModel.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import CoreData
import Foundation


// MARK: - Model
class CoreDataModel{
    public static let shared = CoreDataModel()
    
    private let persistentContainer: NSPersistentContainer
    
    public var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "Model")
        
        // In Xcode Previews, keep data in memory only:
        // sample data never mixes with real data and every preview starts clean
        if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
            persistentContainer.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Could not load CoreData stack: \(error.localizedDescription)")
            }
        }
    }
    
    /// Save the changed context
    public func saveContext(){
        if viewContext.hasChanges{
            do{
                try viewContext.save()
            } catch{
                print("Error saving context: \(error.localizedDescription)")
            }
        }
    }
    
    /// Search Schedule
    /// - Returns: Return array of Schedule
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
    
    
    /// Create and save schedule
    /// - Parameters:
    ///   - title: Title of schedule in String
    ///   - desc: Description of schedule in String
    ///   - date: Date of schedule in Date
    ///   - color: Color of schedule in String
    ///   - duration: Duration of schedule in Int16
    /// - Returns: Return ``Schedule``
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
    
    /// Update Schedule
    public func updateSchedule(schedule:Schedule, title:String, desc:String, date:Date, color: String, duration: Int16){
        
        schedule.title = title
        schedule.desc = desc
        schedule.date = date
        schedule.color = color
        schedule.duration = duration
        
        saveContext()
    }
    
    
    /// Delete schedule
    public func deleteSchedule(_ schedule: Schedule){
        viewContext.delete(schedule)
        saveContext()
    }

    /// Create Pomodoro Model
    public func createPomodoro(time: Double, timeDate: Date, isDone: Bool) -> Pomodoro{
        let pomodoro = Pomodoro(context: viewContext)
        
        pomodoro.time = time
        pomodoro.timeDate = timeDate
        pomodoro.isDone = isDone
        
        saveContext()
        return pomodoro
    }
    
    public func fetchAllPomodoro() -> [Pomodoro]{
        let fetchRequest: NSFetchRequest<Pomodoro> = Pomodoro.fetchRequest()
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            return result
        } catch {
            print("Error fetching ToDos: \(error.localizedDescription)")
            return []
        }
    }
    
    public func deletePomodoro(_ pomodoro: Pomodoro){
        viewContext.delete(pomodoro)
        saveContext()
    }

    //Coins Model
    public func createCoins(coinsValue: Int16) -> Coins{
        let coins = Coins(context: viewContext)
        
        coins.coins = coinsValue
        saveContext()
        return coins
    }
    
    
    public func fetchCoin() -> Coins? {
        let fetchRequest: NSFetchRequest<Coins> = Coins.fetchRequest()
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            return result.first
        } catch {
            print("Error fetching ToDos: \(error.localizedDescription)")
            return nil
        }
    }
    
    public func updateCoins(coins: Coins, coinsValue: Int16){
        
        coins.coins = coinsValue
        saveContext()
    }
    
    // Teas Model
    public func createTea(greenTea: Bool, blackTea: Bool, whiteTea: Bool) -> Tea{
        let tea = Tea(context: viewContext)
        
        tea.blackTea = blackTea
        tea.greenTea = greenTea
        tea.whiteTea = whiteTea
        
        saveContext()
        return tea
    }
    
    public func fetchTea() -> Tea? {
        let fetchRequest: NSFetchRequest<Tea> = Tea.fetchRequest()
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            return result.first
        } catch {
            print("Error fetching ToDos: \(error.localizedDescription)")
            return nil
        }
    }
    
    public func updateBlackTea(tea: Tea, blackTea:Bool){
        tea.blackTea = blackTea
        saveContext()
    }
    
    public func updateWhiteTea(tea: Tea, whiteTea:Bool){
        tea.whiteTea = whiteTea
        saveContext()
    }
    
    
}
