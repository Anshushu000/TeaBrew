//
//  DateExtension.swift
//  TeaBrew
//
//  Created by anshu Li on 16/07/25.
//

import Foundation


//MARK: - Extension Date
extension Date{
    /// Transform Date to String, convert to the form you want
    func toString(format: String) -> String{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        return dateFormatter.string(from: self)
    }
}


//MARK: - Extension Calendar
extension Calendar{
    ///List the hour of a day
    var hourOfDay:[Date]{
        let startTime = self.startOfDay(for: Date()) //Returns the first moment of a given Date
        var hours: [Date] = []
        for i in 0..<24{
            if let date = Calendar.current.date(byAdding: .hour, value: i, to: startTime){
                hours.append(date)
            }
        }
        return hours
    }
}


func timeString(from seconds: Int) -> String{
    let minutes = seconds / 60
    let seconds = seconds % 60
    return String(format: "%02d:%02d", minutes, seconds)
}

func minuteString(from seconds: Int) -> String{
    let minutes = seconds / 60
    return String(format: "%02dmin", minutes)
}


func fetchStartTime() -> Date? {
    UserDefaults.standard.object(forKey: "startTime") as? Date
}

func saveEndTime(timeInSeconds: Double) {
    let endTime = Date.now.addingTimeInterval(timeInSeconds)
//    if let startTime = startTime {
        UserDefaults.standard.set(endTime, forKey: "endTime")
//    } else {
//        UserDefaults.standard.removeObject(forKey: "startTime")
//    }
}

func fetchEndTime() -> Date? {
    UserDefaults.standard.object(forKey: "endTime") as? Date
}




