
enum AddEditMode {
    case add, edit
}

enum StudentRoute: Hashable {
    case studentAddEdit(student: StudentEntity?)
}

enum StudentFilter: String, CaseIterable, Identifiable {
    case active = "Active"
    case deleted = "Deleted"
    case all = "All"

    var id: String { rawValue }
}
