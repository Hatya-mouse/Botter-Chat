//
//  DetailViewController.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 4/24/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit
import Foundation
import CoreML
import Vision
import AVFoundation
import Speech

// MARK: DetailViewController

class DetailViewController: UICollectionViewController {
    
    @IBOutlet weak var massegeField: UITextField!
    
    var device: UIDevice = UIDevice()
    
    var indexPaths: Int = 0
    
    var customDatas: [MyCustomData] = [MyCustomData]()
    
    var txtActiveField = UITextField()
    
    let libPath = NSHomeDirectory() + "/Library/Preferences"
    
    var selectItem = "massege"
    
    private var recognitionTask: SFSpeechRecognitionTask?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    
    private let audioEngine = AVAudioEngine()
    
    var textFieldText: String = ""
    
    // "ja-JP"を指定すると日本語になります。
    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "ja-JP"))!
    private var recodingRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recodingTask: SFSpeechRecognitionTask?
    private let recodingAudioEngine = AVAudioEngine()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        customDatas.removeAll()
        
        imagePicker.delegate = self
        imagePicker.sourceType = .camera
        imagePicker.allowsEditing = true
    }
    
    func createFile(atPath: String) -> Bool {
        let fileManager = FileManager.default
        let result = fileManager.createFile(atPath: atPath, contents: nil)
        return result
    }
    
    // MARK: 送信
    
    func send(massege: String) throws -> Bool {
        if !massege.contains("ボッター: ") {
            print("massege: \(massege)")
            
            customDatas.append(MyCustomData("わたし", image: nil, messageText: massege))
            
            var mySpeak: MySpeak
            
            if massege.contains("性") || massege.contains("男") || massege.contains("女") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "私には性別はありません。"))
                reloadData()
                mySpeak = MySpeak("わたしにせいべつわありません")
                mySpeak.speak()
                return true
            }
            if massege.contains("何歳") || massege.contains("何才") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "私には年齢はありません。"))
                reloadData()
                mySpeak = MySpeak("わたしにねんれいわありません")
                mySpeak.speak()
                return true
            }
            if massege.contains("誕生") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "私には誕生日はありません。でも、このアプリができたのは2020年4月24日です。"))
                reloadData()
                mySpeak = MySpeak("わたしにわたんじようびわありません")
                mySpeak.speak()
                mySpeak = MySpeak("でもこのあぷりができたのわにせんにじゆうねんしがつにじゆうよっかです")
                mySpeak.speak()
                return true
            }
            if massege.contains("名前") || massege.contains("なまえ") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "私の名前はボッターです。"))
                reloadData()
                mySpeak = MySpeak("わたしのなまえわぼったあです")
                mySpeak.speak()
                return true
            }
            if massege.contains("何をする") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "何をしますか?"))
                reloadData()
                mySpeak = MySpeak("なにをしますか")
                mySpeak.speak()
                return true
            }
            if massege.contains("何日") {
                let dt = Date()
                let dateFormatter = DateFormatter()
                
                dateFormatter.dateFormat = DateFormatter.dateFormat(fromTemplate: "yyyyMd", options: 0, locale: Locale(identifier: "ja_JP"))
                
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "今日は" + dateFormatter.string(from: dt) + "です。"))
                reloadData()
                return true
            }
            if massege.contains("何時") {
                let h = Date()
                let m = Date()
                let s = Date()
                let dateFormatterh = DateFormatter()
                let dateFormatterm = DateFormatter()
                let dateFormatters = DateFormatter()
                
                dateFormatterh.dateFormat = DateFormatter.dateFormat(fromTemplate: "H", options: 0, locale: Locale(identifier: "ja_JP"))
                dateFormatterm.dateFormat = DateFormatter.dateFormat(fromTemplate: "m", options: 0, locale: Locale(identifier: "ja_JP"))
                dateFormatters.dateFormat = DateFormatter.dateFormat(fromTemplate: "s", options: 0, locale: Locale(identifier: "ja_JP"))
                
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "今は" + dateFormatterh.string(from: h) + dateFormatterm.string(from: m) + "分" + dateFormatters.string(from: s) + "秒" + "です。"))
                reloadData()
                return true
            }
            if massege.contains("話") && massege.contains("して") || massege.contains("はなし") && massege.contains("して") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "それは私にはできません。"))
                reloadData()
                mySpeak = MySpeak("それはわたしにはできません")
                mySpeak.speak()
                return true
            }
            if massege.contains("死") || massege.contains("殺") || massege.contains("うんち") || massege.contains("うんこ") {
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "そんなこと言わないでください。"))
                reloadData()
                mySpeak = MySpeak("そんなこといわないでください")
                mySpeak.speak()
                return true
            }
                customDatas.append(MyCustomData("ボッター", image: nil, messageText: "なんとお答えすればいいのかわかりません。"))
            mySpeak = MySpeak("なんとおこたえすればいいのかわかりません")
            reloadData()
            mySpeak.speak()
            do {
                try mySpeak.playSound("pop")
            } catch {
                print("play sound error")
            }
            return true
        }
        throw NSError(domain: "エラーが発生しました。声が見つかりません。", code: -2, userInfo:nil)
    }
    
    func reloadData() {
        collectionView.reloadData()
    }
    
    func imageSend(image: UIImage) {
        detectImageObject(image: image)
    }
    
    // MARK: - Actions
    
    let imagePicker = UIImagePickerController()
    
    @IBAction func didSelectCamera(_ sender: Any) {
        present(imagePicker, animated: true, completion: nil)
    }
    
    @IBAction func send(_ sender: Any) {
        massegeField.resignFirstResponder()
        let fieldText = massegeField.text!
        massegeField.text = ""
        do {
            try self.send(massege: fieldText)
            print("_______________________")
            print("Field: \(fieldText)")
            print("Scceeded")
            print("massege: \(customDatas)")
        } catch let error {
            print("_______________________")
            print("send() Failed reason: \(error)")
        }
    }
    
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return customDatas.count
    }
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as? MessageCell {
            cell.data = customDatas[indexPath.row]
            return cell
        } else {
            return UICollectionViewCell()
        }
    }
    
    
}

