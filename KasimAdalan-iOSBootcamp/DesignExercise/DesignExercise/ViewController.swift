//
//  ViewController.swift
//  DesignExercise
//
//  Created by Bora Özel on 29/9/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationController()
    }

    func setupNavigationController() {
        self.navigationItem.title = "Pizza"
        let apperance = UINavigationBarAppearance()
        apperance.backgroundColor = UIColor(named: "mainColor")
        apperance.titleTextAttributes = [.foregroundColor: UIColor(named: "textColorWhite")!,
                                         .font: UIFont(name: "Pacifico-Regular", size: 22)!]
        navigationController?.navigationBar.barStyle = .black
        
        navigationController?.navigationBar.standardAppearance = apperance
        navigationController?.navigationBar.scrollEdgeAppearance = apperance
        navigationController?.navigationBar.compactAppearance = apperance
    }

}

