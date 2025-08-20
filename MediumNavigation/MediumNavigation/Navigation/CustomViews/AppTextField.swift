//
//  AppTextField.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 27.03.2025.
//

import UIKit

 enum ResponderStandardEditActions {
     case cut, copy, paste, select, selectAll, delete
     case makeTextWritingDirectionLeftToRight, makeTextWritingDirectionRightToLeft
     case toggleBoldface, toggleItalics, toggleUnderline
     case increaseSize, decreaseSize

     var selector: Selector {
         switch self {
             case .cut:
                 return #selector(UIResponderStandardEditActions.cut)
             case .copy:
                 return #selector(UIResponderStandardEditActions.copy)
             case .paste:
                 return #selector(UIResponderStandardEditActions.paste)
             case .select:
                 return #selector(UIResponderStandardEditActions.select)
             case .selectAll:
                 return #selector(UIResponderStandardEditActions.selectAll)
             case .delete:
                 return #selector(UIResponderStandardEditActions.delete)
             case .makeTextWritingDirectionLeftToRight:
                 return #selector(UIResponderStandardEditActions.makeTextWritingDirectionLeftToRight)
             case .makeTextWritingDirectionRightToLeft:
                 return #selector(UIResponderStandardEditActions.makeTextWritingDirectionRightToLeft)
             case .toggleBoldface:
                 return #selector(UIResponderStandardEditActions.toggleBoldface)
             case .toggleItalics:
                 return #selector(UIResponderStandardEditActions.toggleItalics)
             case .toggleUnderline:
                 return #selector(UIResponderStandardEditActions.toggleUnderline)
             case .increaseSize:
                 return #selector(UIResponderStandardEditActions.increaseSize)
             case .decreaseSize:
                 return #selector(UIResponderStandardEditActions.decreaseSize)
         }
     }
 }

class AppTextField: UITextField {
    
    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        false
    }
    
    override func buildMenu(with builder: any UIMenuBuilder) {
        if #available(iOS 17.0, *) {
            builder.remove(menu: .autoFill)
        }
    }
    
    // Override to prevent direct text editing but allow picker to show
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 40))
    }
    
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 40))
    }
    
    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 40))
    }
    
    // Allow the text field to become first responder when tapped
    
    // Prevent direct text editing by overriding the text input methods
    override func shouldChangeText(in range: UITextRange, replacementText text: String) -> Bool {
        return false
    }
}
