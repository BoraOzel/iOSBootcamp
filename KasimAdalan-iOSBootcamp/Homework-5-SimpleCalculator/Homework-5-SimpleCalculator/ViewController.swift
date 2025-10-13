//
//  ViewController.swift
//  Homework-5-SimpleCalculator
//
//  Created by Bora Özel on 13/10/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func clearButtonClicked(_ sender: Any) {
        resultLabel.text?.removeAll()
    }
    
    @IBAction func plusButtonClicked(_ sender: Any) {
        resultLabel.text?.append("+")
    }
    
    @IBAction func equalButtonClicked(_ sender: Any) {
        if let text = resultLabel.text {
            let result = text
                .components(separatedBy: "+")
                .compactMap { Int($0) }
                .reduce(0, +)
            resultLabel.text = "\(result)"
        }
    }
    
    @IBAction func zeroButtonClicked(_ sender: Any) {
        resultLabel.text?.append("0")
    }
    
    @IBAction func oneButtonClicked(_ sender: Any) {
        resultLabel.text?.append("1")
    }
    
    @IBAction func twoButtonClicked(_ sender: Any) {
        resultLabel.text?.append("2")
    }
    
    @IBAction func threeButtonClicked(_ sender: Any) {
        resultLabel.text?.append("3")
    }
    
    @IBAction func fourButtonClicked(_ sender: Any) {
        resultLabel.text?.append("4")
    }
    
    @IBAction func fiveButtonClicked(_ sender: Any) {
        resultLabel.text?.append("5")
    }
    
    @IBAction func sixButtonClicked(_ sender: Any) {
        resultLabel.text?.append("6")
    }

    @IBAction func sevenButtonClicked(_ sender: Any) {
        resultLabel.text?.append("7")
    }
    
    @IBAction func eightButtonClicked(_ sender: Any) {
        resultLabel.text?.append("8")
    }
    
    @IBAction func nineButtonClicked(_ sender: Any) {
        resultLabel.text?.append("9")
    }
    
}
