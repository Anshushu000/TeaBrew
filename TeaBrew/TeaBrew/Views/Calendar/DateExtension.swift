//
//  DateExtension.swift
//  TeaBrew
//
//  Created by anshu Li on 16/07/25.
//

import Foundation

extension Date{
    func toString(format: String) -> String{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        return dateFormatter.string(from: self)
    }
}



extension Calendar{
    var hourOfDay:[Date]{
        let startTime = self.startOfDay(for: Date())
        var hours: [Date] = []
        for i in 0..<24{
            if let date = Calendar.current.date(byAdding: .hour, value: i, to: startTime){
                hours.append(date)
            }
        }
        return hours
    }
}

//extension Color{
//    
//}
