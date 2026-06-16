// FriendshipViewModel.swift

import Foundation
import Combine

@MainActor
class FriendshipViewModel: ObservableObject {

    @Published var friends          : [FriendModel]      = []
    @Published var incomingRequests : [IncomingRequest]  = []
    @Published var outgoingRequests : [OutgoingRequest]  = []
    @Published var isLoading        : Bool               = false
    @Published var error            : String?
    @Published var currentUsername: String = ""

    // Tracks whether we've loaded at least once
    // so the sheet doesn't re-fetch every time it opens
    private var hasLoaded = false

    var friendsCount: Int { friends.count }

    private let service = FriendService.shared

    // ── Load once ─────────────────────────────────────────────────────────────
    // Call from .task — safe to call multiple times, only fetches if not loaded.
    // Pass force: true to bypass the cache (e.g. on pull-to-refresh).

//    func loadFriends(force: Bool = false) async {
//        guard !hasLoaded || force else { return }
//        isLoading = true
//        error     = nil
//        defer { isLoading = false }
//
//        do {
//            let response     = try await service.getFriendsList()
//            friends          = response.friends
//            incomingRequests = response.incomingRequests
//            outgoingRequests = response.outgoingRequests
//            hasLoaded        = true
//        } catch {
//            self.error = error.localizedDescription
//        }
//    }
    func loadFriends(force: Bool = false) async {
        guard !hasLoaded || force else { return }
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
                let response     = try await service.getFriendsList()
                friends          = response.friends
                incomingRequests = response.incomingRequests
                outgoingRequests = response.outgoingRequests
                hasLoaded        = true
                
                
                let profile      = try await ProfileService.shared.getProfile()
                currentUsername  = profile.profile.username
                
            } catch {
                self.error = error.localizedDescription
            }
    }

    // ── Send invite ───────────────────────────────────────────────────────────

    func sendInvite(to addresseeId: String) async {
        error = nil
        do {
            let friendship = try await service.sendInvite(to: addresseeId)
            _ = friendship
            await loadFriends(force: true)
        } catch {
            self.error = error.localizedDescription
        }
    }

    // ── Accept ────────────────────────────────────────────────────────────────

    func acceptInvite(friendshipId: String) async {
        error = nil
        do {
            try await service.acceptInvite(friendshipId: friendshipId)
            await loadFriends(force: true)
        } catch {
            self.error = error.localizedDescription
        }
    }

    // ── Reject incoming ───────────────────────────────────────────────────────

   
    // ── Reject incoming ───────────────────────────────────────────────────────────
    func rejectInvite(friendshipId: String) async {
        error = nil
        do {
            try await service.rejectInvite(friendshipId: friendshipId)
            // Reassign instead of mutating in place
            incomingRequests = incomingRequests.filter { $0.id != friendshipId }
        } catch {
            self.error = error.localizedDescription
        }
    }

    // ── Cancel outgoing invite ────────────────────────────────────────────────────
    func cancelInvite(friendshipId: String) async {
        error = nil
        do {
            try await service.deleteFriend(friendshipId: friendshipId)
            outgoingRequests = outgoingRequests.filter { $0.id != friendshipId }
        } catch {
            self.error = error.localizedDescription
        }
    }

    // ── Delete confirmed friend ───────────────────────────────────────────────────
    func deleteFriend(friendshipId: String) async {
        error = nil
        do {
            try await service.deleteFriend(friendshipId: friendshipId)
            friends = friends.filter { $0.friendshipId != friendshipId }
        } catch {
            self.error = error.localizedDescription
        }
    }
}
