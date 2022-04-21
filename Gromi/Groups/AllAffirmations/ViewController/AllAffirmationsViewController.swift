//
//  AllAffirmationsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

class AllAffirmationsViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    let data = Affirmations_Array
    var isChangingTask = false
    
    var isTask: Bool = false
    var isOnboard = false
    weak var delegate: OnboardingDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

}

extension AllAffirmationsViewController {
    func configure() {
        navigationController?.setNavigationBarHidden(false, animated: false)
        title = "Affirmations".localized
        view.backgroundColor = .mainColor
        collectionView.backgroundColor = .clear
        
        
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        collectionView.register(TitleInfoCollectionCell.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "TitleView")
        
        configureLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 19
        layout.minimumInteritemSpacing = 19
        layout.sectionInset = UIEdgeInsets(top: 18, left: 20, bottom: 18, right: 20)
        layout.itemSize = makeCellSize()
        collectionView.collectionViewLayout = layout
    }
    
    func makeCellSize() -> CGSize {
        var itemWidth = (SCREEN_SIZE.width - 40 - 38) / 3
        if SCREEN_SIZE.width > 400, SCREEN_SIZE.width != 414 {
            itemWidth = 115
        }
        return CGSize(width: itemWidth, height: 140)
    }
}

extension AllAffirmationsViewController: UICollectionViewDataSource , UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: SCREEN_SIZE.width, height: 100)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
        cell.set(model: data[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
        case UICollectionView.elementKindSectionHeader:
            let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: "TitleView", for: indexPath) as! TitleInfoCollectionCell
            headerView.set(text: "Affirm_descr".localized)
            return headerView
        default:
            assert(false, "Unexpected element kind")
            return UICollectionReusableView()
        }
    }
}

extension AllAffirmationsViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if isChangingTask {
            let alert = alert(title: "Are_you_sure".localized, message: "Change_affirmation_message".localized)
            alert.addAction(UIAlertAction(title: "Yes".localized, style: .default, handler: { _ in
                self.changeAF(indexPath: indexPath)
                AnalyticsManager.shared.logEvent(name: "Change affirmation", properties: ["Change_Affirmation": "Yes"]) //Analytycs#
            }))
            alert.addAction(UIAlertAction(title: "Cancel".localized, style: .default, handler: { _ in
//                tableView.deselectRow(at: indexPath, animated: true)
                AnalyticsManager.shared.logEvent(name: "Change affirmation", properties: ["Change_Affirmation": "No"]) //Analytycs#
            }))
            present(alert, animated: true, completion: nil)
            return
        }
        
        let vc = AffirmationPlayerViewController.loadFromNib()
        vc.set(model: data[indexPath.row])
        vc.isTask = isTask
        vc.delegate = delegate
        vc.isOnboard = isOnboard
        navigationController?.pushViewController(vc, animated: true)
//        let navig = UINavigationController(rootViewController: vc)
//        navig.modalPresentationStyle = .overFullScreen
//        navig.modalTransitionStyle = .coverVertical
//        present(navig, animated: true) {
//            self.navigationController?.popViewController(animated: false)
//        }
    }
    
    func changeAF(indexPath: IndexPath) {
//        UserDefaults.standard.save(value: data[indexPath.row].fileName.rawValue, key: .selectedAffirmationFileName)
        UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
        UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
        UserDefaults.standard.save(value: 0, key: .taskCountAffirmations)
        UserDefaults.standard.save(value: 0, key: .taskCountBreath)
        UserDefaults.standard.remove(key: .breathTaskBlockDate)
        UserDefaults.standard.remove(key: .affiramationTaskBlockDate)
        UserDefaults.standard.remove(key: .lastTaskDate)
        NotificationCenter.default.post(name: .affirmationFileChanged, object: nil)
        navigationController?.popViewController(animated: true)
    }
}
