//
//  RandomEncourageApp.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/7/31.
//

import SwiftUI

@main
struct RandomEncourageApp: App {
    private let musicManager = MusicManager.shared

    init() {
        musicManager.setupAudio()
        // 移除自動播放音樂，改為在 ContentView 中播放
    }

    var body: some Scene {
        WindowGroup {
            WelcomeView()
        }
    }
}
