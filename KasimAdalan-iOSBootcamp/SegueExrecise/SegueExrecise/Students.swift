//
//  Students.swift
//  SegueExrecise
//
//  Created by Bora Özel on 9/10/25.
//

import Foundation

class Students {
    var name: String?
    var age: Int?
    var gpa: Double?
    
    init(name: String? = nil, age: Int? = nil, gpa: Double? = nil) {
        self.name = name
        self.age = age
        self.gpa = gpa
    }
}
