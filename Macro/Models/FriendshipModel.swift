//
//  FriendsModel.swift
//  Macro
//
//  Created by Linda on 07/06/2026.
//



// ── Friendship ────────────────────────────────────────────────────────────────

struct Friendship: Codable, Identifiable {
    let id          : String
    let requesterId : String
    let addresseeId : String
    let status      : String
    let createdAt   : String
    let updatedAt   : String

    enum CodingKeys: String, CodingKey {
        case id, status
        case requesterId = "requester_id"
        case addresseeId = "addressee_id"
        case createdAt   = "created_at"
        case updatedAt   = "updated_at"
    }
}

struct FriendModel: Codable, Identifiable {
    var id           : String { friendshipId }
    let friendshipId : String
    let since        : String
    let profile      : Profile

    enum CodingKeys: String, CodingKey {
        case since, profile
        case friendshipId = "friendship_id"
    }
}

struct IncomingRequest: Codable, Identifiable {
    let id        : String
    let createdAt : String
    let requester : Profile

    enum CodingKeys: String, CodingKey {
        case id, requester
        case createdAt = "created_at"
    }
}

struct OutgoingRequest: Codable, Identifiable {
    let id        : String
    let createdAt : String
    let addressee : Profile

    enum CodingKeys: String, CodingKey {
        case id, addressee
        case createdAt = "created_at"
    }
}

struct FriendsListResponse: Codable {
    let friends          : [FriendModel]
    let incomingRequests : [IncomingRequest]
    let outgoingRequests : [OutgoingRequest]

    enum CodingKeys: String, CodingKey {
        case friends
        case incomingRequests = "incoming_requests"
        case outgoingRequests = "outgoing_requests"
    }
}

struct FriendshipResponse: Codable {
    let friendship: Friendship
}

struct SuccessResponse: Codable {
    let success: Bool
}
