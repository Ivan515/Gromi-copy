//
//  MotivationViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 26.02.21.
//

import UIKit

class MotivationViewController: UIViewController {

    @IBOutlet weak var titleLbl: UILabel!
    
    @IBOutlet var viewCollection: [UIView]!
    @IBOutlet var btnsCollection: [UIButton]!
    @IBOutlet var backgroundImageCollection: [UIImageView]!
    @IBOutlet var mainImagesCollection: [UIImageView]!
    @IBOutlet var titlesLbls: [UILabel]!
    @IBOutlet weak var botActionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    
    @IBOutlet weak var botActionViewConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    
    private var isFirst = true
    
    private var selectedId: Int?
    
    
    let data: [AffirmationModel] = [
        .init(title: .mFeelHappy, image: R.image.mHappy()!, fileName: .happiness, smallImg: UIImage(named: "HappiniesSm")!),
        .init(title: .mBoostMotivation, image: R.image.mMotivation()!, fileName: .success, smallImg: UIImage(named: "SuccessSm")!),
        .init(title: .mBuildSelf, image: R.image.mEsteem()!, fileName: .confidence, smallImg: UIImage(named: "ConfidenceSm")!),
        .init(title: .mRelationships, image: R.image.mRelationships()!, fileName: .relation, smallImg: UIImage(named: "RelationsSm")!),
        .init(title: .mAttractMoney, image: R.image.mMoney()!, fileName: .money, smallImg: UIImage(named: "MoneySm")!),
        .init(title: .mReduceAnexity, image: R.image.mAnexity()!, fileName: .relieve, smallImg: UIImage(named: "ReleiveSm")!),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        botActionView.configureShadow()
        isFirst = false
    }

    
    @IBAction func btnAction(_ sender: UIButton) {
        if selectedId == sender.tag {return}
        backgroundImageCollection.forEach({ $0.image = R.image.rectangleWithSahdow()})
        backgroundImageCollection[sender.tag].image = R.image.selectedRectangle()
        selectedId = sender.tag
        if botActionViewConstraint.constant == -100 {
            UIView.animate(withDuration: 0.3) {
                self.botActionViewConstraint.constant = 41
                self.view.layoutIfNeeded()
            }
        }
    }
    
    @IBAction func continueAction(_ sender: Any) {
        saveSelectedAffirmationName()
        openTaskDetails()
//        view.window!.rootViewController?.dismiss(animated: true, completion: nil)
//        dismiss(animated: true, completion: nil)
    }
    
    func openTaskDetails() {
        let vc = TaskDetailsViewController.loadFromNib()
        vc.set(model: AllTasksArray.first!)
        vc.isCompleted = false
        vc.isOnboard = true
        vc.modalPresentationStyle = .overCurrentContext
//        present(vc, animated: true, completion: nil)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func saveSelectedAffirmationName() {
        let fileName = data[selectedId!].fileName.rawValue
        UserDefaults.standard.save(value: fileName, key: .selectedAffirmationFileName)
//        NotificationCenter.default.post(name: .progressChanged, object: nil)
    }
}

extension MotivationViewController {
    func configure() {
        view.backgroundColor = .mainColor
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Morivation_title".localized
        viewCollection.forEach({ $0.baseConfig()})
        backgroundImageCollection.forEach({ $0.image = R.image.rectangleWithSahdow()})
        botActionView.baseConfig()
        
        for (index, obj) in data.enumerated() {
            btnsCollection[index].setImage(nil, for: .normal)
            titlesLbls[index].text = obj.title.name.localized
            mainImagesCollection[index].image = obj.image
        }
        
        botActionViewConstraint.constant = -100
        actionBtn.mainConfig(title: "Continue".localized)
        
        topConstraint.constant = SCREEN_SIZE.height > 700 ? 53 : 20
    }
}

