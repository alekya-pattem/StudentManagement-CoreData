import SwiftUI

struct HeaderView: View {
    
    //MARK: - Properties
    var onHistory   : (() -> Void)?
    var onAdd       : (() -> Void)?
    
    //MARK: - Body
    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Students")
                    .font(.title2.bold())
            }
            
            Spacer()
            
            // Secondary action
            Button(action: {
                onHistory?()
            }) {
                Text("History")
                    .font(.subheadline.weight(.medium))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.white)
                    .foregroundColor(.primary)
                    .cornerRadius(10)
                    .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
            }
            
            // Primary action
            Button(action: {
                onAdd?()
            }) {
                Label("Add", systemImage: "plus")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}

#Preview {
    HeaderView()
}
