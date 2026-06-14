import SwiftUI

//struct Friend: Identifiable {
//    let id: UUID = UUID()
//    let name: String
//    let imageUrl: String
//    var isFriend: Bool  // true = confirmed friend, false = pending request
//}

struct FriendsSheetView: View {
    
    @StateObject private var friendshipVM = FriendshipViewModel()
    @State private var showAddFriend = false
    @State private var inviteUUID    = ""

    @State private var searchQuery: String = ""
//
    private var filteredFriends: [FriendModel] {
        guard !searchQuery.isEmpty else { return friendshipVM.friends }
        return friendshipVM.friends.filter  {
            $0.profile.displayName?.localizedCaseInsensitiveContains(searchQuery) == true ||
            $0.profile.username.localizedCaseInsensitiveContains(searchQuery)
        }
    }
    
    private var filteredPending: [IncomingRequest] {
        guard !searchQuery.isEmpty else { return friendshipVM.incomingRequests }
        return friendshipVM.incomingRequests.filter  {
            $0.requester.displayName?.localizedCaseInsensitiveContains(searchQuery) == true ||
            $0.requester.username.localizedCaseInsensitiveContains(searchQuery)
        }
    }
    
    private var filteredInvites: [OutgoingRequest] {
        guard !searchQuery.isEmpty else { return friendshipVM.outgoingRequests }
        return friendshipVM.outgoingRequests.filter  {
            $0.addressee.displayName?.localizedCaseInsensitiveContains(searchQuery) == true ||
            $0.addressee.username.localizedCaseInsensitiveContains(searchQuery)
        }
    }
    
    var body: some View {
     ScrollView {
    
         VStack(spacing: 16)  {
             Text("\(friendshipVM.friendsCount) friends") // friends list lenght
                 .font(.appLargeTitle).fontWeight(.bold)
             HStack{    GlassTextField(text: $searchQuery, hint: "Search a friend", type: .search)
                 ZStack {
                     GlassButton()
                     Image(systemName: "plus")
                         .foregroundColor(.black)
                         .onTapGesture {
                             showAddFriend = true
                             print("fredwscdews")
                         }
                         .font(.appTitle2)
                         
                        
                 }
             }
//
//                SocialMediaComponent()
                VStack(spacing: 8) {

                    
                    
                    if friendshipVM.isLoading {
                        ProgressView()
                            .padding(.top, 40)
                    }

                    if let error = friendshipVM.error {
                                       Text(error)
                                           .font(.appCaption)
                                           .foregroundStyle(.red)
                                           .multilineTextAlignment(.center)
                                           .padding(.horizontal)
                                   }
                    
                    
                    // ── Your Friends ──────────────────────────
                    SectionHeader(title: "Your Friends")

                    if !friendshipVM.isLoading
                   &&     filteredFriends.isEmpty
                    {  EmptyStateText(message: "No friends yet")
                    } else {
                        ForEach(filteredFriends) { friend in
                            FriendRow(
                                name    : friend.profile.displayName ?? friend.profile.username,
//                                imageUrl: friend.profile.avatarUrl ?? "",
                                isFriend: true,
                                onAccept : {},
                                
                                onDelete : {

                                    Task {
                                        await friendshipVM.deleteFriend(
                                            friendshipId: friend.friendshipId
                                        )
                                    }
                                }
                            )
 
                            if friend.id != filteredFriends.last?.id {
                                Divider().padding(.horizontal)
                            }
                        }
                    }
                    
                
                    // ── Pending Requests ──────────────────────
                    SectionHeader(title: "Added Me")
                    
                    if !friendshipVM.isLoading
                   &&     filteredPending.isEmpty
                    {  EmptyStateText(message: "No pending requests")
                    } else {
                        ForEach(filteredPending) { friend in
                            FriendRow(
                                name    : friend.requester.displayName ?? friend.requester.username,
//                                imageUrl: friend.profile.avatarUrl ?? "",
                                isFriend: false,
                                onAccept : {
                                    Task {
                                        await friendshipVM.acceptInvite(
                                            friendshipId: friend.id
                                        )
                                    }
                                },
                            
                                onDelete : {
                                    Task {
                                        await friendshipVM.rejectInvite(
                                            friendshipId: friend.id
                                        )
                                    }
                                }
                            )
 
                            if friend.id != filteredPending.last?.id {
                                Divider().padding(.horizontal)
                            }
                        }
                    }
//                    // ── Pending Requests ──────────────────────
                    SectionHeader(title: "Your Requests")
                    
                    if !friendshipVM.isLoading
                   &&     filteredInvites.isEmpty
                    {  EmptyStateText(message: "No outgoing requests")
                    } else {
                        ForEach(filteredInvites) { friend in
                            FriendRow(
                                name    : friend.addressee.displayName ?? friend.addressee.username,
//                                imageUrl: friend.profile.avatarUrl ?? "",
                                isFriend: true,
                                onAccept : {
                                },
                            
                                onDelete : {

                                    Task {
                                        await friendshipVM.cancelInvite(
                                            friendshipId: friend.id
                                        )
                                    }
                                }
                            )
 
                            if friend.id != filteredInvites.last?.id {
                                Divider().padding(.horizontal)
                            }
                        }
                    }
                }
            }

            Spacer()
        }
        .padding()
        .presentationDetents([.medium, .large]) .task { await friendshipVM.loadFriends() }.alert("Add a Friend", isPresented: $showAddFriend) {
            TextField("User ID", text: $inviteUUID)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            Button("Send") {
                guard UUID(uuidString: inviteUUID.trimmingCharacters(in: .whitespaces)) != nil else { return }
                Task {
                    await friendshipVM.sendInvite(to: inviteUUID.trimmingCharacters(in: .whitespaces))
                    inviteUUID = ""
                }
            }
            Button("Cancel", role: .cancel) { inviteUUID = "" }
        } message: {
            Text("Paste your friend's User ID")
        }
    }
}

// ── Helpers ───────────────────────────────────────────

private struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
//            .foregroundColor(.white.opacity(0.30))
            .font(.appSubheadline)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 8)
    }
}

private struct EmptyStateText: View {
    let message: String
    var body: some View {
        Text(message)
            .foregroundColor(.secondary)
            .font(.appSubheadline)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.vertical, 12)
    }
}
//
//#Preview {
//    FriendsSheetView(
//        friends: [
//            Friend(name: "Alice", imageUrl: "", isFriend: true),
//            Friend(name: "Bob", imageUrl: "", isFriend: true),
//        ],
//        pendingRequests: [
//            Friend(name: "Carol", imageUrl: "", isFriend: false),
//        ]
//    )
//}
