import SwiftUI

struct StudentRowView: View {
    
    //MARK: - Properties
    @ObservedObject var student: StudentEntity
    
    //MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(student.name ?? "")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Text("S.No: \(student.serialNumber ?? "")")
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue.opacity(0.12))
                    .foregroundColor(.blue)
                    .cornerRadius(6)
            }
            
            HStack(spacing: 6) {
                Image(systemName: "phone.fill")
                    .font(.caption)
                Text(student.mobileNumber ?? "")
                    .font(.subheadline)
            }
            .foregroundColor(.secondary)
        }
        .padding(14)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}
