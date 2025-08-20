//
//  HomeNavigationBarView.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 25.03.2025.
//

import SwiftUI

struct HomeNavigationBarView: View {
    let title: String
    let selectedSortType: Binding<String>
    
    var body: some View {
        HStack(spacing: 16) {
            // Title
            Text(title)
                .font(.title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .offset(x: 10)
            // Picker
            AppPickerTextField(
                data: SortType.allCases.map { $0.rawValue },
                doneButtonTitle: "Done",
                selection: selectedSortType
            )
            .cornerRadius(22)
            .frame(height: 44)
        }
    }
} 
