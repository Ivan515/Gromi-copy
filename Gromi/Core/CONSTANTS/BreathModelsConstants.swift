//
//  BreathModelsConstants.swift
//  Gromi
//
//  Created by Ivan Apet on 9.08.21.
//

import Foundation

// Breath

let BreathBalanceModel = BreathBaseModel(name: "Balance", oneSetRepeats: 4, oneSetDuration: 64, image: R.image.breathBalance()!,
                                         soundFileName: "Balance",
                                         actionsArr: [
                                            .init(duration: 4, name: "Inhale", state: .inhale, xPositionOnDescription: -0.05),
                                            .init(duration: 4, name: "Hold", state: .hold, xPositionOnDescription: 0.2),
                                            .init(duration: 4, name: "Exhale", state: .exhale, xPositionOnDescription: 0.47),
                                            .init(duration: 4, name: "Hold", state: .hold, xPositionOnDescription: 0.75) ])

let BreathConcentrationModel = BreathBaseModel(name: "Concentration", oneSetRepeats: 6, oneSetDuration: 114, image: R.image.breathConcentration()!,
                                               soundFileName: "Concentration",
                                               actionsArr: [
                                                  .init(duration: 4, name: "Inhale", state: .inhale, xPositionOnDescription: -0.05),
                                                  .init(duration: 7, name: "Hold", state: .hold, xPositionOnDescription: 0.38),
                                                  .init(duration: 8, name: "Exhale", state: .exhale, xPositionOnDescription: 0.75)])

let BreathAwakingModel = BreathBaseModel(name: "Awaking", oneSetRepeats: 5, oneSetDuration: 40, image: R.image.breathAwakening()!,
                                         soundFileName: "Awaking",
                                               actionsArr: [
                                                .init(duration: 6, name: "Inhale", state: .inhale, xPositionOnDescription: -0.05),
                                                .init(duration: 2, name: "Exhale", state: .exhale, xPositionOnDescription: 0.49)])

let BreathRelaxModel = BreathBaseModel(name: "Relax", oneSetRepeats: 6, oneSetDuration: 84, image: R.image.breathRelax()!,
                                       soundFileName: "Relax",
                                               actionsArr: [
                                                .init(duration: 6, name: "Inhale", state: .inhale, xPositionOnDescription: -0.05),
                                                  .init(duration: 8, name: "Exhale", state: .exhale, xPositionOnDescription: 0.49)])

let BreathActivationModel = BreathBaseModel(name: "Activation", oneSetRepeats: 6, oneSetDuration: 72, image: R.image.breathActivation()!,
                                            soundFileName: "Activation",
                                               actionsArr: [
                                                .init(duration: 8, name: "Inhale", state: .inhale, xPositionOnDescription: -0.05),
                                                  .init(duration: 4, name: "Exhale", state: .exhale, xPositionOnDescription: 0.49)])

let BreathCreationModel = BreathBaseModel(name: "Creation", oneSetRepeats: 4, oneSetDuration: 64, image: R.image.breathCreation()!,
                                          soundFileName: "Creation",
                                           actionsArr: [
                                              .init(duration: 5, name: "Inhale", state: .inhale, xPositionOnDescription: -0.05),
                                              .init(duration: 3, name: "Hold", state: .hold, xPositionOnDescription: 0.2),
                                              .init(duration: 5, name: "Exhale", state: .exhale, xPositionOnDescription: 0.47),
                                              .init(duration: 3, name: "Hold", state: .hold, xPositionOnDescription: 0.75) ])

func GetBreathModels() -> [BreathBaseModel] {
    return [BreathBalanceModel, BreathConcentrationModel, BreathAwakingModel, BreathRelaxModel, BreathActivationModel, BreathCreationModel]
}
