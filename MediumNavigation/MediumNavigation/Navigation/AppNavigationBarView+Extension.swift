//
//  AppNavigationBarView+Extension.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 8.08.2025.
//

import SwiftUI

extension AppNavigationBarView where Content == EmptyView {
    static func empty(backgroundColor: Color = .gray) -> AppNavigationBarView<EmptyView> {
        AppNavigationBarView(
            backgroundColor: backgroundColor,
            content: { EmptyView() }
        )
    }
}

extension AppNavigationBarView where Content == DetailNavigationBarView {
    static func detail(title: String, backgroundColor: Color = .gray) -> AppNavigationBarView<DetailNavigationBarView> {
        AppNavigationBarView<DetailNavigationBarView>(
            backgroundColor: .gray,
            content: { DetailNavigationBarView(title: title) }
        )
    }
}

extension AppNavigationBarView where Content == HomeNavigationBarView {
    static func home(title: String,
                       selectedSortType: Binding<String>,
                       backgroundColor: Color = .gray) -> AppNavigationBarView<HomeNavigationBarView> {
        AppNavigationBarView<HomeNavigationBarView>(
            backgroundColor: .gray,
            content: { HomeNavigationBarView(title: title, selectedSortType: selectedSortType) }
        )
    }
}
