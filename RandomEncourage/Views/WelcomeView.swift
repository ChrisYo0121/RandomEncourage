//
//  WelcomeView.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/7/31.
//

import SwiftUI

struct WelcomeView: View {
    @State private var showGenderSelection = false
    
    var body: some View {
        if showGenderSelection {
            GenderSelectionView()
        } else {
            ZStack {
                // 背景圖片
                Image("020_title")
                    .resizable()
                    .ignoresSafeArea(.all)
                
                VStack(spacing: 50) {
//                    Spacer()
                    
                    // 標題 - 特殊佈局
                    VStack(spacing: -100) {
                        // Random 行 - 靠左對齊
                        HStack {
                            HStack(spacing: 5) {
                                Text("R")
                                    .font(.custom("ChenYuluoyan-Thin-Monospaced", size: 140))
                                    .foregroundColor(.orange)
                                Text("andom")
                                    .font(.custom("ChenYuluoyan-Thin-Monospaced", size: 80))
                                    .foregroundColor(.orange)
                            }
                            Spacer() // 添加 Spacer 推送內容到左側
                        }
                        
                        // Encourage 行 - 靠右對齊
                        HStack {
                            Spacer() // Spacer 在前面推送內容到右側
                            HStack(spacing: 5) {
                                Text("E")
                                    .font(.custom("ChenYuluoyan-Thin-Monospaced", size: 140))
                                    .foregroundColor(.orange)
                                Text("ncourage")
                                    .font(.custom("ChenYuluoyan-Thin-Monospaced", size: 80))
                                    .foregroundColor(.orange)
                            }
                        }
                    }
                    .multilineTextAlignment(.center)
                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    Spacer()
                    
                    // 點擊繼續按鈕
                    Button(action: {
                        showGenderSelection = true
                    }) {
                        Text("點擊繼續")
                            .font(.title)
                            .foregroundColor(.white)
                            .padding(.horizontal, 50)
                            .padding(.vertical, 20)
                            .background(Color.white.opacity(0.3))
                            .clipShape(RoundedRectangle(cornerRadius: 25))
                            .overlay(
                                RoundedRectangle(cornerRadius: 25)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    WelcomeView()
}
