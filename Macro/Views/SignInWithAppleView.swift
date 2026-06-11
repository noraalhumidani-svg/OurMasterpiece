import SwiftUI
import AuthenticationServices

struct SignInWithAppleView: View {
    let flowManager: AppFlowManager

    @StateObject private var vm = SignInViewModel()

    var body: some View {
        VStack(spacing: 16) {



            Spacer()

            
                Image("marreet_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                
             
                    .font(.system(size: 48))
                    .foregroundStyle(.blue)

                Text("Marreet")
                    .font(.appTitle)

                Text("Discover and share the best spots around you.")
                    .font(.appHeadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }

            Spacer()

            SignInWithAppleButton { request in
                request.requestedScopes = [.email, .fullName]
            } onCompletion: { result in
                Task {
                    guard let credential = try? result.get().credential
                            as? ASAuthorizationAppleIDCredential
                    else { return }

                    let success = await vm.signIn(credential: credential)
                    if success { flowManager.completeSignIn() }
                }
            }
            .frame(height: 50)
            .padding(.horizontal, 40)
            .disabled(vm.isLoading)

            if vm.isLoading {
                ProgressView()
            }

            if let error = vm.error {
                Text(error)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()

            Text("Join your friends and explore hidden gems nearby.")
                .font(.appCaption)
                .foregroundStyle(.secondary)
                .padding(.bottom, 20)
            // ── Sign in with Apple ─────────────────────────────────────────────
//            SignInWithAppleButton { request in
//                request.requestedScopes = [.email, .fullName]
//            } onCompletion: { result in
//                Task {
//                    // Extract credential and pass directly to VM
//                    // AuthService handles everything else internally
//                    guard let credential = try? result.get().credential
//                            as? ASAuthorizationAppleIDCredential
//                    else { return }
//
//                    let success = await vm.signIn(credential: credential)
//                    if success { flowManager.completeSignIn() }
//                }
//            }
//            .frame(height: 50)
//            .padding(.horizontal, 40)
//            .disabled(vm.isLoading)
//
//            if vm.isLoading { ProgressView() }

//            if let error = vm.error {
//                Text(error)
//                    .font(.caption)
//                    .foregroundStyle(.red)
//                    .multilineTextAlignment(.center)
//                    .padding(.horizontal)
//            }

//            Spacer()

            // ── Demo accounts — stripped out in App Store builds ───────────────
            #if DEBUG
            VStack(spacing: 10) {
                Divider()
                Text("App Review")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                HStack(spacing: 12) {
                    Button("Demo A") {
                        Task {
                            let success = await vm.signInWithDemo(
                                email    : "reviewer1@yourdomain.com",
                                password : "DemoPass123!"
                            )
                            if success { flowManager.completeSignIn() }
                        }
                    }
                    .buttonStyle(.bordered)

                    Button("Demo B") {
                        Task {
                            let success = await vm.signInWithDemo(
                                email    : "reviewer2@yourdomain.com",
                                password : "DemoPass123!"
                            )
                            if success { flowManager.completeSignIn() }
                        }
                    }
                    .buttonStyle(.bordered)
                }
                .padding(.bottom, 8)
            }
            #endif
        }
    }

