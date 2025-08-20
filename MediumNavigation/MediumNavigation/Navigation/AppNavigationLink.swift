//
//  AppNavigationLink.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 26.03.2025.
//

import SwiftUI

struct AppNavigationLink<Label: View, Destination: View>: View {
    
    let destination: Destination
    let label: Label
    let type: AppNavigationViewParameters
    @State private var isPresenting: Bool
    
    init(type: AppNavigationViewParameters,
         destination: Destination, @ViewBuilder label: () -> Label) {
        self.type = type
        self.destination = destination
        self.isPresenting = false
        self.label = label()
    }
    
    var body: some View {
        if type.isPresenting {
            Button {
                isPresenting = true
            } label: {
                label
            }
            .sheet(isPresented: $isPresenting) {
                AppNavigationBarLayerView(navigationType: type) {
                    destination
                }
            }
        }
        else {
            NavigationLink {
                AppNavigationBarLayerView(navigationType: type) {
                    destination
                }
            } label: {
                label
            }
        }
    }
} 
