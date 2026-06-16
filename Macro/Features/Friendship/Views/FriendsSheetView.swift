import SwiftUI

struct FriendsSheetView: View {
    @ObservedObject var friendshipVM: FriendshipViewModel

    @State private var showAddFriend = false
    @State private var searchQuery   = ""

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
        ZStack {
            ScrollView {
                VStack(spacing: 16) {
                    Text(String(format:NSLocalizedString("friends_count", comment: ""),friendshipVM.friendsCount))
                        .font(.appLargeTitle).fontWeight(.bold)

                    HStack {
                        GlassTextField(text: $searchQuery, hint: NSLocalizedString("friends_search", comment: ""), type: .search)
                        ZStack {
                            GlassButton()
                                .allowsHitTesting(false)

                            Image(systemName: "plus")
                                .foregroundColor(.white)
//                                .font(.appTitle2)
                        }
                        .onTapGesture {
                            showAddFriend = true
                            print("clicking")
                        }
                    }
                    
                    SocialMediaComponent(username: friendshipVM.currentUsername)
                    
                    VStack(spacing: 8) {
                        if friendshipVM.isLoading {
                            ProgressView().padding(.top, 40)
                        }

                        if let error = friendshipVM.error {
                            Text(error)
                                .font(.appCaption)
                                .foregroundStyle(.red)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }

                        // ── Your Friends ──────────────────────────────────────
                        SectionHeader(title: NSLocalizedString("friends_your", comment: ""))

                        if !friendshipVM.isLoading && filteredFriends.isEmpty {
                            EmptyStateText(message:  NSLocalizedString("friends_no_outgoing", comment: ""))
                        } else {
                            ForEach(filteredFriends) { friend in
                                FriendRow(
                                    name    : friend.profile.displayName ?? friend.profile.username,
                                    isFriend: true,
                                    friendIcon :friend.profile.avatarUrl ?? "",
                                    onAccept: {},
                                    onDelete: {
                                        Task { await friendshipVM.deleteFriend(friendshipId: friend.friendshipId) }
                                    }
                                )
                                if friend.id != filteredFriends.last?.id {
                                    Divider().padding(.horizontal)
                                }
                            }
                        }
                        
                        // ── Added Me ──────────────────────────────────────────
                        SectionHeader(title: NSLocalizedString("friends_added_me", comment: ""))

                        if !friendshipVM.isLoading && filteredPending.isEmpty {
                            EmptyStateText(message:NSLocalizedString("friends_no_pending", comment: ""))
                        } else {
                            ForEach(filteredPending) { friend in
                                FriendRow(
                                    name    : friend.requester.displayName ?? friend.requester.username,
                                    isFriend: false, friendIcon :  friend.requester.avatarUrl ?? "",
                                    onAccept: {
                                        Task { await friendshipVM.acceptInvite(friendshipId: friend.id) }
                                    },
                                    onDelete: {
                                        Task { await friendshipVM.rejectInvite(friendshipId: friend.id) }
                                    }
                                )
                                if friend.id != filteredPending.last?.id {
                                    Divider().padding(.horizontal)
                                }
                            }
                        }

                        // ── Your Requests ─────────────────────────────────────
                        SectionHeader(title:NSLocalizedString("friends_your_requests", comment: ""))

                        if !friendshipVM.isLoading && filteredInvites.isEmpty {
                            EmptyStateText(message: NSLocalizedString("friends_your_requests", comment: ""))
                        } else {
                            ForEach(filteredInvites) { friend in
                                FriendRow(
                                    name    : friend.addressee.displayName ?? friend.addressee.username,
                                    isFriend: true,
                                    friendIcon: friend.addressee.avatarUrl ?? "",
                                    onAccept: {},
                                    onDelete: {
                                        Task { await friendshipVM.cancelInvite(friendshipId: friend.id) }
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
            .blur(radius: showAddFriend ? 2 : 0)
            .disabled(showAddFriend)

            // ── Add Friend Overlay ─────────────────────────────────────────────
            if showAddFriend {
                AddFriendOverlay(vm: friendshipVM, isPresented: $showAddFriend)
                    .transition(.scale(scale: 0.95).combined(with: .opacity))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showAddFriend)
        .presentationDetents([.medium, .large])
        .task { await friendshipVM.loadFriends() }
    }
}

// ── Add Friend Overlay ────────────────────────────────────────────────────────

private struct AddFriendOverlay: View {

    @ObservedObject var vm: FriendshipViewModel
    @Binding var isPresented: Bool

    @State private var username    = ""
    @State private var isSending   = false
    @State private var sentSuccess = false
    @State private var localError  = ""

    private var canSend: Bool {
        username.trimmingCharacters(in: .whitespaces).count >= 3 && !isSending
    }

    var body: some View {
        VStack(spacing: 20) {

            // ── Title ─────────────────────────────────────────────────────────
            VStack(spacing: 4) {
                Text( NSLocalizedString("friends_add_title", comment: ""))
                    .font(.appTitle2).fontWeight(.bold)
                Text(NSLocalizedString("friends_add_message", comment: ""))
                    .font(.appCaption)
                    .foregroundStyle(.secondary)
            }

            // ── Input ─────────────────────────────────────────────────────────
            TextField("e.g. username", text: $username)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .padding(12)
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 10))
                .onChange(of: username) { _ in
                    localError  = ""
                    sentSuccess = false
                    vm.error    = nil
                }

            // ── Status indicators ─────────────────────────────────────────────
            Group {
                if isSending {
                    HStack(spacing: 8) {
                        ProgressView().scaleEffect(0.8)
                        Text("Sending invite…")
                            .font(.appCaption)
                            .foregroundStyle(.secondary)
                    }
                } else if sentSuccess {
                    Label("Invite sent!", systemImage: "checkmark.circle.fill")
                        .font(.appCaption)
                        .foregroundStyle(.green)
                } else if !localError.isEmpty {
                    Label(localError, systemImage: "xmark.circle.fill")
                        .font(.appCaption)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                } else if let error = vm.error {
                    Label(error, systemImage: "xmark.circle.fill")
                        .font(.appCaption)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }
            }
            .frame(minHeight: 24)

            // ── Buttons ───────────────────────────────────────────────────────
            HStack(spacing: 12) {
                Button(NSLocalizedString("friends_add_cancel", comment: "")) {
                    username    = ""
                    localError  = ""
                    vm.error    = nil
                    isPresented = false
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 10))

                Button {
                    Task { await send() }
                } label: {
                    Group {
                        if isSending {
                            ProgressView().tint(.white)
                        } else {
                            Text(NSLocalizedString("friends_add_send", comment: ""))
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(canSend ? Color.accentColor : Color.gray.opacity(0.4),
                                in: RoundedRectangle(cornerRadius: 10))
                }
                .disabled(!canSend)
            }
        }
        .padding(24)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.15), radius: 20, y: 8)
        .padding(.horizontal, 24)
    }

    private func send() async {
        let trimmed = username.trimmingCharacters(in: .whitespaces)
        guard trimmed.count >= 3 else {
            localError = "Username must be at least 3 characters"
            return
        }

        isSending  = true
        localError = ""
        vm.error   = nil
        defer { isSending = false }

        await vm.sendInvite(to: trimmed)

        if vm.error == nil {
            sentSuccess = true
            username    = ""
            try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
            isPresented = false
        } else {
            // Map common API errors to friendlier messages
            if let error = vm.error {
                switch true {
                case error.contains("not found") || error.contains("404"):
                    localError = "No user found with that username"
                case error.contains("already friends"):
                    localError = "You're already friends with this person"
                case error.contains("already sent"):
                    localError = "You already sent them a request"
                case error.contains("already sent you"):
                    localError = "They already sent you a request — check Added Me"
                default:
                    localError = error
                }
                vm.error = nil
            }
        }
    }
}

// ── Helpers ───────────────────────────────────────────────────────────────────

private struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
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

    

