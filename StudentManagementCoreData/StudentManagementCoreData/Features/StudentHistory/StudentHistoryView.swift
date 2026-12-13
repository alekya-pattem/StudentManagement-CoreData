import Foundation
import SwiftUI

struct StudentHistoryView: View {
    
    //MARK: - Properties
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \StudentEntity.deletedAt, ascending: false)],
        predicate: NSPredicate(format: "isDeletedRecord == YES"),
        animation: .default
    )
    private var studentList: FetchedResults<StudentEntity>
    
    //MARK: - Body
    var body: some View {
        VStack{
            if studentList.isEmpty{
                Text("No history")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }else{
                List(studentList) { student in
                    StudentRowView(student: student)
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Student Delete History")
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .background(Color.gray.opacity(0.1))
    }
}
