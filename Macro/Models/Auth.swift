//
//  Auth.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 21/12/1447 AH.
//

import Foundation
// ── Auth ──────────────────────────────────────────────────────────────────────

struct AuthResponse: Codable {
    let accessToken  : String
    let refreshToken : String
    let user         : AuthUser

    enum CodingKeys: String, CodingKey {
        case user
        case accessToken  = "access_token"
        case refreshToken = "refresh_token"
    }
}

struct AuthUser: Codable {
    let id    : String
    let email : String?
}

struct RegisterProfileResponse: Codable {
    let profile: Profile
}
