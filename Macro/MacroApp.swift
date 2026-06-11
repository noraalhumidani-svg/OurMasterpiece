//
//  MacroApp.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 24/11/1447 AH.
//

import SwiftUI
@main
struct MacroApp: App {
//    init() {
//        print(Bundle.main.object(forInfoDictionaryKey: "DATABASE_URL") ?? "missing")
//        print(Bundle.main.object(forInfoDictionaryKey: "DATABASE_KEY") ?? "missing")
//    }
    var body: some Scene {
        WindowGroup {
            RootView() 
        }
    }
}

struct RootView: View {
    @StateObject private var flowManager = AppFlowManager()

    var body: some View {
        NavigationStack {
            Group {
                switch flowManager.currentFlow {
                case .loading:
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.black)
                        
                case .onboarding:
                    OnboardingView {
                        flowManager.completeOnboarding()
                    }
                    
                case .signIn:
                    SignInWithAppleView(flowManager: flowManager)
                    
                case .chooseAvatar:
                    ChooseAvatarView { avatarURL in
                        flowManager.completeAvatarSelection(avatarURL: avatarURL)
                    }
                    
                case .addName:
                    AddNameView(
                        avatarURL: flowManager.selectedAvatarURL,
                        flowManager: flowManager
                    )
                    
                case .main:
                    MainView()
                }
            }
        }
        .environmentObject(flowManager)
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
