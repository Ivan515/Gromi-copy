//
//  DevNotificationTableViewCell.swift
//  Gromi
//
//  Created by Ivan Apet on 4.04.22.
//

import UIKit

class DevNotificationTableViewCell: UITableViewCell {
    
    @IBOutlet weak var idLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var textLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }
    
    func set(obj: UNNotificationRequest) {
        idLbl.text = obj.identifier
        titleLbl.text = "TITLE:\n\(obj.content.title)"
        textLbl.text = "MESSAGE:\n\(obj.content.body)\n"
        dateLbl.text = obj.trigger?.description ?? ""
    }

}

extension DevNotificationTableViewCell {
    
}
