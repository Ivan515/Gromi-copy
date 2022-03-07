//
//  ChangeAffirmationViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 19.02.21.
//

import UIKit

class ChangeAffirmationViewController: UIViewController {
    
    @IBOutlet weak var closeBtn: UIButton!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descriptionLbl: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableBackView: UIView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var saveBackView: UIView!
    
    let data = Affirmations_Array
    var selectedAffirmation: AffirmationModel?
    
    private var isFirst = true

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        if isFirst == false {return}
        tableBackView.configureShadow()
        bottomView.configureShadow()
//        saveBackView.configureShadow()
        isFirst = false
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func saveAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }

}

extension ChangeAffirmationViewController {
    func configure() {
        configureUI()
        titleLbl.text = "Change_affirmation".localized
        descriptionLbl.text = "Change_affirmation_descr".localized
        saveBtn.setTitle("Save".localized, for: .normal)
        
        
        configureAffirmation()
        
        tableView.register(cellClass: AffirmationTableCell.self)
        
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.tableFooterView = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.width, height: 10))
    }
    
    func configureUI() {
        view.backgroundColor = .mainColor
        tableView.baseConfig()
        tableBackView.baseConfig()
        bottomView.baseConfig()
        bottomView.makeSmallShadowOnTop(shadowColor: UIColor.white.withAlphaComponent(0.9))
        saveBtn.baseConfig()
        saveBtn.backgroundColor = .buttonOrange
        saveBtn.titleLabel?.textColor = .white
//        saveBackView.baseConfig()
//        saveBackView.clipsToBounds = true
    }
    
    func configureAffirmation() {
        guard let selectedAffirm = UserDefaults.standard.get(key: .selectedAffirmationFileName) as? String else {return}
        selectedAffirmation = data.first(where: {$0.fileName.rawValue == selectedAffirm})
    }
}

extension ChangeAffirmationViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(ofType: AffirmationTableCell.self)
        cell.set(title: data[indexPath.row].title.name)
        cell.configureStyle(data[indexPath.row].title == selectedAffirmation?.title ? .selected : .unSelected)
        return cell
    }
}

extension ChangeAffirmationViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let _ = DatabaseManager.shared.getInProgressTask() {
            let alert = alert(title: "Are_you_sure".localized, message: "Change_affirmation_message".localized)
            alert.addAction(UIAlertAction(title: "Yes".localized, style: .default, handler: { _ in
                self.changeSelectedAffirmation(indexPath: indexPath)
                AnalyticsManager.shared.logEvent(name: "Change affirmation", properties: ["Change_Affirmation": "Yes"])//Analytycs#
            }))
            alert.addAction(UIAlertAction(title: "Cancel".localized, style: .default, handler: { _ in
                tableView.deselectRow(at: indexPath, animated: true)
                AnalyticsManager.shared.logEvent(name: "Change affirmation", properties: ["Change_Affirmation": "No"]) //Analytycs#
            }))
            present(alert, animated: true, completion: nil)
        }
    }
    
    func changeSelectedAffirmation(indexPath: IndexPath) {
        //Есть согласие на сброс задания
        tableView.deselectRow(at: indexPath, animated: true)
        selectedAffirmation = data[indexPath.row]
        for cellA in tableView.visibleCells {
            let cell = cellA as! AffirmationTableCell
            cell.configureStyle(.unSelected)
        }
        let cell = tableView.cellForRow(at: indexPath) as! AffirmationTableCell
        cell.configureStyle(data[indexPath.row].title == selectedAffirmation?.title ? .selected : .unSelected)
        UserDefaults.standard.save(value: data[indexPath.row].fileName.rawValue, key: .selectedAffirmationFileName)
        UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
        UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
        UserDefaults.standard.save(value: 0, key: .taskCountAffirmations)
        UserDefaults.standard.save(value: 0, key: .taskCountBreath)
        UserDefaults.standard.remove(key: .breathTaskBlockDate)
        UserDefaults.standard.remove(key: .affiramationTaskBlockDate)
        NotificationCenter.default.post(name: .affirmationFileChanged, object: nil)
        
        dismiss(animated: true, completion: nil)
    }
}
