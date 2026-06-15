//
//  LeaderboardModel.swift
//  Macro
//
//  Created by Linda on 15/06/2026.
//

// ── Leaderboard ───────────────────────────────────────────────────────────────

struct LeaderboardEntry: Codable, Identifiable {
    var id          : String { "\(profile.id)_\(period)" }
    let rank        : Int
    let spotsCount  : Int
    let periodStart : String
    let refreshedAt : String
    let profile     : Profile
    let period      : String

    enum CodingKeys: String, CodingKey {
        case rank, profile, period
        case spotsCount  = "spots_count"
        case periodStart = "period_start"
        case refreshedAt = "refreshed_at"
    }
}

struct LeaderboardResponse: Codable {
    let leaderboard : [LeaderboardEntry]
    let myRank      : Int?
    let myCount     : Int
    let period      : String

    enum CodingKeys: String, CodingKey {
        case leaderboard, period
        case myRank  = "my_rank"
        case myCount = "my_count"
    }
}
