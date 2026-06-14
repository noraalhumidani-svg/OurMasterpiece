import SwiftUI

struct FriendsSheetView: View {

    @StateObject private var friendshipVM = FriendshipViewModel()
    @State private var showAddFriend = false
    @State private var inviteUUID    = ""
    @State private var searchQuery: String = ""

    private var filteredFriends: [FriendModel] {
        guard !searchQuery.isEmpty else { return friendshipVM.friends }
        return friendshipVM.friends.filter {
            $0.profile.displayName?.localizedCaseInsensitiveContains(searchQuery) == true ||
            $0.profile.username.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    private var filteredPending: [IncomingRequest] {
        guard !searchQuery.isEmpty else { return friendshipVM.incomingRequests }
        return friendshipVM.incomingRequests.filter {
            $0.requester.displayName?.localizedCaseInsensitiveContains(searchQuery) == true ||
            $0.requester.username.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    private var filteredInvites: [OutgoingRequest] {
        guard !searchQuery.isEmpty else { return friendshipVM.outgoingRequests }
        return friendshipVM.outgoingRequests.filter {
            $0.addressee.displayName?.localizedCaseInsensitiveContains(searchQuery) == true ||
            $0.addressee.username.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                Text(String(format: NSLocalizedString("friends_count", comment: ""), friendshipVM.friendsCount))
                    .font(.appLargeTitle).fontWeight(.bold)

                HStack {
                    GlassTextField(text: $searchQuery, hint: NSLocalizedString("friends_search", comment: ""), type: .search)
                    ZStack {
                        GlassButton()
                        Image(systemName: "plus")
                            .foregroundColor(.black)
                            .onTapGesture { showAddFriend = true }
                            .font(.appTitle2)
                    }
                }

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
                    SectionHeader(title: "friends_your")

                    if !friendshipVM.isLoading && filteredFriends.isEmpty {
                        EmptyStateText(message: "friends_empty")
                    } else {
                        ForEach(filteredFriends) { friend in
                            FriendRow(
                                name    : friend.profile.displayName ?? friend.profile.username,
                                isFriend: true,
                                onAccept: {},
                                onDelete: {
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

                    // ── Added Me ──────────────────────────────
                    SectionHeader(title: "friends_added_me")

                    if !friendshipVM.isLoading && filteredPending.isEmpty {
                        EmptyStateText(message: "friends_no_pending")
                    } else {
                        ForEach(filteredPending) { friend in
                            FriendRow(
                                name    : friend.requester.displayName ?? friend.requester.username,
                                isFriend: false,
                                onAccept: {
                                    Task {
                                        await friendshipVM.acceptInvite(
                                            friendshipId: friend.id
                                        )
                                    }
                                },
                                onDelete: {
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

                    // ── Your Requests ─────────────────────────
                    SectionHeader(title: "friends_your_requests")

                    if !friendshipVM.isLoading && filteredInvites.isEmpty {
                        EmptyStateText(message: "friends_no_outgoing")
                    } else {
                        ForEach(filteredInvites) { friend in
                            FriendRow(
                                name    : friend.addressee.displayName ?? friend.addressee.username,
                                isFriend: true,
                                onAccept: {},
                                onDelete: {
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
        .presentationDetents([.medium, .large])
        .task { await friendshipVM.loadFriends() }
        .alert("friends_add_title", isPresented: $showAddFriend) {
            TextField("friends_add_placeholder", text: $inviteUUID)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            Button("friends_add_send") {
                guard UUID(uuidString: inviteUUID.trimmingCharacters(in: .whitespaces)) != nil else { return }
                Task {
                    await friendshipVM.sendInvite(to: inviteUUID.trimmingCharacters(in: .whitespaces))
                    inviteUUID = ""
                }
            }
            Button("friends_add_cancel", role: .cancel) { inviteUUID = "" }
        } message: {
            Text("friends_add_message")
        }
    }
}

// ── Helpers ───────────────────────────────────────────

private struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(LocalizedStringKey(title))
            .font(.appSubheadline)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 8)
    }
}

private struct EmptyStateText: View {
    let message: String
    var body: some View {
        Text(LocalizedStringKey(message))
            .foregroundColor(.secondary)
            .font(.appSubheadline)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.vertical, 12)
    }
}
