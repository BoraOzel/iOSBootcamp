//
//  SaveContactViewController.swift
//  ContactsApp
//
//  Created by Bora Özel on 17/10/25.
//

import UIKit

class SaveContactViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var numberTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func saveButtonClicked(_ sender: Any) {
        if let name = nameTextField.text, let number = numberTextField.text {
            save(contactName: name, contactNo: number)
        }
    }
    
    private func save(contactName: String, contactNo: String) {
        print("Contact saved: \(contactName) - \(contactNo)")
    }
    
}
