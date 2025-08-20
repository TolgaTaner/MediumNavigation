//
//  AppNavigationBarView.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 25.03.2025.
//

import SwiftUI

struct AppNavigationBarView<Content: View>: View {
    
    private let backgroundColor: Color
    private let content: Content
    private var navigationBarHeight: CGFloat { getNavigationBarHeight() }

    init(
        backgroundColor: Color = .gray,
        @ViewBuilder content: () -> Content
    ) {
        self.backgroundColor = backgroundColor
        self.content = content()
    }
    
    private func getNavigationBarHeight() -> CGFloat {
        let statusBarHeight: CGFloat
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            statusBarHeight = window.windowScene?.statusBarManager?.statusBarFrame.height ?? 0
        } else {
            statusBarHeight = 0
        }
        let standardNavigationBarHeight: CGFloat = 44
        let deviceHeight = UIScreen.main.bounds.height
        let isDeviceWithNotch = deviceHeight >= 812
        if isDeviceWithNotch {
            return statusBarHeight + standardNavigationBarHeight
        }
        return standardNavigationBarHeight
    }
    
    var body: some View {
        content
            .foregroundStyle(.white)
            .frame(height: navigationBarHeight)
            .frame(maxWidth: .infinity)
            .background(
                backgroundColor.ignoresSafeArea(edges: .top)
            )
    }
}

