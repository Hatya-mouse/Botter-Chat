//
//  ShowViewController.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 4/25/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit

class ShowViewController: UIViewController {
    
    @IBOutlet weak var messege: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var scView: UIScrollView!
    @IBOutlet weak var constant: NSLayoutConstraint!
    
    var messegeText: String?
    var image: UIImage = UIImage(named: "超NO_IMAGE.png")!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        scView.contentSize = CGSize(width: constant.constant * 3, height: scView.frame.height + 50)
        imageView.frame = CGRect(x: 0, y: 92, width: scView.contentSize.width, height: scView.contentSize.height - 50)
    }
    
    @IBAction func back(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        messege.text = self.messegeText!
        messege.lineBreakMode = .byWordWrapping
        imageView.image = self.image
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
