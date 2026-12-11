import SwiftUI

struct AddStudentView: View {
    
    //MARK: - Properties
    @Environment(\.dismiss) var dismiss
    var title                  : AddEditMode = .add
    var button                 : AddEditMode = .add
    @State var name            : String = ""
    @State var mobileNumber    : String = ""
    @State var serialNumber    : String = ""
    var onSave                 : ((String, String, String) -> Void)?
    @State private var alertTitle   : String = ""
    @State private var showAlert    = false
    
    //MARK: - Body
    var body: some View {
        VStack(spacing: 20) {
            
            VStack(spacing: 10) {
                CustomTextField(placeholder: "Enter student name", text: $name)
                CustomTextField(placeholder: "Enter mobile number", text: $mobileNumber)
                CustomTextField(placeholder: "Enter serial number", text: $serialNumber)
            }
            
            Button(action: {
                saveBtnActn()
                
            }) {
                Text(title == .add ? "Save" : "Edit")
                    .foregroundColor(.white)
                    .padding(5)
                    .frame(width: 150, height: 35)
                    .background(.blue)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white, lineWidth: 1)
                    }
                    .cornerRadius(8)
            }
            
            Spacer()
        }
        .navigationTitle(title == .add ? "Add Student" : "Edit Student")
        .padding(20)
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        }
    }
    
    //MARK: - User defined methods
    func saveBtnActn() {
        let isValid = validations()
        if isValid {
            onSave?(name, mobileNumber, serialNumber)
            dismiss()
        }else{
            showAlert = true
        }
    }
    
    func validations() -> Bool {
        if name.isEmpty{
            alertTitle = "Please enter name"
        }else if mobileNumber.isEmpty{
            alertTitle = "Please enter mobile number"
        }else if serialNumber.isEmpty{
            alertTitle = "Please enter serial number"
        }
        return !name.isEmpty && !mobileNumber.isEmpty && !serialNumber.isEmpty
    }
}
