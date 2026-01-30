//
//  Data.swift
//  TimeTables
//
//  Created by Davis Volpe on 12/15/24.
//

import Foundation
import SwiftUI
import SwiftData

@Model
class Item {
    var id: UUID

    var title: String
    var details: String
    var dateCreated: Date
    var dateEdited: Date
    
    var color: String
    
    var totalHours: Double {
        var totalSeconds = 0
        var totalMinutes = 0
        var totalHours = 0
        
        for time in content {
            totalSeconds += time.seconds
        }
        
        for time in content {
            totalMinutes += time.minutes
        }
        
        for time in content {
            totalHours += time.hours
        }
        
        let total:Double = (Double(totalSeconds) / 3600) + (Double(totalMinutes) / 60) + Double(totalHours)
        
        return total
    }
    
    enum Color{
        case yellow, green, red, blue
    }
    
    var content: [Time]
    
    init(id: UUID, title: String, details: String, dateCreated: Date, dateEdited: Date, color: String, content: [Time]) {
        self.id = id
        self.title = title
        self.details = details
        self.dateCreated = dateCreated
        self.dateEdited = dateEdited
        self.color = color
        self.content = content
    }
}

@Model
class Time {
    var id: UUID
    
    var name: String
    var desc: String
    var date: Date
    var dateCreated: Date
    var dateEdited: Date
    
    var seconds: Int
    var minutes: Int
    var hours: Int
    var days: Int
        
    init(id: UUID, name: String, desc: String, date: Date, dateCreated: Date, dateEdited: Date, seconds: Int, minutes: Int, hours: Int, days: Int) {
        self.id = id
        self.name = name
        self.desc = desc
        self.date = date
        self.dateCreated = dateCreated
        self.dateEdited = dateEdited
        self.seconds = seconds
        self.minutes = minutes
        self.hours = hours
        self.days = days
    }
}

struct CustomLabel: LabelStyle {
    var spacing: Double = 0.0
    
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: spacing) {
            configuration.icon
            configuration.title
        }
    }
}

@Observable
class NavigationState {
    var path = NavigationPath()
}
