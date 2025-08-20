//
//  PickerTextField.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 27.03.2025.
//

import SwiftUI

protocol PickerTextFieldDelegate {
    func didSelect(_ selectedItem: String)
}

protocol PickerActionDelegate {
    func doneButtonDidTapped()
}

struct AppPickerTextField: UIViewRepresentable, PickerTextFieldDelegate, PickerActionDelegate {
   
    typealias UIViewType = AppTextField
    
    private let textField: AppTextField = AppTextField()
    private let pickerView: UIPickerView = UIPickerView()
    private let action: Action
    private let doneButtonTitle: String
    var data: [String]
    var onSelection: ((String) -> Void)?
    
    @Binding private var selectedItem: String
    
    init(data: [String], 
         doneButtonTitle: String, 
         selection: Binding<String>,
         onSelection: ((String) -> Void)? = nil) {
        self.data = data
        self.doneButtonTitle = doneButtonTitle
        self.action = Action()
        self._selectedItem = selection
        self.onSelection = onSelection
    }
    
    func makeUIView(context: Context) -> AppTextField {
        pickerView.delegate = context.coordinator
        pickerView.dataSource = context.coordinator
        textField.inputView = pickerView
        textField.borderStyle = .roundedRect
        textField.textContentType = .none
        textField.textAlignment = .center
        textField.text = selectedItem
        action.setDelegate(self)
        
        let toolbar: UIToolbar = UIToolbar()
        toolbar.sizeToFit()
        let flexibleSpace: UIBarButtonItem = UIBarButtonItem(barButtonSystemItem: .flexibleSpace,
                                                             target: nil,
                                                             action: nil)
        let doneButton: UIBarButtonItem = UIBarButtonItem(title: doneButtonTitle,
                                                          style: .plain,
                                                          target: action,
                                                          action: #selector(Action.doneDidTapped))
        toolbar.setItems([flexibleSpace, doneButton], animated: false)
        textField.inputAccessoryView = toolbar
        
        let imageView = UIImageView(image: UIImage(systemName: "chevron.down"))
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .black
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 35, height: 30))
        imageView.frame = CGRect(x: 0, y: 3, width: 24, height: 24)
        paddingView.addSubview(imageView)
        textField.rightView = paddingView
        textField.rightViewMode = .always
        updatePickerSelection(pickerView)
        
        return textField
    }
    
    private func updatePickerSelection(_ pickerView: UIPickerView) {
        if let index = data.firstIndex(of: selectedItem) {
            pickerView.selectRow(index, inComponent: 0, animated: false)
        } else if !data.isEmpty {
            pickerView.selectRow(0, inComponent: 0, animated: false)
            selectedItem = data[0]
            onSelection?(data[0])
        }
    }
    
    func updateUIView(_ uiView: AppTextField, context: Context) {
        context.coordinator.updateData(data)
        pickerView.reloadAllComponents()
        updatePickerSelection(pickerView)
        uiView.text = selectedItem
    }
    
    func didSelect(_ selectedItem: String) {
        self.selectedItem = selectedItem
        onSelection?(selectedItem)
    }
    
    func doneButtonDidTapped() {
        textField.resignFirstResponder()
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(data: data, delegate: self)
    }
    
    final class Action {
        private var delegate: PickerActionDelegate?
        
        func setDelegate(_ delegate: PickerActionDelegate) {
            self.delegate = delegate
        }
        
        @objc func doneDidTapped() {
            delegate?.doneButtonDidTapped()
        }
    }
    
    final class Coordinator: NSObject, UIPickerViewDelegate, UIPickerViewDataSource {
        private var data: [String]
        private var delegate: PickerTextFieldDelegate
        
        init(data: [String],
             delegate: PickerTextFieldDelegate) {
            self.data = data
            self.delegate = delegate
            super.init()
        }
        
        func updateData(_ newData: [String]) {
            self.data = newData
        }
        
        func numberOfComponents(in pickerView: UIPickerView) -> Int {
            1
        }
        
        func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
            data.count
        }
        
        func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
            data[row]
        }
        
        func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
            DispatchQueue.main.async {
                self.delegate.didSelect(self.data[row])
            }
        }
    }
}

// Convenience extension for when you don't need to track the selection
extension AppPickerTextField {
    init(data: [String], doneButtonTitle: String, onSelection: ((String) -> Void)? = nil) {
        self.init(
            data: data,
            doneButtonTitle: doneButtonTitle,
            selection: .constant(data.first ?? ""),
            onSelection: onSelection
        )
    }
}
