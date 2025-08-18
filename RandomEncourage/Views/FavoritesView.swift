//
//  FavoritesView.swift
//  RandomEncourage
//
//  Created by chrisMini on 2025/8/12.
//

import SwiftUI

struct FavoritesView: View {
    var viewModel: QuoteViewModel

    var body: some View {
        List {
            if viewModel.favorites.isEmpty {
                Text("目前沒有收藏")
                    .foregroundColor(.gray)
            } else {
                ForEach(viewModel.favorites, id: \.self) { quote in
                    Text(quote)
                        .padding(.vertical, 8)
                }
                .onDelete(perform: deleteFavorite)
            }
        }
        .navigationTitle("我的收藏")
        .toolbar {
            if !viewModel.favorites.isEmpty {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("清除全部") {
                        viewModel.clearAllFavorites()
                    }
                }
            }
        }
    }
    
    private func deleteFavorite(at offsets: IndexSet) {
        for index in offsets {
            let quoteToRemove = viewModel.favorites[index]
            viewModel.favorites.removeAll { $0 == quoteToRemove }
        }
    }
}

#Preview {
    NavigationStack {
        FavoritesView(viewModel: QuoteViewModel())
    }
}