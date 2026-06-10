//
//  ChooseAvatarViewModel.swift
//  Macro
//
//  Created by aisha alh on 23/12/1447 AH.
//


import Foundation
import Combine

@MainActor
class ChooseAvatarViewModel: ObservableObject {
    
    @Published var avatarURLs: [String] = []
    @Published var selectedIndex: Int = 0
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let baseURL = "https://jfdfyoellmgcxygvcklz.supabase.co/storage/v1/object/public/avatars" // please use the connection like other vms
    
    // ── Load Avatars ──────────────────────────────────────────────────────
    func loadAvatars() {
        isLoading = true
        avatarURLs = (1...10).map { i in "\(baseURL)/avatar\(i).png" }
        isLoading = false
    }
    
    // ── Selected Avatar URL ───────────────────────────────────────────────
    var selectedAvatarURL: String? {
        guard !avatarURLs.isEmpty else { return nil }
        return avatarURLs[selectedIndex]
    }
}
