import SwiftUI

struct Friend: Identifiable {
    let id: UUID = UUID()
    let name: String
    let imageUrl: String
    var isFriend: Bool  // true = confirmed friend, false = pending request
}

struct FriendsSheetView: View {
    @State private var searchQuery: String = ""
    var friends: [Friend] = []
    var pendingRequests: [Friend] = []

    private var filteredFriends: [Friend] {
        guard !searchQuery.isEmpty else { return friends }
        return friends.filter { $0.name.localizedCaseInsensitiveContains(searchQuery) }
    }

    private var filteredPending: [Friend] {
        guard !searchQuery.isEmpty else { return pendingRequests }
        return pendingRequests.filter { $0.name.localizedCaseInsensitiveContains(searchQuery) }
    }

    var body: some View {
     ScrollView {
    
         VStack(spacing: 16)  {
             Text("4 friends")
                 .font(.largeTitle).fontWeight(.bold)
                GlassTextField(text: $searchQuery, hint: "Add a new friend", type: .search)

                SocialMediaComponent()
                VStack(spacing: 8) {

                    // ── Your Friends ──────────────────────────
                    SectionHeader(title: "Your Friends")

                    if filteredFriends.isEmpty {
                        EmptyStateText(message: "No friends yet")
                    } else {
                        ForEach(filteredFriends) { friend in
                            FriendRow(
                                name: friend.name,
                                isFriend: true,
                                onAccept: {},
                                onDecline: {},
                                onDelete: {}
                            )

                            if friend.id != filteredFriends.last?.id {
                                Divider().padding(.horizontal)
                            }
                        }
                    }

                    // ── Pending Requests ──────────────────────
                    SectionHeader(title: "Added Me")

                    if filteredPending.isEmpty {
                        EmptyStateText(message: "No pending requests")
                    } else {
                        ForEach(filteredPending) { friend in
                            FriendRow(
                                name: friend.name,
                                isFriend: false,
                                onAccept: {},
                                onDecline: {},
                                onDelete: {}
                            )

                            if friend.id != filteredPending.last?.id {
                                Divider().padding(.horizontal)
                            }
                        }
                    }
                }
            }

            Spacer()
        }
        .padding()
        .presentationDetents([.medium, .large])
    }
}

// ── Helpers ───────────────────────────────────────────

private struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .foregroundColor(.white.opacity(0.30))
            .font(.system(size: 14, weight: .medium))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 8)
    }
}

private struct EmptyStateText: View {
    let message: String
    var body: some View {
        Text(message)
            .foregroundColor(.secondary)
            .font(.subheadline)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.vertical, 12)
    }
}

#Preview {
    FriendsSheetView(
        friends: [
            Friend(name: "Alice", imageUrl: "", isFriend: true),
            Friend(name: "Bob", imageUrl: "", isFriend: true),
        ],
        pendingRequests: [
            Friend(name: "Carol", imageUrl: "", isFriend: false),
        ]
    )
}
