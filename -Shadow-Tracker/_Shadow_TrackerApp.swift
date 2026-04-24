//
//  _Shadow_TrackerApp.swift
//  -Shadow-Tracker
//
//  Created by Ibrahim Jasim Alsalih on 2026-04-24.
//

import SwiftData
import SwiftUI

@main
struct _Shadow_TrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: DropZone.self)
    }
}
