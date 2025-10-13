//
//  ViewController.swift
//  WidgetsExercise
//
//  Created by Bora Özel on 12/10/25.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var resultTextField: UITextField!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var switchButton: UISwitch!
    @IBOutlet weak var segmentedControlButton: UISegmentedControl!
    @IBOutlet weak var sliderLabel: UILabel!
    @IBOutlet weak var slider: UISlider!
    @IBOutlet weak var stepperLabel: UILabel!
    @IBOutlet weak var stepper: UIStepper!
    @IBOutlet weak var indicator: UIActivityIndicatorView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        sliderLabel.text = String(Int(slider.value))
        stepperLabel.text = String(Int(stepper.value))
        indicator.isHidden = true
    }
    
    @IBAction func basketballButtonClicked(_ sender: Any) {
        imageView.image = UIImage(named: "basketball")
    }
    
    @IBAction func footballButtonClicked(_ sender: Any) {
        imageView.image = UIImage(named: "football")
    }
    
    @IBAction func changeButtonClicked(_ sender: Any) {
        
        if let result = resultTextField.text {
            resultLabel.text = result
        }
    }
    
    @IBAction func showButtonClicked(_ sender: Any) {
        print("Switch status: \(switchButton.isOn)")
        let selectedIndex = segmentedControlButton.selectedSegmentIndex
        let selectedCategory = segmentedControlButton.titleForSegment(at: selectedIndex)
        print("Selected Category: \(selectedCategory!)")
        print("Slider Value: \(Int(slider.value))")
        print("Stepper Value: \(Int(stepper.value))")
    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
        if sender.isOn {
            print("Switch: ON")
        }
        else {
            print("Switch: OFF")
        }
    }
    
    @IBAction func segmentedControlClicked(_ sender: UISegmentedControl) {
        let selectedIndex = sender.selectedSegmentIndex
        let selectedCategory = sender.titleForSegment(at: selectedIndex)
        print("Selected Category: \(selectedCategory!)")
    }
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        sliderLabel.text = String(Int(sender.value))
    }
    
    @IBAction func stepperChanged(_ sender: UIStepper) {
        stepperLabel.text = String(Int(sender.value))
    }
    
    @IBAction func startButtonClicked(_ sender: Any) {
        indicator.isHidden = false
        indicator.startAnimating()
    }
    
    @IBAction func stopButtonClicked(_ sender: Any) {
        indicator.isHidden = true
        indicator.stopAnimating()
    }
    
    
}

