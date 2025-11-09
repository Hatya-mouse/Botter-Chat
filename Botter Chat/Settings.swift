//
//  Settings.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 5/8/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit

class Settings: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var imageView: UIButton!
    @IBOutlet weak var TextField: UITextField!
    
    var imagePicker: UIImagePickerController!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "アイコンを選択"
        
        // インスタンス生成
        imagePicker = UIImagePickerController()
        
        TextField.text = UserDefaults.standard.string(forKey: "MyName")!
        //Documentsディレクトリのpathを得る
        let documentsDirectoryPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0]
        //その後にファイル名を追加
        //（String型のfileWithPathのメソッドがSwiftにないので、一度URL型に変更）
        let fileURL = URL(fileURLWithPath: documentsDirectoryPath).appendingPathComponent("UserIcon")
        //.pathプロパティを引数に画像読み込み
        let userImage = UIImage(contentsOfFile: fileURL.path)
        imageView.imageView!.image = userImage
        
        imageView.layer.cornerRadius = imageView.frame.size.width * 0.5

        // デリゲート設定
        imagePicker.delegate = self

        // 画像の取得先はフォトライブラリ
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary

        // 画像取得後の編集を不可に
        imagePicker.allowsEditing = false
    }
    
    @IBAction func cancel(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func OK(_ sender: Any) {
        // UserDefaults のインスタンス
        let userDefaults = UserDefaults.standard
         
        // Keyを指定して保存
        userDefaults.set("as", forKey: "MyName")
        let backVC = self.presentingViewController as! DetailViewController
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func selectImage(_ sender: Any) {
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // キーボードを閉じる
        textField.resignFirstResponder()
        return true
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

extension Settings {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        if let userSelectedImage = info[.originalImage] as? UIImage {
            print("ユーザが画像を選択しました")
            self.imageView.setImage(userSelectedImage, for: .normal)
            imagePicker.dismiss(animated: true, completion: nil)
        }
        
    }
    
}
