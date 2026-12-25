import UIKit
import AVFoundation
import StoreKit
import MessageUI

extension SettingsViewController: UITableViewDelegate, UITableViewDataSource, UINavigationControllerDelegate, MFMailComposeViewControllerDelegate {
    internal func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    internal func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return tableView.frame.height / 18
    }
    
    internal func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
            case 0:
                return 2
            case 1:
                return 2
            case 2:
                return 1
            default:
                return 0
        }
    }
    
    internal func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return view.frame.height / 21
    }
  
    internal func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let settingsTableViewCell = tableView.dequeueReusableCell(withIdentifier: "settingsTableViewCell", for: indexPath)
        
        settingsTableViewCell.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        
        settingsTableViewCell.textLabel?.textColor = #colorLiteral(red: 0.2784313725, green: 0.2470588235, blue: 0.5882352941, alpha: 1)
        settingsTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 18)
        settingsTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
        
        if indexPath.section == 0 {
            settingsTableViewCell.selectionStyle = .none
            
            if indexPath.row == 0 {
                settingsTableViewCell.textLabel?.text = "Confetti Enabled (Goals)"
            } else {
                settingsTableViewCell.textLabel?.text = "Vibrate on Error"
            }
            
            let enableSwitch = UISwitch()
            enableSwitch.isOn = true
            enableSwitch.tag = indexPath.row
            enableSwitch.thumbTintColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
            enableSwitch.onTintColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
            enableSwitch.addTarget(self, action: #selector(changeStatus(_:)), for: .valueChanged)
            settingsTableViewCell.accessoryView = enableSwitch
        } else if indexPath.section == 1 {
            if indexPath.row == 0 {
                settingsTableViewCell.textLabel?.text = "Email Us"
                
                settingsTableViewCell.accessoryView = UIImageView(image: UIImage(named: "Email"))
            } else {
                settingsTableViewCell.textLabel?.text = "Rate Us"
                
                settingsTableViewCell.accessoryView = UIImageView(image: UIImage(named: "Star"))
            }
        } else {
            settingsTableViewCell.textLabel?.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
            settingsTableViewCell.textLabel?.text = "LOG OUT"
            
            settingsTableViewCell.accessoryView = UIImageView(image: UIImage(named: "LogOut"))
        }
        
        return settingsTableViewCell
    }
    
    internal func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if indexPath.section == 1 {
            if indexPath.row == 0 {
                if MFMailComposeViewController.canSendMail() {
                    let mailComposeViewController = MFMailComposeViewController()
                    mailComposeViewController.setSubject("Contact Us/Feedback")
                    mailComposeViewController.setToRecipients(["your-email@example.com"])
                    mailComposeViewController.setMessageBody("Hey Studentverse! \n", isHTML: false)
                    mailComposeViewController.delegate = self
                    mailComposeViewController.mailComposeDelegate = self
                    
                    present(mailComposeViewController, animated: true)
                } else {
                    settingsLabel.text = "Enable Email!"
                    
                    settingsLabel.shake()
                    if vibrate {
                        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                        settingsLabel.fadeTransition(1)
                        settingsLabel.text = "Settings"
                    })
                }
            } else {
                guard let scene = view.window?.windowScene else {
                    return
                }
                
                SKStoreReviewController.requestReview(in: scene)
            }
        } else if indexPath.section == 2 {
            blurredView.alpha = 0
            blurredView.frame = view.bounds
            view.addSubview(blurredView)
            
            alertViewBottomAnchor.constant = view.frame.height / 2 + alertView.frame.height / 4

            UIView.animate(withDuration: 0.5, delay: 0.25, options: .curveEaseInOut) { [self] in
                blurredView.alpha = 1

                view.layoutIfNeeded()

                view.bringSubviewToFront(alertView)
            }
        }
    }
    
    internal func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: {
            controller.dismiss(animated: true)
        })
    }
    
    @objc func changeStatus(_ sender: UISwitch) {
        if sender.tag == 0 {
            confettiEnabled.toggle()
        } else {
            vibrate.toggle()
        }
    }
}
