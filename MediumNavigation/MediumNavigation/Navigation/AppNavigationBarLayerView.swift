//
//  AppNavigationBarLayerView.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 17.08.2025.
//

import SwiftUI

struct AppNavigationBarLayerView<Content: View>: View {
    
    let content: Content
    let navigationType: AppNavigationViewParameters
    
    init(navigationType: AppNavigationViewParameters,
         @ViewBuilder content: () -> Content) {
        self.navigationType = navigationType
        self.content = content()
    }
    
    var body: some View {
        AppNavigationBarContainerView(navigationType: navigationType) {
            ZStack {
                Color(.clear).ignoresSafeArea()
                content
            }
        }
    }
}
