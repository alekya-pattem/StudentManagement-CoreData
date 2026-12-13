import SwiftUI
import CoreData

@main
struct StudentManagementCoreDataApp: App {
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            StudentsListView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}




