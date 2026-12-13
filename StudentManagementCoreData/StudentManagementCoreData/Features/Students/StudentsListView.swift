import SwiftUI
import CoreData

struct StudentsListView: View {
    
    //MARK: - Properties
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \StudentEntity.createdAt, ascending: true)],
        predicate: NSPredicate(format: "isDeletedRecord == NO"),
        animation: .default
    )
    private var studentList             : FetchedResults<StudentEntity>
    @State private var studentToDelete  : StudentEntity?
    @State private var navigationPath   = NavigationPath()
    @State private var showDeleteAlert  = false
    
    //MARK: - Body
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(alignment: .leading, spacing: 20) {
                
                HeaderView(onHistory: {
                    history()
                }) {
                    addStudent()
                }
                
                if studentList.isEmpty{
                    Text("No students added yet")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }else{
                    List(studentList){ student in
                        StudentRowView(student: student)
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                
                                // Delete Button
                                Button(role: .destructive) {
                                    deleteStudent(student)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                                
                                // Edit Button
                                Button {
                                    editStudent(student)
                                } label: {
                                    Label("Edit", systemImage: "pencil")
                                }
                                .tint(.blue)
                            }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .background(Color.gray.opacity(0.1))
            .navigationDestination(for: StudentRoute.self) { route in
                
                switch route {
                    
                case .studentAddEdit(let student):
                    AddStudentView(isAddEditMode: student == nil ? .add : .edit, student: student) { name, mobile, sNo in
                        saveStudent(existingStudent: student, name: name, mobile: mobile, serialNumber: sNo)
                    }
                case .history:
                    StudentHistoryView()
                }
            }
            .alert("Are you sure want to delete?", isPresented: $showDeleteAlert) {
                Button("Yes", role: .destructive) {
                    if let student = studentToDelete {
                        student.isDeletedRecord = true
                        student.deletedAt = Date()
                        saveContext()
                        studentToDelete = nil
                    }
                }
                Button("Cancel", role: .cancel) {
                    studentToDelete = nil
                }
            }
        }
    }
    
    //MARK: - Button actions
    func addStudent(){
        navigationPath.append(StudentRoute.studentAddEdit(student: nil))
    }
    
    func history(){
        navigationPath.append(StudentRoute.history)
    }
    
    //MARK: Swipe button actions
    func deleteStudent(_ student: StudentEntity){
        studentToDelete = student
        showDeleteAlert = true
    }
    
    func editStudent(_ student: StudentEntity){
        navigationPath.append(StudentRoute.studentAddEdit(student: student))
    }
    
    //MARK: - Core data methods
    private func saveContext() {
        do {
            if viewContext.hasChanges {
                try viewContext.save()
            }
        } catch {
            print("Error saving Core Data: \(error.localizedDescription)")
        }
    }
    
    private func saveStudent(
        existingStudent : StudentEntity?,
        name            : String,
        mobile          : String,
        serialNumber    : String
    ) {
        if let existingStudent {
            // Edit
            existingStudent.name = name
            existingStudent.mobileNumber = mobile
            existingStudent.serialNumber = serialNumber
        } else {
            // Add
            let newStudent = StudentEntity(context: viewContext)
            newStudent.id = UUID()
            newStudent.name = name
            newStudent.mobileNumber = mobile
            newStudent.serialNumber = serialNumber
            newStudent.isDeletedRecord = false
            newStudent.createdAt = Date()
        }
        saveContext()
    }
}

#Preview {
    StudentsListView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}



