//
//  messegeCell.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 4/27/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit

@IBDesignable class MessageCell: UICollectionViewCell {

    @IBOutlet weak var massege: UILabel!
    @IBOutlet weak var myImageView: UIImageView!
    
    var data: MyCustomData?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.cornerRadius = 12.5
        if let data = data {
            massege.text = data.messageText
            if let image = data.image {
                myImageView.image = image
            } else {
                if data.name == "ボッター" {
                    myImageView.image = UIImage(named: "ボッター")
                } else {
                    myImageView.image = UIImage(named: "わたし")
                }
            }
        }
    }

}
