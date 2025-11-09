//
//  MySpeakFunctions.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 5/7/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit
import AVFoundation

class MySpeak: NSObject {
    
    var speakString = ""
    var audioPlayer: AVAudioPlayer!
    var count = 0
    
    var timer = Timer()
    
    init(_ speakString: String) {
        self.speakString = speakString
    }
    
    @objc func timerSelector() {
        if count < speakString.count {
            let partString = speakString[speakString.index(speakString.startIndex, offsetBy: count)..<speakString.index(speakString.startIndex, offsetBy: count + 1)]
            do {
                try self.playSound(String(partString))
            } catch {
                print("エラーが発生しました。")
            }
            print(partString)
            count += 1
        } else {
            count = 0
            audioPlayer.stop()
            audioPlayer.currentTime = 0
            timer.invalidate()
        }
    }
    
    func speak() {
        timer = Timer.scheduledTimer(timeInterval: 0.15, target: self, selector: #selector(timerSelector), userInfo: nil, repeats: true)
    }
}

extension MySpeak: AVAudioPlayerDelegate {
    func playSound(_ name: String) throws {
        let path = Bundle.main.path(forResource: name, ofType: "aiff")!
        
        // AVAudioPlayerのインスタンス化
        do {
            try audioPlayer = AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
        } catch let error {
            throw NSError(domain: "声が見つかりませんでした。エラー: \(error)", code: -1, userInfo: nil)
        }
        
        audioPlayer.volume = 0.7
        
        if audioPlayer.isPlaying {
            audioPlayer.stop()
            audioPlayer.currentTime = 0
        }
        
        //事前に一度再生をしておかないとず正しく再生されないことがあるのでこれを呼び出しておく
        audioPlayer.prepareToPlay()
        
        // 音声の再生
        audioPlayer.play()
    }
}
