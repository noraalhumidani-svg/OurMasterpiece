//
//  VisitsModel.swift
//  Macro
//
//  Created by Linda on 15/06/2026.
//

struct Visit: Codable, Identifiable {
    let id         : String
    let visitorId  : String
    let spotId     : String
    let visitedAt  : String

    enum CodingKeys: String, CodingKey {
        case id
        case visitorId = "visitor_id"
        case spotId    = "spot_id"
        case visitedAt = "visited_at"
    }
}

struct VisitResponse: Codable {
    let visit        : Visit
    let totalVisits  : Int

    enum CodingKeys: String, CodingKey {
        case visit
        case totalVisits = "total_visits"
    }
}
