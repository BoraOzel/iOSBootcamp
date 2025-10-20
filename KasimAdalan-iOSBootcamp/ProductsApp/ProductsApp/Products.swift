//
//  Products.swift
//  ProductsApp
//
//  Created by Bora Özel on 20/10/25.
//

import Foundation


class Products {
    
    var id: Int?
    var name: String?
    var price: Int?
    var image: String?
    
    init() {
        
    }
    
    init(id: Int, name: String?, price: Int, image: String) {
        self.id = id
        self.name = name
        self.price = price
        self.image = image
    }
    
    
}
