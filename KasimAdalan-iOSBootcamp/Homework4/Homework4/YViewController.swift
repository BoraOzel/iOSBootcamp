//
//  YViewController.swift
//  Homework4
//
//  Created by Bora Özel on 12/10/25.
//

import UIKit

class YViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func homeButtonClicked(_ sender: Any) {
        navigationController?.popToRootViewController(animated: true)
    }
    
}
