import SwiftUI

enum AddEditMode {
    case add, edit
}

struct StudentsListView: View {
    @State var studentList : [Student] = []
    //[Student(name: "Alekya", mobileNumber: "9676442388", serialNumber: "186k1A0541"),
//                                          Student(name: "Satya", mobileNumber: "9676442388", serialNumber: "186k1A0541"), Student(name: "Kalki", mobileNumber: "9676442388", serialNumber: "186k1A0541")]
    
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading, spacing: 20) {
                
                HStack{
                    Text("Student List")
                        .font(.headline)
                    Spacer()
                    NavigationLink("ADD", destination: AddStudentView(onSave: {name, mobile, sNo in
                        studentList.append(Student(name: name, mobileNumber: mobile, serialNumber: sNo))
                    }))
                }
                
                if studentList.isEmpty{
                    Text("No students added yet")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                }else{
                    List(studentList){ student in
                        VStack(alignment: .leading, spacing: 10){
                            HStack{
                                Text("\(student.name ?? "")")
                                    .font(.headline)
                                Spacer()
                                Text("\(student.serialNumber ?? "")")
                                    .foregroundStyle(.gray)
                            }
                            Text("Mobile: \(student.mobileNumber ?? "")")
                        }
                    }
                    .cornerRadius(20)
                    .listStyle(.plain)
                }
                Spacer()
            }
            .padding(20)
            .background(Color.gray.opacity(0.1))
        }
    }
}

#Preview {
    StudentsListView()
}



    
