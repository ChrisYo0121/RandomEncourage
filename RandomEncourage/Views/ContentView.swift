//
//  ContentView.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/7/31.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel: QuoteViewModel
    @State private var musicManager = MusicManager.shared
    
    // 背景圖檔名稱列表
    private let photoNames = ["001", "002", "003", "004", "005", "010", "011", "012", "013", "014", "015", "016", "017", "018", "019"]
    @State private var currentBackgroundName = "010"
    @State private var currentPhotoIndex = 5 // 對應 "010" 在陣列中的位置
    @State private var backgroundOpacity: Double = 1.0
    @State private var showingShareSheet = false
    @State private var shareImage: UIImage?
    
    // 初始化方法來接受性別參數
    init(userGender: Gender) {
        _viewModel = State(initialValue: QuoteViewModel(userGender: userGender))
    }
    
    // 輪播更換背景 - 帶淡出動畫
    private func changeBackground() {
        // 先淡出
        withAnimation(.easeInOut(duration: 0.9)) {
            backgroundOpacity = 0.0
        }
        
        // 延遲後更換圖片並淡入
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            currentPhotoIndex = (currentPhotoIndex + 1) % photoNames.count
            currentBackgroundName = photoNames[currentPhotoIndex]
            
            withAnimation(.easeInOut(duration: 0.3)) {
                backgroundOpacity = 1.0
            }
        }
    }
    
    // 將視圖轉換為圖片
    private func createShareImage() -> UIImage? {
        let shareView = ShareView(backgroundImageName: currentBackgroundName, quote: viewModel.currentQuote)
        let controller = UIHostingController(rootView: shareView)
        controller.view.bounds = CGRect(origin: .zero, size: CGSize(width: 375, height: 667))
        controller.view.backgroundColor = UIColor.clear
        
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 375, height: 667))
        return renderer.image { _ in
            controller.view.drawHierarchy(in: controller.view.bounds, afterScreenUpdates: true)
        }
    }
    
    // 分享功能
    private func shareContent() {
        if let image = createShareImage() {
            shareImage = image
            showingShareSheet = true
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // 背景圖片
                Image(currentBackgroundName)
                    .resizable()
                    .ignoresSafeArea(.all)
                    .opacity(backgroundOpacity) // 綁定透明度
                
                VStack {
                    HStack {
                        Spacer()
                        Button(action: {
                            musicManager.toggleMusic()
                        }) {
                            Image(systemName: musicManager.isPlaying ? "speaker.wave.2.fill" : "speaker.slash.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .padding()
                        }
                    }
                    Spacer()
                }
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    // 顯示鼓勵語
                    Text(viewModel.currentQuote)
                        .font(.custom("ChenYuluoyan-Thin-Monospaced", size:65 ))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                        .multilineTextAlignment(.center)
                        .lineLimit(nil)
                        .padding(.horizontal, 5)
                    
                    Spacer()
                    
                    // 生成按鈕
                    Button(action: {
                        viewModel.generateRandomQuote()
                    }) {
                        Text("獲取鼓勵語")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 25)
                            .shadow(color: .black.opacity(0.8), radius: 3, x: 2, y: 2)
                            .background(Color.white.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 36))
                    }
                    
                    // 分享與收藏按鈕
                    HStack(spacing: 60) {
                        Button(action: {
                            shareContent()
                        }) {
                            Image(systemName: "square.and.arrow.up")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                        }
                        
                        Button(action: {
                            viewModel.addFavorite()
                        }) {
                            Image(systemName: "heart")
                                .font(.largeTitle)
                                .foregroundColor(viewModel.favorites.contains(viewModel.currentQuote) ? .red : .white)
                        }
                    }
                    .padding(.top, 20)
                    
                    Spacer()
                    
                    // 底部按鈕
                    HStack(spacing: 40) {
                        NavigationLink(destination: FavoritesView(viewModel: viewModel)) {
                            Text("我的收藏")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color.gray.opacity(0.5))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                        
                        Button(action: {
                            changeBackground()
                        }) {
                            Text("更換主題")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color.gray.opacity(0.5))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(.bottom, 30)
                }
                .padding()
            }
        }
        .sheet(isPresented: $showingShareSheet) {
            if let image = shareImage {
                ActivityViewController(activityItems: [image])
            }
        }
        .onAppear {
            // 進入 ContentView 時開始播放音樂
            if !musicManager.isPlaying {
                musicManager.playMusic()
            }
        }
    }
}

#Preview {
    ContentView(userGender: .male)
}
