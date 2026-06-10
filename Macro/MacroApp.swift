//
//  MacroApp.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 24/11/1447 AH.
//

import SwiftUI
@main
struct MacroApp: App {
    init() {
        print(Bundle.main.object(forInfoDictionaryKey: "DATABASE_URL") ?? "missing")
        print(Bundle.main.object(forInfoDictionaryKey: "DATABASE_KEY") ?? "missing")
    }
    var body: some Scene {
        WindowGroup {
            RootView() 
        }
    }
}

struct RootView: View {
    @State private var showSignIn = false

    var body: some View {
        NavigationStack {
            OnboardingView {
                showSignIn = true
            }
            .navigationDestination(isPresented: $showSignIn) {
                SignInWithAppleView()
            }
        }
    }
}

enum Config {

    static let databaseURL =
        Bundle.main.object(
            forInfoDictionaryKey: "DATABASE_URL"
        ) as! String

    static let databaseKey =
        Bundle.main.object(
            forInfoDictionaryKey: "DATABASE_KEY"
        ) as! String
}
