//
//  SignInViewModel.swift
//  Macro
//
//  Created by Linda on 11/06/2026.
//
// SignInViewModel.swift

import Foundation
import AuthenticationServices
import Combine

@MainActor
class SignInViewModel: ObservableObject {

    @Published var isLoading = false
    @Published var error     : String?

    // ── Sign in with Apple ────────────────────────────────────────────────────
    // Receives the full credential — AuthService handles token extraction
    // and full name saving internally, no need to do it in the VM or View

    func signIn(credential: ASAuthorizationAppleIDCredential) async -> Bool {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            try await AuthService.shared.signIn(credential: credential)
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    // ── Demo sign in (DEBUG only) ─────────────────────────────────────────────

    #if DEBUG
    func signInWithDemo(email: String, password: String) async -> Bool {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            try await AuthService.shared.signInWithEmailPassword(
                email    : email,
                password : password
            )
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }
    #endif
}
