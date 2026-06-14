// AuthService.swift

import Foundation
import Supabase
import AuthenticationServices

class AuthService {

    static let shared = AuthService()
    private init() {}

    let supabase = SupabaseClient(
        supabaseURL: URL(string: APIConfig.databaseURL)!,
        supabaseKey: APIConfig.databaseKey
    )

    // ── Sign in with Apple ────────────────────────────────────────────────────
    // Call this from your SignInWithAppleButton onCompletion handler.
    // Stores the access token in APIClient so all other services can use it.

    func signIn(credential: ASAuthorizationAppleIDCredential) async throws {
        guard let idToken = credential.identityToken
            .flatMap({ String(data: $0, encoding: .utf8) })
        else { throw APIError.badRequest("Failed to extract Apple identity token") }

        try await supabase.auth.signInWithIdToken(
            credentials: .init(provider: .apple, idToken: idToken)
 
        )
//        print(idToken)
        // Save full name on first sign-in — Apple only sends it once
        if let fullName = credential.fullName {
            let name = [fullName.givenName, fullName.middleName, fullName.familyName]
                .compactMap { $0 }.joined(separator: " ")
            if !name.isEmpty {
                try await supabase.auth.update(
                    user: UserAttributes(data: ["full_name": .string(name)])
                )
            }
        }

        // Inject token into the shared API client
        let session = try await supabase.auth.session
        APIClient.shared.accessToken = session.accessToken
    }

    func signOut() async throws {
        try await supabase.auth.signOut()
        APIClient.shared.accessToken = nil
    }

    func refreshSessionIfNeeded() async throws {
        let session = try await supabase.auth.session
        APIClient.shared.accessToken = session.accessToken
    }
    
    
    // ── Demo sign in — email/password (DEBUG only) ────────────────────────────
 
    #if DEBUG
    func signInWithEmailPassword(email: String, password: String) async throws {
        try await supabase.auth.signIn(email: email, password: password)
        let session = try await supabase.auth.session
        APIClient.shared.accessToken = session.accessToken
    }
    #endif
    
    // ── Session Management ────────────────────────────────────────────────────
    
    /// Check if user is currently authenticated
    func isAuthenticated() async -> Bool {
        do {
            _ = try await supabase.auth.session
            return true
        } catch {
            return false
        }
    }
    
    /// Get current session if available
    func getCurrentSession() async throws -> Session {
        return try await supabase.auth.session
    }
    
    /// Get current user if available
    func getCurrentUser() async throws -> User {
        return try await supabase.auth.currentUser!
    }
}
