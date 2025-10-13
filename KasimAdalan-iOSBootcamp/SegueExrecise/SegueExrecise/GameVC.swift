//
//  GameVC.swift
//  SegueExrecise
//
//  Created by Bora Özel on 9/10/25.
//

import UIKit

class GameVC: UIViewController {

    var student : Students?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let std = student {
            print("--- Game VC ---")
            print("Name : \(std.name!)")
            print("Age  : \(std.age!)")
            print("GPA  : \(std.gpa!)")
        }

    }
    
    @IBAction func backButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true) // Önceki ekrana dönüş
        //navigationController?.popToRootViewController(animated: true) Ana sayfaya dönüş
    }
    
    
    @IBAction func finishButtonTapped(_ sender: Any) {
        performSegue(withIdentifier: "toResultVC", sender: nil)
    }
}
