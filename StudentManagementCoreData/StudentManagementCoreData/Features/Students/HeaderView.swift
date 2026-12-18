import SwiftUI

struct HeaderView: View {
    
    //MARK: - Properties
    @Binding var selectedFilter : StudentFilter
    var onAdd                   : (() -> Void)?
    
    //MARK: - Body
    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Students")
                    .font(.title2.bold())
            }
            
            Spacer()
            
            // Secondary action
            Menu {
                Picker("Filter", selection: $selectedFilter) {
                    ForEach(StudentFilter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
            } label: {
                Image(systemName: selectedFilter == .active ? "line.3.horizontal.decrease.circle" : "line.3.horizontal.decrease.circle.fill")
                    .font(.title3)
                    .padding(8)
                    .background(Color.white)
                    .foregroundColor(selectedFilter == .active ? .primary : .blue)
                    .cornerRadius(10)
                    .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
            }
            .accessibilityLabel("Filter students")
            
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
    HeaderView(selectedFilter: .constant(.active))
}
