import UIKit
import AVFoundation

class SettingsViewController: UIViewController {
    @IBOutlet weak var settingsView: UIView!
    @IBOutlet weak var settingsLabel: UILabel!
    @IBOutlet weak var settingsDescriptionLabel: UILabel!
    
    @IBOutlet weak var settingsTableView: UITableView!
    
    @IBOutlet weak var creditsLabel: UILabel!
    
    @IBOutlet weak var alertView: UIView!
    @IBOutlet weak var alertViewLabel: UILabel!
    @IBOutlet weak var alertViewConfirmButton: UIButton!
    @IBOutlet weak var alertViewCancelButton: UIButton!
    
    internal let blurredView = UIVisualEffectView(effect: UIBlurEffect(style: .light))
    
    
    
    @IBOutlet weak var alertViewBottomAnchor: NSLayoutConstraint!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        
        customiseElements()
        addConstraints()
    }
    
    private func customiseElements() {
        settingsView.layer.cornerRadius = 45
        settingsView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]

        
        
        settingsLabel.textColor = .white
        settingsLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        settingsLabel.adjustsFontSizeToFitWidth = true

        
        
        settingsDescriptionLabel.textColor = .white
        settingsDescriptionLabel.font = UIFont(name: "Montserrat-SemiBold", size: 19.5)
        settingsDescriptionLabel.adjustsFontSizeToFitWidth = true
        
        
 
        settingsTableView.layer.cornerRadius = 30
        settingsTableView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMaxXMinYCorner, .layerMinXMaxYCorner, .layerMinXMinYCorner]
        settingsTableView.isScrollEnabled = false
        
        
        
        creditsLabel.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        creditsLabel.font = UIFont(name: "Montserrat-Bold", size: 21)
        creditsLabel.adjustsFontSizeToFitWidth = true

        
        alertView.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        alertView.layer.cornerRadius = 30
        alertView.layer.shadowRadius = 15
        alertView.layer.shadowOpacity = 0.25
        
        

        alertView.addSubview(alertViewLabel)
        alertViewLabel.textColor = .white
        alertViewLabel.font = UIFont(name: "Montserrat-Bold", size: 27)
        alertViewLabel.adjustsFontSizeToFitWidth = true
        alertViewLabel.translatesAutoresizingMaskIntoConstraints = false
  
        

        alertView.addSubview(alertViewConfirmButton)
        alertViewConfirmButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        alertViewConfirmButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        alertViewConfirmButton.titleLabel?.textColor = .white
        alertViewConfirmButton.titleLabel?.adjustsFontSizeToFitWidth = true
        alertViewConfirmButton.titleLabel?.numberOfLines = 1
        alertViewConfirmButton.layer.cornerRadius = alertViewConfirmButton.frame.height / 4
        alertViewConfirmButton.translatesAutoresizingMaskIntoConstraints = false
        
        
         
        alertView.addSubview(alertViewCancelButton)
        alertViewCancelButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        alertViewCancelButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        alertViewCancelButton.titleLabel?.textColor = .white
        alertViewCancelButton.titleLabel?.adjustsFontSizeToFitWidth = true
        alertViewCancelButton.titleLabel?.numberOfLines = 1
        alertViewCancelButton.layer.cornerRadius = alertViewCancelButton.frame.height / 4
        alertViewCancelButton.translatesAutoresizingMaskIntoConstraints = false
        
        
        
        settingsTableView.delegate = self
        settingsTableView.dataSource = self
    }
    
    private func addConstraints() {
        settingsView.heightAnchor.constraint(equalToConstant: view.frame.height / 3.6).isActive = true
        settingsView.widthAnchor.constraint(equalToConstant: view.frame.width).isActive = true
        settingsView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        settingsView.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
        
        
        
        settingsLabel.heightAnchor.constraint(equalToConstant: settingsView.frame.height / 7.5).isActive = true
        settingsLabel.widthAnchor.constraint(equalToConstant: settingsView.frame.width / 2).isActive = true
        settingsLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.frame.height / 72).isActive = true
        
        
        
        settingsDescriptionLabel.widthAnchor.constraint(equalToConstant: settingsView.frame.width * 0.81).isActive = true
        settingsDescriptionLabel.topAnchor.constraint(equalTo: settingsLabel.bottomAnchor).isActive = true
        settingsDescriptionLabel.bottomAnchor.constraint(equalTo: settingsView.bottomAnchor, constant: -view.frame.height / 72).isActive = true


        
        settingsTableView.topAnchor.constraint(equalTo: settingsView.bottomAnchor, constant: view.frame.height / 36).isActive = true
        settingsTableView.heightAnchor.constraint(equalToConstant: view.frame.height / 2).isActive   = true
        settingsTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 18).isActive = true
        settingsTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -view.frame.width / 18).isActive = true
        
        

        creditsLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 18).isActive = true
        creditsLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.75).isActive = true
        creditsLabel.topAnchor.constraint(equalTo: settingsTableView.bottomAnchor).isActive = true


        
        alertViewLabel.heightAnchor.constraint(equalToConstant: alertView.frame.height * (3.5 / 8)).isActive = true
        alertViewLabel.widthAnchor.constraint(equalToConstant: alertView.frame.width * 0.8).isActive = true
        alertViewLabel.topAnchor.constraint(equalTo: alertView.topAnchor, constant: alertView.frame.height / 8).isActive = true
        
        
        
        alertViewConfirmButton.heightAnchor.constraint(equalToConstant: alertView.frame.height / 4).isActive = true
        alertViewConfirmButton.widthAnchor.constraint(equalToConstant: alertView.frame.width * 0.35).isActive = true
        alertViewConfirmButton.topAnchor.constraint(equalTo: alertViewLabel.bottomAnchor, constant: alertView.frame.height / 8).isActive = true
        alertViewConfirmButton.leftAnchor.constraint(equalTo: alertView.leftAnchor, constant: alertView.frame.width / 10).isActive = true
        
        
        
        alertViewCancelButton.heightAnchor.constraint(equalToConstant: alertView.frame.height / 4).isActive = true
        alertViewCancelButton.widthAnchor.constraint(equalToConstant: alertView.frame.width * 0.35).isActive = true
        alertViewCancelButton.topAnchor.constraint(equalTo: alertViewLabel.bottomAnchor, constant: alertView.frame.height / 8).isActive = true
        alertViewCancelButton.rightAnchor.constraint(equalTo: alertView.rightAnchor, constant: -alertView.frame.width / 10).isActive = true
    }
    
    @IBAction func confirm(_ sender: Any) {
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
            sceneDelegate.changeRootViewController(identifier: "SignUpViewController")
        }
    }
    
    @IBAction func cancel(_ sender: Any) {
        alertViewBottomAnchor.constant = -view.frame.height / 4
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut) { [self] in
            view.layoutIfNeeded()
            
            blurredView.alpha = 0
        }
    }
}
