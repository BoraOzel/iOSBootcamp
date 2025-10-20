//
//  Contacts.swift
//  ContactsApp
//
//  Created by Bora Özel on 17/10/25.
//

import Foundation

final class Contacts {
    
    var contactId: Int?
    var contactName: String?
    var contactNumber: String?
    
    init() {
        
    }
    
    init(contactId: Int, contactName: String, contactNumber: String) {
        self.contactId = contactId
        self.contactName = contactName
        self.contactNumber = contactNumber
    }
}
