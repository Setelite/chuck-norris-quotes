//
//  MainTabView.swift
//  WordCute
//
//  Created by MAXIM GORNOSTAEV on 1/17/26.
//

import SwiftUI

struct MainTabView: View {

    var body: some View {
        TabView {

            NavigationView {
                RandomQuoteView()
            }
            .tabItem {
                Label("Загрузка", systemImage: "arrow.down.circle")
            }

            NavigationView {
                QuotesListView()
            }
            .tabItem {
                Label("Цитаты", systemImage: "list.bullet")
            }

            NavigationView {
                CategoriesView()
            }
            .tabItem {
                Label("Категории", systemImage: "folder")
            }
        }
    }
}
