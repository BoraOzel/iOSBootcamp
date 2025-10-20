//
//  ProductTableViewCell.swift
//  ProductsApp
//
//  Created by Bora Özel on 20/10/25.
//

import UIKit

protocol ProductCellProtocol {
    func addToCart(indexPath: IndexPath)
}

class ProductTableViewCell: UITableViewCell {
    
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var productView: UIView!
    
    var cellProtocol: ProductCellProtocol?
    var indexPath: IndexPath?
    
    override func awakeFromNib() {
        super.awakeFromNib()

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)


    }
    
    @IBAction func addToCartButtonClicked(_ sender: Any) {
        cellProtocol?.addToCart(indexPath: indexPath!)
    }
    
}
