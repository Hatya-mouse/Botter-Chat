//
//  TableView.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 4/27/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit

class MyCustomData: NSObject {
    
    typealias Exponent = Int
    
    typealias Stride = TimeInterval
    
    typealias Magnitude = UInt
    
    typealias IntegerLiteralType = Int
    
    var name: String
    var image: UIImage?
    var messageText: String
    
    init(_ name: String, image: UIImage?, messageText: String) {
        self.name = name
        if let image = image {
            self.image = image
        }
        self.messageText = messageText
    }
    
    func contains(_ string: String) -> Bool {
        if name.contains(string) {
            return true
        } else {
            return false
        }
    }
    
    func dataToString(_ data: MyCustomData) -> String {
        return data.name
    }
    
    func MyCustomData(_ data: String) -> Self {
        self.name = data
        return self
    }
    
}

/*

 typealias Exponent = type
 
 typealias Stride = type
 
 typealias Magnitude = type
 
 static func + (lhs: MyCustomData, rhs: MyCustomData) -> Self {
     let myData: MyCustomData
     myData.name = lhs.name + rhs.name
     return myData as! Self
 }
 
 typealias IntegerLiteralType = type
 
*/