// MARK: - Extextion DetailViewController

extension DetailViewController: UINavigationControllerDelegate, UIImagePickerControllerDelegate {

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        if let userSelectedImage = info[.originalImage] as? UIImage {
            print("\(UIDevice.current.name)が画像を選択しました")
            imagePicker.dismiss(animated: true, completion: nil)
            // 画像からオブジェクトを検出し、出力する
            detectImageObject(image: userSelectedImage)
            print("終了")
            reloadData()
        }
        
    }

    /// 画像からオブジェクトを検出・結果を出力
    func detectImageObject(image: UIImage) {
        print("画像認識プロセス開始")
        // VNCoreMLModel(for: xx.modle): xxは使用するCore MLモデルによって変わります
        guard let ciImage = CIImage(image: image), let model = try? VNCoreMLModel(for: Image_Classifier().model) else {
            return
        }
        // Core MLモデルを使用して画像を処理する画像解析リクエスト
        let request = VNCoreMLRequest(model: model) { (request, error) in
            // 解析結果を分類情報として保存
            guard let results = request.results as? [VNClassificationObservation] else {
                return
            }

            // 画像内の一番割合が大きいオブジェクトを出力する
            if let firstResult = results.first {
                let objectArray = firstResult.identifier.components(separatedBy: ",")
                if objectArray.count == 1 {
                    self.customDatas.append(MyCustomData("ボッター", image: image, messageText: "" + firstResult.identifier + "ですね。"))
                } else {
                    self.customDatas.append(MyCustomData("ボッター", image: image, messageText: "" + objectArray.first! + "ですね。"))
                }
                self.reloadData()
            }
        }

        // 画像解析をリクエスト
        let handler = VNImageRequestHandler(ciImage: ciImage)

        // リクエストを実行
        do {
            try handler.perform([request])
        }
        catch {
            print(error)
        }
        print("画像認識プロセス終了")
    }
}

extension UITextView {
    func reloadData(_ character: String) {
        self.text = character
    }
}
