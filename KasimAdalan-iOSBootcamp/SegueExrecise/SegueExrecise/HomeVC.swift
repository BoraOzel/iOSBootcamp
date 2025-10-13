//
//  ViewController.swift
//  SegueExrecise
//
//  Created by Bora Özel on 9/10/25.
//

import UIKit

class HomeVC: UIViewController {
    
    @IBOutlet weak var homeLabel: UILabel!
    
    override func viewDidLoad() { //Uygulama ilk açıldığında çalışır
        super.viewDidLoad()
        print("viewDidLoad")
        homeLabel.text = "Welcome!"
    }
    
    override func viewWillAppear(_ animated: Bool) { //Sayfa her göründüğünde çalışır
        print("viewWillAppear")
    }
    
    override func viewWillDisappear(_ animated: Bool) { //Sayfa her görünmez olduğunda çalışır (geri dönüldüğünde de çalışır)
        print("wiewWillDisappear")
    }
    
    override func viewDidAppear(_ animated: Bool) { //Sayfa her görünmez olduğunda çalışır
        print("viewDidAppear")
    }
    
    @IBAction func doSomethingButtonTapped(_ sender: Any) {
        homeLabel.text = "Hello!"
    }
    
    @IBAction func startButtonTapped(_ sender: Any) {
        let student = Students(name: "Bora", age: 23, gpa: 2.9)
        performSegue(withIdentifier: "toGameVC", sender: student)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        print("Prepare function started.")
        
        if segue.identifier == "toGameVC" {
            print("toGameVC started.")
            
            if let data = sender as? Students {
                let vc = segue.destination as! GameVC
                vc.student = data
            }
        }
    }
    
}
