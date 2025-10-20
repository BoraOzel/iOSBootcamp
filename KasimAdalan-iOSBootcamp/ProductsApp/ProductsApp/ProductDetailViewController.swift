//
//  ProductDetailViewController.swift
//  ProductsApp
//
//  Created by Bora Özel on 20/10/25.
//

import UIKit

class ProductDetailViewController: UIViewController {
    
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var priceLabel: UILabel!
    
    var product: Products?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setProductDetails()
    }
    
    private func setProductDetails() {
        if let pro = product {
            self.navigationItem.title = pro.name
            productImageView.image = UIImage(named: pro.image!)
            priceLabel.text = "\(pro.price!) ₺"
        }
    }
    
    @IBAction func addToCartButtonClicked(_ sender: Any) {
        if let pro = product {
            print("Detail Page: \(pro.name ?? "") added to cart.")
        }
    }
    
}
