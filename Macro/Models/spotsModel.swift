//
//  spotsModel.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 24/12/1447 AH.
//

import Foundation
struct Spot: Codable, Identifiable {
    let id             : String
    let ownerId        : String
    let title          : String
    let message        : String?
    let imageUrl       : String?
    let latitude       : Double
    let longitude      : Double
    let visibilityMode : String
    let createdAt      : String
    let owner          : Profile?
    let distanceMeters : Double?

    enum CodingKeys: String, CodingKey {
        case id, title, message, latitude, longitude, owner
        case ownerId        = "owner_id"
        case imageUrl       = "image_url"
        case visibilityMode = "visibility_mode"
        case createdAt      = "created_at"
        case distanceMeters = "distance_meters"
    }
}

struct SpotResponse: Codable {
    let spot        : Spot
    let visitCount  : Int
    let visitedByMe : Bool

    enum CodingKeys: String, CodingKey {
        case spot
        case visitCount  = "visit_count"
        case visitedByMe = "visited_by_me"
    }
}

struct AddSpotResponse: Codable {
    let spot: Spot
}

struct NearbySpotsResponse: Codable {
    let spots: [Spot]
}
