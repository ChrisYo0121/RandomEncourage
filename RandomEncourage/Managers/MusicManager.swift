//
//  MusicManager.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/8/7.
//

import Foundation
import AVFoundation
import Observation

@Observable
class MusicManager {
    static let shared = MusicManager()
    private var audioPlayer: AVAudioPlayer?
    var isPlaying = false
    
    private init() {}
    
    func setupAudio() {
        guard let path = Bundle.main.path(forResource: "background_music", ofType: "mp3") else {
            print("找不到音樂檔案")
            return
        }
        
        let url = URL(fileURLWithPath: path)
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = -1 // 無限循環播放
            audioPlayer?.prepareToPlay()
            
            // 設定音訊會話
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try AVAudioSession.sharedInstance().setActive(true)
            
        } catch {
            print("音樂設定失敗: \(error)")
        }
    }
    
    func playMusic() {
        audioPlayer?.play()
        isPlaying = true
    }
    
    func pauseMusic() {
        audioPlayer?.pause()
        isPlaying = false
    }
    
    func toggleMusic() {
        if isPlaying {
            pauseMusic()
        } else {
            playMusic()
        }
    }
}