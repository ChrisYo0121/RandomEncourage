//
//  GenderSelectionView.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/8/12.
//

import SwiftUI

struct GenderSelectionView: View {
    @State private var selectedGender: Gender?
    @State private var showContentView = false
    
    var body: some View {
        if showContentView, let gender = selectedGender {
            ContentView(userGender: gender)
        } else {
            ZStack {
                // 背景圖片
                Image("002")
                    .resizable()
                    .ignoresSafeArea(.all)
                
                VStack(spacing: 50) {
                    Spacer()
                    
                    // 標題
                    Text("請選擇您的性別")
                        .font(.custom("ChenYuluoyan-Thin-Monospaced", size: 60))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    // 性別選擇按鈕
                    VStack(spacing: 30) {
                        ForEach(Gender.allCases, id: \.self) { gender in
                            Button(action: {
                                selectedGender = gender
                            }) {
                                Text(gender.rawValue)
                                    .font(.title)
                                    .foregroundColor(selectedGender == gender ? .black : .white)
                                    .padding(.horizontal, 60)
                                    .padding(.vertical, 20)
                                    .background(selectedGender == gender ? Color.white.opacity(0.9) : Color.white.opacity(0.3))
                                    .clipShape(RoundedRectangle(cornerRadius: 25))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 25)
                                            .stroke(Color.white, lineWidth: 2)
                                    )
                            }
                        }
                    }
                    
                    // 確認按鈕
                    if selectedGender != nil {
                        Button(action: {
                            showContentView = true
                        }) {
                            Text("確認")
                                .font(.title)
                                .foregroundColor(.white)
                                .padding(.horizontal, 50)
                                .padding(.vertical, 15)
                                .background(Color.green.opacity(0.7))
                                .clipShape(RoundedRectangle(cornerRadius: 25))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(Color.white, lineWidth: 2)
                                )
                        }
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.3), value: selectedGender)
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    GenderSelectionView()
}
