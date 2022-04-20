//
//  PlayerManager.swift
//  Gromi
//
//  Created by Ivan Apet on 10.03.21.
//

import Foundation
import AVFoundation

protocol PlayerDelegate: AnyObject {
    func finishPlay(fileName: String)
    func progressChanged(value: Float, currentTime: Double)
    func pause()
    func play()
}

class PlayerManager: NSObject {
    
    enum Mode {
        case affirmation
        case breath
    }

    init(mode: Mode) {
        self.mode = mode
        super.init()
    }
    
    private var player: AVAudioPlayer?
    private var currentFileName: String?
    
    private var mode: Mode!
    
    var timer: Timer?
    
    var totalLength: Double = 0
    var currentLenth: Double = 0
    
    var totalTime = TimeInterval()
    var currentTime = TimeInterval()
    
    weak var delegate: PlayerDelegate?
    
    deinit {
        stopAction()
    }
    
    func playSound(fileName: String, ext: String = "mp3", breathSetsCount: Int = 0) {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: ext) else { return }
        currentFileName = fileName
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector:
                                    #selector(timerAction), userInfo: nil, repeats: true)
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
            
            player = try AVAudioPlayer(contentsOf: url, fileTypeHint: AVFileType.mp3.rawValue)

            guard let player = player else { return }
            player.delegate = self

            player.play()
            player.numberOfLoops = breathSetsCount > 0 ? breathSetsCount - 1 : breathSetsCount
        } catch let error {
            print(error.localizedDescription)
        }
    }
    
    func setVolume(value: Float) {
        player?.setVolume(value, fadeDuration: 0)
    }
    
    func getCurrentVolLvl() -> Float {
        return player?.volume ?? 0
    }
    
    @objc func timerAction() {
        if player == nil || player?.isPlaying == false {return}
//        currentLenth = currentLenth + (player?.currentTime as! Double)
        let bb = currentTime + (player?.currentTime ?? 0)
        let normalizedTime = Float(bb as! Double / (totalTime as! Double))
        delegate?.progressChanged(value: normalizedTime, currentTime: bb)
    }
    
    func makeTotalDuration(for resources: [String]) {
        for el in resources {
            totalTime += getTimeDuration(fileName: el)
        }
    }
    
    func stopAction() {
        player?.stop()
        player = nil
        timer?.invalidate()
        timer = nil
    }
    
    func isPause() -> Bool {
        return !(player?.isPlaying ?? true)
    }
    
    func getTimeDuration(fileName: String) -> TimeInterval {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "mp3") else { return 0 }
        let audioPlayer = try? AVAudioPlayer(contentsOf: url, fileTypeHint: AVFileType.mp3.rawValue)
        totalTime = audioPlayer?.duration ?? 0
        return audioPlayer?.duration ?? 0
    }
    
    func pause() {
        delegate?.pause()
        player?.pause()
    }
    
    func play() {
        delegate?.play()
        player?.play()
    }
    
}

extension PlayerManager: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        currentTime += getTimeDuration(fileName: currentFileName ?? "")
        currentTime = .zero
        delegate?.finishPlay(fileName: currentFileName ?? "")
        
        if mode == .affirmation {
            timer?.invalidate()
            timer = nil
        }
    }
}

extension AVPlayer {
    var isPlaying: Bool {
        return rate != 0 && error == nil
    }
}
