//
//  QuoteViewModel.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/7/31.
//

import Foundation
import Observation

@Observable
class QuoteViewModel {
    var currentQuote: String = "呼吸，\n慢活"
    var favorites: [String] = []        // 收藏清單
    var userGender: Gender = .male      // 用戶性別屬性
    
    // 初始化方法，接受性別參數
    init(userGender: Gender = .male) {
        self.userGender = userGender
        generateRandomQuote() // 根據性別生成初始鼓勵語
    }
    
    /// 根據用戶性別隨機選擇一句鼓勵語
    func generateRandomQuote() {
        let genderSpecificQuotes = QuoteModel.getQuotes(for: userGender)
        if let random = genderSpecificQuotes.randomElement() {
            currentQuote = random
        }
    }
    
    /// 加入收藏
    func addFavorite() {
        if favorites.contains(currentQuote) {
            // 已收藏 → 移除收藏
            favorites.removeAll { $0 == currentQuote }
        } else {
            // 未收藏 → 加入收藏
            favorites.append(currentQuote)
        }
    }
    
    /// 清除所有收藏
    func clearAllFavorites() {
        favorites.removeAll()
    }
}