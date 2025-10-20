//
//  ContactDetailViewController.swift
//  ContactsApp
//
//  Created by Bora Özel on 17/10/25.
//

import UIKit

class ContactDetailViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var numberTextField: UITextField!
    
    var contact: Contacts?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        showContactDetails()
    }
    
    @IBAction func updateButtonClicked(_ sender: Any) {
        if let name = nameTextField.text, let number = numberTextField.text, let c = contact {
            updateContact(contactId: c.contactId!,
                          contactName: name,
                          contactNumber: number)
        }
    }
    
    private func updateContact(contactId: Int, contactName: String, contactNumber: String) {
        print("Update contact: \(contactId) - \(contactName) - \(contactNumber)")
    }
    
    private func showContactDetails() {
        if let contactDetails = contact {
            nameTextField.text = contactDetails.contactName
            numberTextField.text = contactDetails.contactNumber
        }
    }
}
