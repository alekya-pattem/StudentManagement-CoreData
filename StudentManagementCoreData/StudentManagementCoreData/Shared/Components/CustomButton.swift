import SwiftUI

struct CustomButton: View {
    
    //MARK: - Properties
    var buttonTitle : String = ""
    var onClick     : (() -> Void)
    
    //MARK: - Body
    var body: some View {
        Button(action: {
            onClick()
            
        }) {
            Text(buttonTitle)
                .foregroundColor(.white)
                .padding(5)
                .padding(.horizontal, 20)
                .frame(height: 35)
                .background(Color.blue)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.white, lineWidth: 1)
                }
                .cornerRadius(8)
        }
    }
}

#Preview {
    CustomButton( onClick: {})
}
