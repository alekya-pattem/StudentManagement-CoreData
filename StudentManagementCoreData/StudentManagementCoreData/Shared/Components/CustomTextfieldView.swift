import Foundation
import SwiftUI

struct CustomTextField: View {
    
    //MARK: - Properties
    var placeholder     : String
    @Binding var text   : String
    var keyboardType    : UIKeyboardType = .default
    
    //MARK: - Body
    var body: some View {
        TextField(placeholder, text: $text)
            .frame(height: 30)
            .padding(10)
//            .background(Color.gray.opacity(0.1))
//            .cornerRadius(10)
            .keyboardType(keyboardType)
            .background(Color.white)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.25), lineWidth: 1)
            )
    }
}
