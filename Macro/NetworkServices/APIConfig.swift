// APIConfig.swift
// Single source of truth for all API configuration.
// DATABASE_URL and DATABASE_KEY are read from Info.plist.

import Foundation

enum APIConfig {

    // ── Credentials ───────────────────────────────────────────────────────────

    static let databaseURL = Bundle.main.object(
        forInfoDictionaryKey: "DATABASE_URL"
    ) as! String

    static let databaseKey = Bundle.main.object(
        forInfoDictionaryKey: "DATABASE_KEY"
    ) as! String

    static var functionsBaseURL: String {
        "\(databaseURL)/functions/v1"
    }

    // ── Endpoints ─────────────────────────────────────────────────────────────

    enum Endpoint {
        // Auth
        case auth
        // Profile
        case registerProfile
        case getProfile(userId: String?)
        case updateProfile
        case deleteProfile
        // Spots
        case addSpot
        case nearbySpots(lat: Double, lng: Double, radius: Double)
        case getSpot(spotId: String)
        case uploadImage
        case deleteSpot
        // Visits
        case visitSpot
        // Friends
        case sendInvite
        case friendsList
        case acceptInvite
        case rejectInvite
        case deleteFriend
        // Leaderboard
        case leaderboard(period: LeaderboardPeriod)

        var path: String {
            switch self {
            case .auth:                          return "auth"
            case .registerProfile:               return "register-profile"
            case .updateProfile:                 return "update-profile"
            case .getProfile(let userId):
                if let id = userId {             return "get-profile?user_id=\(id)" }
                else {                           return "get-profile" }
            case .addSpot:                       return "add-spot"
            case .nearbySpots(let lat, let lng, let radius):
                return "nearby-spots?lat=\(lat)&lng=\(lng)&radius=\(radius)"
            case .getSpot(let spotId):           return "get-spot?spot_id=\(spotId)"
            case .uploadImage:                   return "upload-image"
            case .visitSpot:                     return "visit-spot"
            case .sendInvite:                    return "send-invite"
            case .friendsList:                   return "friends-list"
            case .acceptInvite:                  return "accept-invite"
            case .rejectInvite:                  return "reject-invite"
            case .deleteFriend:                  return "delete-friend"
            case .leaderboard(let period):       return "leaderboard?period=\(period.rawValue)"
            case .deleteProfile:
                return "delete-account"
            case .deleteSpot:
                return "delete-spot"
            }
        }

        var url: URL {
            URL(string: "\(APIConfig.functionsBaseURL)/\(path)")!
        }

        var requiresAuth: Bool {
            if case .auth = self { return false }
            return true
        }
    }
}

// ── Supporting types ──────────────────────────────────────────────────────────

enum LeaderboardPeriod: String {
    case weekly, monthly, yearly
}

enum VisibilityMode: String, Codable {
    case `private`, friends, custom
}
