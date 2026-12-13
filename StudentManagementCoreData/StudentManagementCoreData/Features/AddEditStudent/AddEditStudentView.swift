import SwiftUI

struct AddStudentView: View {
    
    //MARK: - Properties
    @Environment(\.dismiss) var dismiss
    var isAddEditMode               : AddEditMode = .add
    let student                     : StudentEntity?
    @State var name                 : String = ""
    @State var mobileNumber         : String = ""
    @State var serialNumber         : String = ""
    var onSave                      : ((String, String, String) -> Void)?
    @State private var alertTitle   : String = ""
    @State private var showAlert    = false
    
    //MARK: - Body
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(spacing: 16) {
                    VStack(spacing: 8) {
                        TitleView(title: "Student Name")
                        CustomTextField(placeholder: "Enter student name", text: $name)
                    }
                    VStack(spacing: 8) {
                        TitleView(title: "Student Mobile number")
                        CustomTextField(placeholder: "Enter mobile number", text: $mobileNumber, keyboardType: .phonePad)
                    }
                    VStack(spacing: 8) {
                        TitleView(title: "Student Serial number")
                        CustomTextField(placeholder: "Enter serial number", text: $serialNumber)
                    }
                }
                
                CustomButton(buttonTitle: isAddEditMode == .add ? "Save" : "Update") {
                    saveBtnActn()
                }
            }
            .padding(20)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color.gray.opacity(0.1))
        .onAppear {
            if isAddEditMode == .edit {
                name = student?.name ?? ""
                mobileNumber = student?.mobileNumber ?? ""
                serialNumber = student?.serialNumber ?? ""
            }
        }
        .navigationTitle(isAddEditMode == .add ? "Add Student" : "Update Student")
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        }
    }
    
    //MARK: - User defined methods
    func saveBtnActn() {
        let isValid = validations()
        if isValid {
            onSave?(name.trimmed, mobileNumber.trimmed, serialNumber.trimmed)
            dismiss()
        }else{
            showAlert = true
        }
    }
    
    func validations() -> Bool {
        if name.trimmed.isEmpty {
            alertTitle = "Please enter name"
            return false
        } else if mobileNumber.trimmed.isEmpty {
            alertTitle = "Please enter mobile number"
            return false
        } else if mobileNumber.trimmed.count != 10{
            alertTitle = "Please enter valid mobile number"
            return false
        } else if serialNumber.trimmed.isEmpty {
            alertTitle = "Please enter serial number"
            return false
        }
        return true
    }
}

//MARK: - Header
struct TitleView: View {
    let title: String
    var body: some View {
        HStack{
            Text(title)
                .font(.caption)
            Spacer()
        }
    }
}
