// FriendService.swift

import Foundation

class FriendService {

    static let shared = FriendService()
    private init() {}

    private let client = APIClient.shared

    func getFriendsList() async throws -> FriendsListResponse {
        try await client.request(.friendsList)
    }

    func sendInvite(to addresseeId: String) async throws -> Friendship {
        let body = SendInviteRequest(addresseeId: addresseeId)
        let response: FriendshipResponse = try await client.request(
            .sendInvite, method: "POST", body: body
        )
        return response.friendship
    }

    func acceptInvite(friendshipId: String) async throws -> Friendship {
        let body = FriendshipActionRequest(friendshipId: friendshipId)
        let response: FriendshipResponse = try await client.request(
            .acceptInvite, method: "POST", body: body
        )
        return response.friendship
    }

    func rejectInvite(friendshipId: String) async throws -> Friendship {
        let body = FriendshipActionRequest(friendshipId: friendshipId)
        let response: FriendshipResponse = try await client.request(
            .rejectInvite, method: "POST", body: body
        )
        return response.friendship
    }

    func deleteFriend(friendshipId: String) async throws -> Bool {
        let body = FriendshipActionRequest(friendshipId: friendshipId)
        let response: SuccessResponse = try await client.request(
            .deleteFriend, method: "POST", body: body
        )
        return response.success
    }
}
