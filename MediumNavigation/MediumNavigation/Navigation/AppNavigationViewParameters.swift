//
//  AppNavigationViewAndTitle.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 24.06.2025.
//

import Foundation
import SwiftUI

enum AppNavigationViewParameters: Equatable {
    case home(title: String, selectedSortType: Binding<String>)
    case detail(title: String)
    
    static func ==(lhs: AppNavigationViewParameters, rhs: AppNavigationViewParameters) -> Bool {
        switch (lhs, rhs) {
        case (.home(let lhsTitle, _), .home(let rhsTitle, _)):
            return lhsTitle == rhsTitle
        case (.detail(let lhsTitle), .detail(let rhsTitle)):
            return lhsTitle == rhsTitle
        default:
            return false
        }
    }
    
    var isPresenting: Bool {
        switch self {
        case .home: return false
        case .detail: return false
        }
    }
}
