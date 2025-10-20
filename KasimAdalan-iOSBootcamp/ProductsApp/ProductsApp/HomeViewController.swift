//
//  ViewController.swift
//  ProductsApp
//
//  Created by Bora Özel on 20/10/25.
//

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var productsTableView: UITableView!
    
    var productList = [Products]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        productsTableView.delegate = self
        productsTableView.dataSource = self
        
        productsTableView.separatorColor = UIColor(white: 0.95, alpha: 1)
        
        let p1 = Products(id: 1, name: "Macbook Pro", price: 100000, image: "bilgisayar")
        let p2 = Products(id: 2, name: "Rayban", price: 6000, image: "gozluk")
        let p3 = Products(id: 3, name: "Gio Armani", price: 5000, image: "parfum")
        let p4 = Products(id: 4, name: "iPhone 13", price: 40000, image: "telefon")
        let p5 = Products(id: 5, name: "Dyson v6", price: 10000, image: "supurge")
        let p6 = Products(id: 6, name: "Casio", price: 3000, image: "saat")
        
        productList.append(p1)
        productList.append(p2)
        productList.append(p3)
        productList.append(p4)
        productList.append(p5)
        productList.append(p6)
        
    }
    
}

extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let product = productList[indexPath.row]
        
        let cell = productsTableView.dequeueReusableCell(withIdentifier: "productCell") as! ProductTableViewCell
        
        cell.nameLabel.text = product.name
        cell.priceLabel.text = "\(product.price ?? 0)₺"
        cell.productImageView.image = UIImage(named: product.image!)
        
        cell.backgroundColor = UIColor(white: 0.95, alpha: 1)
        cell.productView.layer.cornerRadius = 10
        
        cell.selectionStyle = .none
        
        cell.cellProtocol = self
        cell.indexPath = indexPath
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let product = productList[indexPath.row]
        performSegue(withIdentifier: "toDetailVC", sender: product)
        
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let product = productList[indexPath.row]
        let removeAction = UIContextualAction(style: .destructive, title: "Remove") { contextualAction, view, bool in
            print("\(product.name ?? "") removed.")
        }
        
        let editAction = UIContextualAction(style: .normal, title: "Edit") { contextualAction, view, bool in
            print("\(product.name ?? "") edited.")
        }
        return UISwipeActionsConfiguration(actions: [removeAction, editAction])
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailVC" {
            if let product = sender as? Products {
                let destinationVC = segue.destination as! ProductDetailViewController
                destinationVC.product = product
            }
        }
    }
}

extension HomeViewController: ProductCellProtocol {
    func addToCart(indexPath: IndexPath) {
        let product = productList[indexPath.row]
        print("\(product.name ?? "") added to cart.")
    }
}
