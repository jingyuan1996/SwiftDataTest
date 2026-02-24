//
//  SwiftDataTestApp.swift
//  SwiftDataTest
//
//  Created by Jingyuan Chew on 2026/2/24.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataTestApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([Item.self])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            let container = try ModelContainer(for : schema, configurations: [modelConfiguration])
            setupInitialData(container: container)
            return container
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
    
    @MainActor
    private static func setupInitialData(container: ModelContainer){
        let context = container.mainContext
        let descriptor = FetchDescriptor<Item>()
        if let count = try? context.fetchCount(descriptor), count == 0 {
            context.insert(Item(name: "🚀 這是從入口預載的"))
            try? context.save()
        }
    }
    
}
