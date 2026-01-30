//
//  TimeTablesApp.swift
//  TimeTables
//
//  Created by Davis Volpe on 12/15/24.
//

import SwiftData
import SwiftUI

@main
struct TimeTablesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Item.self)
        }
    }
}
