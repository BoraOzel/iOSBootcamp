//
//  ViewController.swift
//  ContactsApp
//
//  Created by Bora Özel on 17/10/25.
//

import UIKit

class HomeViewController: UIViewController {

    @IBOutlet weak var contactTableView: UITableView!
    @IBOutlet weak var searchBar: UISearchBar!
    
    var contactList = [Contacts]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        searchBar.delegate = self
        contactTableView.delegate = self
        contactTableView.dataSource = self
        
        let c1 = Contacts(contactId: 1, contactName: "Bora", contactNumber: "1111")
        let c2 = Contacts(contactId: 2, contactName: "Gizem", contactNumber: "2222")
        let c3 = Contacts(contactId: 3, contactName: "Kartal", contactNumber: "3333")
        contactList.append(c1)
        contactList.append(c2)
        contactList.append(c3)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailVC" {
            if let contact = sender as? Contacts {
                let destinationVC = segue.destination as! ContactDetailViewController
                destinationVC.contact = contact
            }
        }
    }
}

extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return contactList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let contact = contactList[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "ContactTableViewCell") as! ContactTableViewCell
        
        cell.nameLabel.text = contact.contactName
        cell.numberLabel.text = contact.contactNumber
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let contact = contactList[indexPath.row]
        performSegue(withIdentifier: "toDetailVC", sender: contact)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let removeAction = UIContextualAction(style: .destructive, title: "Delete") { _, _, _ in
            let contact = self.contactList[indexPath.row]
            let alert = UIAlertController(title: "Delete?", message: "Do you want do delete \(contact.contactName ?? "")?", preferredStyle: .alert)
            let cancelButton = UIAlertAction(title: "Cancel", style: .cancel)
            alert.addAction(cancelButton)
            let okButton = UIAlertAction(title: "OK", style: .destructive)
            alert.addAction(okButton)
            
            self.present(alert, animated: true)
        }
        return UISwipeActionsConfiguration(actions: [removeAction])
    }
}

extension HomeViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        print("Searching contact: \(searchText)")
    }
}

