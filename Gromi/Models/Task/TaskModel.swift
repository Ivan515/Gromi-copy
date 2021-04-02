//
//  TaskModel.swift
//  Gromi
//
//  Created by Ivan Apet on 29.03.21.
//

import Foundation

struct TaskModel {
    var affiramtionsRepeatCount: Int
    var breathRepeatCount: Int
    var seedsRewardCount: Int
    var minimalDaysCount: Int
    var treeModel: TreeModel
}

extension TaskModel {
    func getDaysString() -> String {
        let d = "Days".localized.lowercased()
        return "\(minimalDaysCount) \(d)"
    }
}

extension TaskModel: Hashable, Equatable {
    static func == (lhs: TaskModel, rhs: TaskModel) -> Bool {
        return lhs.treeModel.name == rhs.treeModel.name
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(treeModel.name)
    }
}

// MARK: -
// MARK: - gifs

extension TaskModel {
    func getGrowGifFor(stage: Int) -> URL? {
        return treeModel.arrOfFiles.first(where: {$0.absoluteString.contains("0\(stage)")})
    }
    
    func getIdleGifFor(stage: Int) -> URL? {
        return treeModel.arrOfFiles.first(where: {$0.absoluteString.contains("idle_0\(stage)")})
    }
    
    func getLastGrowGif() -> URL? {
        return treeModel.arrOfFiles.first(where: {$0.absoluteString.hasSuffix("0\(treeModel.stageCount).gif")})
    }
    
    func getLastIdleGif() -> URL? {
        return treeModel.arrOfFiles.first(where: {$0.absoluteString.hasSuffix("idle_0\(treeModel.stageCount).gif")})
    }
    
    func getFinGif() -> URL? {
        return treeModel.arrOfFiles.first(where: {$0.absoluteString.hasSuffix("fin.gif")})
    }
}

