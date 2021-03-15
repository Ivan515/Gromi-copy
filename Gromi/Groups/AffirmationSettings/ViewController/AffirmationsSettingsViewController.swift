//
//  AffirmationsSettingsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.03.21.
//

import UIKit

protocol AffirmationsSettingsDelegate: class {
    func readerSelected(model: ReaderModel)
}

class AffirmationsSettingsViewController: UIViewController {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var actionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    private var isFirst = true
    
    private var data: [ReaderModel] = GetReaders(id: UserDefaults.standard.get(key: .selectedVoiceId) as! String)
    
    
    var selectedModel = GetReaders(id: UserDefaults.standard.get(key: .selectedVoiceId) as! String).first(where: {$0.id.rawValue == UserDefaults.standard.get(key: .selectedVoiceId) as! String})
    
    weak var delegate: AffirmationsSettingsDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        actionView.configureSmallShadow()
        isFirst = false
    }
    
    @IBAction func saveAction(_ sender: Any) {
        delegate?.readerSelected(model: selectedModel!)
        dismiss(animated: true, completion: nil)
        
//        dismiss(animated: true) {
//
//        }
    }
}

extension AffirmationsSettingsViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        mainView.backgroundColor = .mainColor
        mainView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        actionView.baseConfig()
        actionBtn.baseConfig()
        actionBtn.setTitleColor(.textMainColor, for: .normal)
        actionBtn.setTitle("Save".localized, for: .normal)
        configureCollection()
    }
    
    func configureCollection() {
        collectionView.register(cellClass: AffirmationVoiceCollectionCell.self)
        configureCollectionLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureCollectionLayout() {
        let firstLastSpace: CGFloat = data.count > 2 ? 24 : 35
        let betweenSpace: CGFloat = data.count > 2 ? 10 : 70
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = betweenSpace
        layout.minimumInteritemSpacing = betweenSpace
        layout.sectionInset = UIEdgeInsets(top: 5, left: firstLastSpace, bottom: 0, right: firstLastSpace)
        layout.itemSize = CGSize(width: 115, height: 140)
        layout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
    }
}

extension AffirmationsSettingsViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationVoiceCollectionCell.self, indexPath: indexPath)
        cell.set(isSelected: data[indexPath.row].id == selectedModel?.id, model: data[indexPath.row])
        return cell
    }
}

extension AffirmationsSettingsViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedModel = data[indexPath.row]
        collectionView.reloadData()
    }
}

extension UIApplication {
    class func topViewController(controller: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let navigationController = controller as? UINavigationController {
            return topViewController(controller: navigationController.visibleViewController)
        }
        if let tabController = controller as? UITabBarController {
            if let selected = tabController.selectedViewController {
                return topViewController(controller: selected)
            }
        }
        if let presented = controller?.presentedViewController {
            return topViewController(controller: presented)
        }
        return controller
    }
}
