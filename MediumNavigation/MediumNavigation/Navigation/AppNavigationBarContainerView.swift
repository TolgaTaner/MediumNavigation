//
//  AppNavigationBarContainerView.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 26.03.2025.
//

import SwiftUI

struct AppNavigationBarContainerView<Content: View>: View {
    
    let content: Content
    let navigationType: AppNavigationViewParameters
    
    init(navigationType: AppNavigationViewParameters,
         @ViewBuilder content: () -> Content) {
        self.navigationType = navigationType
        self.content = content()
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                switch navigationType {
                case .home(let title, let selectedSortType):
                    AppNavigationBarView.home(title: title, selectedSortType: selectedSortType)
                        
                case .detail(let title):
                    AppNavigationBarView.detail(title: title)
                    
                }
                content
            }.navigationBarBackButtonHidden(true)
        }
    }
}
