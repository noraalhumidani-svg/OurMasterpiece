// LeaderboardService.swift

import Foundation

class LeaderboardService {

    static let shared = LeaderboardService()
    private init() {}

    private let client = APIClient.shared

    func getLeaderboard(period: LeaderboardPeriod = .weekly) async throws -> LeaderboardResponse {
        try await client.request(.leaderboard(period: period))
    }
}
