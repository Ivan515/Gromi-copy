//
//  AffirmationsSettingsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.03.21.
//

import UIKit
import MediaPlayer

protocol AffirmationsSettingsDelegate: AnyObject {
    func readerSelected(model: ReaderModel, volume: Float)
    func volumeChanged(lvl: Float)
    func showDefState()
}

class AffirmationsSettingsViewController: UIViewController {

    @IBOutlet weak var tapView: UIView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var actionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var voiceLbl: UILabel!
    @IBOutlet weak var volumeSlider: UISlider!
    
    
    @IBOutlet weak var slideUpBigView: UIView!
    @IBOutlet weak var slideUpSmallView: UIView!
    
    private var isFirst = true
    var currentVol: Float = 0
    
    private var data: [ReaderModel] = GetReaders(id: UserDefaults.standard.get(key: .selectedVoiceId) as! String)
    
    
    var selectedModel = GetReaders(id: UserDefaults.standard.get(key: .selectedVoiceId) as! String).first(where: {$0.id.rawValue == UserDefaults.standard.get(key: .selectedVoiceId) as! String})
    
    weak var delegate: AffirmationsSettingsDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        
        let volumeView = MPVolumeView(frame: CGRect(x: 100, y: 100, width: 100, height: 100))
        
        volumeView.isHidden = false
        volumeView.alpha = 0.01
        
        view.addSubview(volumeView)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        actionView.configureSmallShadow()
        isFirst = false
    }
    
    @IBAction func saveAction(_ sender: Any) {
        delegate?.showDefState()
        delegate?.readerSelected(model: selectedModel!, volume: volumeSlider.value)
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func volumeChangedAction(_ sender: Any) {
        delegate?.volumeChanged(lvl: volumeSlider.value)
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
        
        slideUpSmallView.makeCorners(radius: 3)
        slideUpSmallView.backgroundColor = UIColor().hex("7A8AA4").withAlphaComponent(0.4)
        slideUpBigView.backgroundColor = .clear
        mainView.clipsToBounds = true
        
        slideUpBigView.addGestureRecognizer(swipeDown())
        
        volumeSlider.thumbTintColor = #colorLiteral(red: 0.1222427413, green: 0.1917497516, blue: 0.3026735485, alpha: 1)
        volumeSlider.minimumTrackTintColor = #colorLiteral(red: 0.1222427413, green: 0.1917497516, blue: 0.3026735485, alpha: 1)
        
        volumeSlider.value = currentVol
        voiceLbl.text = "Voice".localized
        
        configureTapView()
    }
    
    func configureTapView() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(close))
        tapView.addGestureRecognizer(tap)
        tapView.isUserInteractionEnabled = true
    }
    
    func swipeDown() -> UIPanGestureRecognizer {
        let swipe = UIPanGestureRecognizer(target: self, action: #selector(swipeToCloseAction))
        return swipe
    }
    
    @objc func swipeToCloseAction(recognizer: UIPanGestureRecognizer) {
        let translation = recognizer.translation(in: self.view)
        if translation.y < 0, mainView.frame.minY < mainView.frame.height {return}
        let y = mainView.frame.minY
        mainView.frame = CGRect(x: 0, y: y + translation.y, width: self.view.frame.width, height: mainView.frame.height)
        recognizer.setTranslation(.zero, in: self.view)
        if recognizer.state == .ended {
            if mainView.frame.minY > 550 {
                close()
            } else {
                UIView.animate(withDuration: 0.3) {
                    self.mainView.frame = CGRect(x: 0, y: self.mainView.frame.height, width: self.view.frame.width, height: self.mainView.frame.height)
                }
            }
        }
    }
    
    @objc func close() {
        UIView.animate(withDuration: 0.3) {
            self.mainView.frame = CGRect(x: 0, y: SCREEN_SIZE.height, width: self.view.frame.width, height: self.mainView.frame.height)
            self.delegate?.showDefState()
            self.dismiss(animated: true, completion: nil)
        }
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
        delegate?.readerSelected(model: selectedModel!, volume: volumeSlider.value)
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
