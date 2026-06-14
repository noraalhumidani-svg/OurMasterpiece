// AddNameVM.swift

import Foundation
import Combine

@MainActor
class AddNameVM: ObservableObject {

    @Published var name         : String  = ""
    @Published var isLoading    : Bool    = false
    @Published var errorMessage : String? = nil

    private let avatarURL   : String
    private let flowManager : AppFlowManager

    init(avatarURL: String, flowManager: AppFlowManager) {
        self.avatarURL   = avatarURL
        self.flowManager = flowManager
    }

    func saveName() async {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else {
            errorMessage = "Please enter your name"
            return
        }

        isLoading    = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            // registerProfile is used for both first-time setup and updates.
            // Username is auto-generated from the display name since the user
            // doesn't pick one explicitly at this step.
            let _ = try await ProfileService.shared.registerProfile(
                username    : generateUsername(from: trimmed),
                displayName : trimmed,
                avatarUrl   : avatarURL
            )

            flowManager.userName = trimmed
            flowManager.completeNameEntry()

        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // ── Helpers ───────────────────────────────────────────────────────────────
    // Generates a unique username from the display name.
    // "Linda Smith" → "linda_smith_a3f2"
    // The 4-char suffix prevents collisions between users with the same name.

    private func generateUsername(from name: String) -> String {
        let base = name
            .lowercased()
            .replacingOccurrences(of: " ", with: "_")
            .filter { $0.isLetter || $0 == "_" || $0 == "_" }
        let suffix = String(UUID().uuidString.prefix(4).lowercased())
        return "\(base)_\(suffix)"
    }
}
