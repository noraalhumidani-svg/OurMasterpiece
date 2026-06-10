import SwiftUI



struct ShareWith: View {
    let users: [ShareUser]
    @State private var selectedIDs: Set<UUID> = []
    
    private var allSelected: Bool {
        selectedIDs.count == users.count
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 16) {
                
                // All button
                VStack(spacing: 4) {
                    Circle()
                        .fill(.secondary.opacity(0.2))
                        .frame(width: 50, height: 50)
                        .overlay {
                            Image(systemName: "person.2.fill")
                                .foregroundStyle(.secondary)
                        }.padding(3)
                        .overlay {
                            Circle()
                                .strokeBorder(.secondary, lineWidth: allSelected ? 3 : 0)
                        }
                        .onTapGesture {
                            if allSelected {
                                selectedIDs.removeAll()
                            } else {
                                selectedIDs = Set(users.map(\.id))
                            }
                        }
                    
                    Text("All")
                        .font(.appCaption2)
                }
                .frame(width: 50)
                
                // User avatars
                ForEach(users) { user in
                    let isSelected = selectedIDs.contains(user.id)
                    
                    VStack(spacing: 4) {
                        Avatar(imageUrl: user.imageUrl, size: 50).padding(3)
                            .overlay {
                                Circle()
                                    .strokeBorder(.secondary, lineWidth: isSelected ? 3 : 0)
                            }
                            .onTapGesture {
                                if isSelected {
                                    selectedIDs.remove(user.id)
                                } else {
                                    selectedIDs.insert(user.id)
                                }
                            }
                        
                        Text(user.name)
                            .font(.appCaption2)
                            .lineLimit(1)
                    }
                    .frame(width: 50)
                }
            }
            .padding(.horizontal)
        }
    }
}


//will change it when we retrive data from db
struct ShareUser: Identifiable {
    let id: UUID = UUID()
    let name: String
    let imageUrl: String
}

#Preview {
    ShareWith(users: [
        ShareUser(name: "Alice", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
        ShareUser(name: "Bob", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
        ShareUser(name: "Carol", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
        ShareUser(name: "David", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),ShareUser(name: "David", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),ShareUser(name: "David", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
    ])
}

