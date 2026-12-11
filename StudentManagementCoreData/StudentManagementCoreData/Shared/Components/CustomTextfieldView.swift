import Foundation
import SwiftUI

struct CustomTextField: View {
    
    //MARK: - Properties
    var placeholder     : String
    @Binding var text   : String
    
    //MARK: - Body
    var body: some View {
        TextField(placeholder, text: $text)
            .frame(height: 30)
            .padding(10)
            .background(.gray.opacity(0.1))
            .cornerRadius(10)
    }
}
