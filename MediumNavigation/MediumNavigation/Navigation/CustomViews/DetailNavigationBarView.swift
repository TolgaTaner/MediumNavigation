//
//  DetailNavigationBarView.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 25.03.2025.
//

import SwiftUI

struct DetailNavigationBarView: View {
    let title: String
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            // Back Button
            Button {
                presentationMode.wrappedValue.dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
            }
            .frame(width: 44, height: 44)
            .frame(maxWidth: .infinity, alignment: .leading)
            .offset(x: -20)
            
            // Title
            Text(title)
                .font(.title2)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, alignment: .center)
            
            // Alarm Button
            Button {
            } label: {
                Image(systemName: "light.beacon.min.fill")
                    .font(.system(size: 16, weight: .semibold))
            }
            .frame(width: 44, height: 44)
        }
        .frame(height: 44)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity, alignment: .trailing)
        .offset(x: 20)
    }
} 
