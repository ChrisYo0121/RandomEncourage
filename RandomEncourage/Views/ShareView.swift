//
//  ShareView.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/8/18.
//

import SwiftUI

struct ShareView: View {
    let backgroundImageName: String
    let quote: String
    
    var body: some View {
        ZStack {
            // 背景圖片
            Image(backgroundImageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 375, height: 667) // iPhone 標準尺寸
                .clipped()
            
            // 鼓勵語
            Text(quote)
                .font(.custom("ChenYuluoyan-Thin-Monospaced", size: 65))
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .padding(.horizontal, 20)
        }
        .frame(width: 375, height: 667)
    }
}

#Preview {
    ShareView(backgroundImageName: "010", quote: "這是一個測試鼓勵語，用來檢查分享視圖的顯示效果")
}
