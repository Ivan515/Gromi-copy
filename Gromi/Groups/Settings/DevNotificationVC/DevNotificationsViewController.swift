//
//  DevNotificationsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 4.04.22.
//

import UIKit

class DevNotificationsViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    var notifications = [UNNotificationRequest]()

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
 }

extension DevNotificationsViewController {
    func configure() {
        tableView.register(cellClass: DevNotificationTableViewCell.self)
        UNUserNotificationCenter.current().getPendingNotificationRequests { notifArr in
            self.notifications = notifArr
            DispatchQueue.main.async {
                self.tableView.dataSource = self
            }
        }
    }
}

extension DevNotificationsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notifications.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(ofType: DevNotificationTableViewCell.self)
        cell.set(obj: notifications[indexPath.row])
        return cell
    }
}
