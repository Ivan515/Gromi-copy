//
//  TreeAliveViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 25.03.22.
//

import UIKit

class TreeAliveViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var mainImg: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var btnBackView: UIView!
    @IBOutlet weak var btn: UIButton!
    
    private var isFirst = true
    private var currentImgURL: URL?
    
    var model: TaskModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        topView.makeGradient(colors: [UIColor("00C6FB").cgColor, UIColor("005BEA").cgColor], isHorizontal: true)
        DispatchQueue.main.async {
            self.btnBackView.configureSmallShadow()
        }
        
        isFirst = false
    }
    
    @IBAction func continueAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    

}

extension TreeAliveViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        mainView.baseConfig()
        mainView.layer.cornerRadius = 18
        mainView.clipsToBounds = true
        
        btnBackView.baseConfig()
        btn.baseConfig()
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        btn.setTitleColor(.mainBlue, for: .normal)
        btn.setTitle("Continue".localized, for: .normal)
        
        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .semibold)
        titleLbl.textColor = .white
        titleLbl.text = "Congratulations".localized
        
        descrLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        descrLbl.textColor = .white
        descrLbl.text = "YouMakeAlive".localized(arguments: ["\(model.treeModel?.name.localized ?? "")"])
        
        mainImg.makeRound()
        
        checkTaskStatus()
    }
    
    func checkTaskStatus() {
        guard let localTaskObj = model, // здесь гифки почему то не работают
        let taskForGifs = AllTasksArray.first(where: {$0.id == model.id}) else {return}
        
        let gifsArr = TaskManager.shared.getGifs(model: taskForGifs, allTasksCount: localTaskObj.getAllTaskCount())
        let currentStage = TaskManager.shared.getCurrentStage(model: localTaskObj)
        
        if gifsArr.last == currentImgURL {
            mainImg.image = UIImage.gif(url: gifsArr.last!!.absoluteString)
            return
        }
        
        if gifsArr.count == 3 { // 3 гифки только у выращенного
//            UIApplication.topViewController()?.disableAllTabbarItems()
            let vc = (UIApplication.shared.delegate as! AppDelegate).window?.rootViewController?.children[0].children.first
            vc?.disableAllTabbarItems()
        }

        for (index, m) in gifsArr.enumerated() {
            currentImgURL = m
            // это растущая гифка
            if index == 0 {
                self.mainImg.image = UIImage.gif(url: m!.absoluteString)
            }
            
            // это растущая гифка или если их 3 в массиве - fin гифка
            if index == 1 {
                let i = currentStage == 0 ? 0 : currentStage - 1
                let ping = localTaskObj.treeModel?.growDurations[i] ?? 1
                DispatchQueue.main.asyncAfter(deadline: .now() + ping) {
                    self.mainImg.image = UIImage.gif(url: m!.absoluteString)
                    if gifsArr.count != 3 {return}
                    
                    //Последняя idle гифка
                    let lastPing = localTaskObj.treeModel?.growDurations.last ?? 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + lastPing) {
                        self.mainImg.image = UIImage.gif(url: gifsArr.last!!.absoluteString)
                    }
                }
            }
        }
    }
    
}
