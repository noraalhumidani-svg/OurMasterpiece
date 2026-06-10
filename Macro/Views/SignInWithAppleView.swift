// QuickSignInView.swift
// Drop into your project to test Sign in with Apple + Supabase linking.
// Shows the session token and profile after sign-in.

import SwiftUI
import AuthenticationServices
internal import Auth

struct SignInWithAppleView: View {
    let flowManager: AppFlowManager

    @State private var status  = "خريطتك الحالية"
    @State private var token   = ""
    @State private var profile = ""
    @State private var loading = false
    @State private var error   = ""

    var body: some View {
        VStack(spacing: 24) {
            // ── Status ────────────────────────────────────────────────────────
            VStack(spacing: 6) {
                Image(systemName: token.isEmpty ? "person.slash" : "checkmark.seal.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.secondary )
                Text(status)
                    .font(.appHeadline)
                    .multilineTextAlignment(.center)
            }
            .padding(.top, 40)

            // ── Sign in button ────────────────────────────────────────────────
            if token.isEmpty {
                SignInWithAppleButton { request in
                    request.requestedScopes = [.email, .fullName]
                } onCompletion: { result in
                    Task { 
                        await handleSignIn(result: result)
                    }
                }
                .frame(height: 50)
                .padding(.horizontal, 40)
                .disabled(loading)
            } else {
                Button(role: .destructive) {
                    Task { await signOut() }
                } label: {
                    Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                }
                .buttonStyle(.bordered)
                
                Button {
                    flowManager.completeSignIn()
                } label: {
                    Text("Next")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color("PrimaryColor"))
                        .cornerRadius(20)
                }
                .padding(.horizontal, 40)
            }

            if loading { ProgressView() }

            // ── Token ─────────────────────────────────────────────────────────
            if !token.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Access Token", systemImage: "key.fill")
                        .font(.appCaption).fontWeight(.semibold).foregroundStyle(.secondary)
                    Text(String(token.prefix(60)) + "…")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.primary)
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))
                    Button {
                        UIPasteboard.general.string = token
                        status = "Token copied ✓"
                    } label: {
                        Label("Copy Full Token", systemImage: "doc.on.doc")
                            .font(.appCaption)
                    }
                }
                .padding(.horizontal)
            }

            // ── Profile ───────────────────────────────────────────────────────
            if !profile.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Profile Row in DB", systemImage: "person.text.rectangle")
                        .font(.appCaption).fontWeight(.semibold).foregroundStyle(.secondary)
                    Text(profile)
                        .font(.system(.caption2, design: .monospaced))
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))
                }
                .padding(.horizontal)
            }

            // ── Error ─────────────────────────────────────────────────────────
            if !error.isEmpty {
                Text(error)
                    .font(.appCaption)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()
        }
        .navigationTitle("Sign In Test")
        .navigationBarTitleDisplayMode(.inline)
    }

    // ── Handlers ──────────────────────────────────────────────────────────────

    func handleSignIn(result: Result<ASAuthorization, Error>) async {
        loading = true
        error   = ""
        defer { loading = false }

        do {
            guard let credential = try result.get().credential
                    as? ASAuthorizationAppleIDCredential
            else { return }

            // 1. Sign in via AuthService (links Apple → Supabase → profiles trigger)
            try await AuthService.shared.signIn(credential: credential)

            // 2. Get the session through AuthService
            let session = try await AuthService.shared.getCurrentSession()
            token  = session.accessToken
            status = "Signed in ✓"

            // 3. Fetch the profile to confirm DB row was created
            await fetchProfile()

        } catch {
            self.error  = error.localizedDescription
            self.status = "Sign in failed"
        }
    }

    func fetchProfile() async {
        do {
            let response = try await ProfileService.shared.getProfile()
            let p = response.profile
            profile = """
            id:           \(p.id)
            username:     \(p.username)
            display_name: \(p.displayName ?? "—")
            spots:        \(response.spotsCount)
            friends:      \(response.friendsCount)
            """
        } catch {
            profile = "Profile fetch failed: \(error.localizedDescription)"
        }
    }

    func signOut() async {
        do {
            try await AuthService.shared.signOut()
            token   = ""
            profile = ""
            status  = "Signed out"
            ProfileManager.shared.signOut()
            flowManager.signOut()
        } catch {
            self.error = error.localizedDescription
        }
    }
}

//#Preview {
//    NavigationStack { QuickSignInView() }
//}
