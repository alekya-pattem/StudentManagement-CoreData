
enum AddEditMode {
    case add, edit
}

enum StudentRoute: Hashable {
    case studentAddEdit(student: StudentEntity?)
    case history
}
