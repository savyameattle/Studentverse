import UIKit
import AVFoundation

class SignUpViewController: UIViewController {
    @IBOutlet weak var welcomeToTheLabel: UILabel!
    @IBOutlet weak var studentverseLabel: UILabel!
    
    @IBOutlet weak var studentverseImageView: UIImageView!
    
    @IBOutlet weak var usernameLabel: UILabel!
    
    @IBOutlet weak var emailIDTextField: UITextField!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    private let hideButton = UIButton()
    
    @IBOutlet weak var enterButton: UIButton!
    
    @IBOutlet weak var logInButton: UIButton!
    
    @IBOutlet weak var alertView: UIView!
    @IBOutlet weak var alertViewLabel: UILabel!
    @IBOutlet weak var alertViewButton: UIButton!
    
    private let blurredView = UIVisualEffectView(effect: UIBlurEffect(style: .light))
    
    
    
    @IBOutlet weak var alertViewBottomAnchor: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardNotification(notification:)), name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
        
        customiseElements()
        addConstraints()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        view.endEditing(true)
        
        UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseOut) {
            self.view.frame.origin.y = 0
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    private func customiseElements() {
        welcomeToTheLabel.font = UIFont(name: "Montserrat-Bold", size: 36)
        welcomeToTheLabel.adjustsFontSizeToFitWidth = true
        
        
        
        studentverseLabel.font = UIFont(name: "Montserrat-Bold", size: 48)
        studentverseLabel.adjustsFontSizeToFitWidth = true
        
        
        
        usernameLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        usernameLabel.adjustsFontSizeToFitWidth = true
        
        
        
        emailIDTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        emailIDTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        emailIDTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        emailIDTextField.adjustsFontSizeToFitWidth = true
        emailIDTextField.delegate = self
        
        
        
        nameTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        nameTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        nameTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        nameTextField.adjustsFontSizeToFitWidth = true
        nameTextField.delegate = self

        
        
        passwordTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        passwordTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        passwordTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        passwordTextField.adjustsFontSizeToFitWidth = true
        passwordTextField.rightView = hideButton
        passwordTextField.rightViewMode = .always
        passwordTextField.delegate = self
        
        
        
        passwordTextField.addSubview(hideButton)
        hideButton.translatesAutoresizingMaskIntoConstraints = false
        hideButton.setImage(resizeImage(image: UIImage(named: "Hide.png")!, targetSize: CGSize(width: passwordTextField.frame.height, height: passwordTextField.frame.height)), for: .normal)
        hideButton.setImage(resizeImage(image: UIImage(named: "Show.png")!, targetSize: CGSize(width: passwordTextField.frame.height, height: passwordTextField.frame.height)), for: .selected)
        hideButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: -passwordTextField.frame.height / 3, bottom: 0, right: 0)
        hideButton.frame = CGRect(x: CGFloat(hideButton.imageView!.frame.size.width - 25), y: CGFloat(5), width: CGFloat(25), height: CGFloat(25))
        hideButton.contentMode = .left
        hideButton.addTarget(self, action: #selector(toggleHideShow), for: .touchUpInside)
        
        
        
        enterButton.setTitleColor(.white, for: .normal)
        enterButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        enterButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 20)
        enterButton.layer.cornerRadius = enterButton.frame.height / 4
        
        
        
        logInButton.titleLabel?.textColor = .white
        logInButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 16)!
        logInButton.titleLabel?.textAlignment = .center
        logInButton.titleLabel?.adjustsFontSizeToFitWidth = true
        
        
        
        alertView.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        alertView.layer.cornerRadius = 30
        alertView.layer.shadowRadius = 15
        alertView.layer.shadowOpacity = 0.25
        
        

        alertView.addSubview(alertViewLabel)
        alertViewLabel.text = "Your password should be at least 6 characters long!"
        alertViewLabel.textColor = .white
        alertViewLabel.font = UIFont(name: "Montserrat-Bold", size: 28)
        alertViewLabel.adjustsFontSizeToFitWidth = true
        
        

        alertView.addSubview(alertViewButton)
        alertViewButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        alertViewButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 20)
        alertViewButton.titleLabel?.textColor = .white
        alertViewButton.titleLabel?.adjustsFontSizeToFitWidth = true
        alertViewButton.layer.cornerRadius = alertViewButton.frame.height / 4
    }
    
    private func addConstraints() {
        welcomeToTheLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 18).isActive = true
        welcomeToTheLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.7).isActive = true
        welcomeToTheLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 15).isActive = true
        
        
        
        studentverseLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 18).isActive = true
        studentverseLabel.widthAnchor.constraint(equalToConstant: view.frame.width * (5 / 6)).isActive = true
        studentverseLabel.topAnchor.constraint(equalTo: welcomeToTheLabel.bottomAnchor).isActive = true
       
        

        studentverseImageView.heightAnchor.constraint(equalToConstant: view.frame.height * (5 / 18)).isActive = true
        studentverseImageView.widthAnchor.constraint(equalToConstant: view.frame.height * (5 / 18)).isActive = true
        studentverseImageView.topAnchor.constraint(equalTo: studentverseLabel.bottomAnchor, constant: view.frame.height / 45).isActive = true
        
        
        
        usernameLabel.heightAnchor.constraint(equalToConstant: view.frame.height * (1 / 15)).isActive = true
        usernameLabel.widthAnchor.constraint(equalToConstant: view.frame.width * (5 / 6)).isActive = true
        usernameLabel.topAnchor.constraint(equalTo: studentverseImageView.bottomAnchor, constant: view.frame.height / 45).isActive = true
        
        
        
        emailIDTextField.heightAnchor.constraint(equalToConstant: view.frame.height / 20).isActive = true
        emailIDTextField.widthAnchor.constraint(equalToConstant: view.frame.width * (3 / 4)).isActive = true
        emailIDTextField.topAnchor.constraint(equalTo: usernameLabel.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
        nameTextField.heightAnchor.constraint(equalToConstant: view.frame.height / 20).isActive = true
        nameTextField.widthAnchor.constraint(equalToConstant: view.frame.width * (3 / 4)).isActive = true
        nameTextField.topAnchor.constraint(equalTo: emailIDTextField.bottomAnchor, constant: view.frame.height / 45).isActive = true

        
        
        passwordTextField.heightAnchor.constraint(equalToConstant: view.frame.height / 20).isActive = true
        passwordTextField.widthAnchor.constraint(equalToConstant: view.frame.width * (3 / 4)).isActive = true
        passwordTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: view.frame.height / 45).isActive = true
        

        
        enterButton.heightAnchor.constraint(equalToConstant: emailIDTextField.frame.height * 1.25).isActive = true
        enterButton.widthAnchor.constraint(equalToConstant: view.frame.width / 3).isActive = true
        enterButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
        logInButton.heightAnchor.constraint(equalToConstant: enterButton.frame.height * 0.75).isActive = true
        logInButton.widthAnchor.constraint(equalToConstant: view.frame.width * 0.75).isActive = true
        logInButton.topAnchor.constraint(equalTo: enterButton.bottomAnchor, constant: view.frame.height / 36).isActive = true
        
        
        
        alertView.heightAnchor.constraint(equalToConstant: view.frame.height / 4.5).isActive = true
        alertView.widthAnchor.constraint(equalToConstant: view.frame.width * (2 / 3)).isActive = true
        alertViewBottomAnchor.isActive = true

        
        
        alertViewLabel.heightAnchor.constraint(equalToConstant: (view.frame.height / 4.5) * 0.4).isActive = true
        alertViewLabel.widthAnchor.constraint(equalToConstant: (view.frame.width * (2 / 3)) * 0.85).isActive = true
        alertViewLabel.topAnchor.constraint(equalTo: alertView.topAnchor, constant: view.frame.height / 40).isActive = true
        
        
        
        alertViewButton.heightAnchor.constraint(equalToConstant: (view.frame.height / 4.5) / 5).isActive = true
        alertViewButton.widthAnchor.constraint(equalToConstant: (view.frame.width * (2 / 3)) / 2).isActive = true
        alertViewButton.topAnchor.constraint(equalTo: alertViewLabel.bottomAnchor, constant: view.frame.height / 40).isActive = true
    }
    
    @IBAction func enter(_ sender: Any) {
        if emailIDTextField.text!.trimmingCharacters(in: .whitespacesAndNewlines) == "" {
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            emailIDTextField.text = ""
            emailIDTextField.shake()
        } else if !emailIDTextField.text!.isValidEmail {
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            emailIDTextField.shake()
        } else if nameTextField.text!.trimmingCharacters(in: .whitespacesAndNewlines) == "" {
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            nameTextField.text = ""
            nameTextField.shake()
        } else if passwordTextField.text!.trimmingCharacters(in: .whitespacesAndNewlines) == ""  {
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            passwordTextField.text = ""
            passwordTextField.shake()
        } else if passwordTextField.text!.count < 6 {
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            passwordTextField.shake()
            
            blurredView.alpha = 0
            blurredView.frame = view.bounds
            view.addSubview(blurredView)
            
            alertViewBottomAnchor.constant = view.frame.height / 2 + alertView.frame.height / 4
            
            UIView.animate(withDuration: 0.5, delay: 0.25, options: .curveEaseInOut) { [self] in
                view.endEditing(true)
                view.frame.origin.y = 0
                
                blurredView.alpha = 1
                
                view.layoutIfNeeded()
                
                view.bringSubviewToFront(alertView)
            }
        } else {
            if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                sceneDelegate.changeRootViewController(identifier: "TabBarController")
            }
        }
    }
    
    @IBAction func presentLogInController(_ sender: Any) {
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
            sceneDelegate.changeRootViewController(identifier: "LogInViewController")
        }
    }
    
    @IBAction func alertViewDismissed(_ sender: Any) {
        alertViewBottomAnchor.constant = -view.frame.height / 4
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut) { [self] in
            view.layoutIfNeeded()
            
            blurredView.alpha = 0
        }
    }
    
    @objc func toggleHideShow() {
        if !hideButton.isSelected {
            hideButton.isSelected = true
            passwordTextField.isSecureTextEntry = false
        } else {
            hideButton.isSelected = false
            passwordTextField.isSecureTextEntry = true
        }
    }
    
    @objc func keyboardNotification(notification: NSNotification) {
        guard let info = notification.userInfo else {
            return
        }
        
        let keyboardFrame: CGRect = (info[UIResponder.keyboardFrameEndUserInfoKey] as! NSValue).cgRectValue
        
        UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) {
            self.view.frame.origin.y = -keyboardFrame.size.height
        }
    }
}
