import UIKit
import AVFoundation

class LogInViewController: UIViewController {
    @IBOutlet weak var welcomeBackLabel: UILabel!
    @IBOutlet weak var studentverseLabel: UILabel!
    
    @IBOutlet weak var studentverseImageView: UIImageView!
    
    @IBOutlet weak var enterLoginDetailsLabel: UILabel!
    
    @IBOutlet weak var emailIDTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    private let hideButton = UIButton()
    
    @IBOutlet weak var enterButton: UIButton!
    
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
        welcomeBackLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        welcomeBackLabel.adjustsFontSizeToFitWidth = true
        
        
        
        studentverseLabel.font = UIFont(name: "Montserrat-Bold", size: 48)
        studentverseLabel.adjustsFontSizeToFitWidth = true
        
        
        
        enterLoginDetailsLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        enterLoginDetailsLabel.adjustsFontSizeToFitWidth = true
        
        
        
        emailIDTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        emailIDTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        emailIDTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        emailIDTextField.adjustsFontSizeToFitWidth = true
        emailIDTextField.delegate = self
        
        
        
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
        
        
        
        enterButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        enterButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 20)
        enterButton.layer.cornerRadius = enterButton.frame.height / 4
    }
    
    private func addConstraints() {
        welcomeBackLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 9).isActive = true
        welcomeBackLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.8).isActive = true
        welcomeBackLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 15).isActive = true
        
        
        
        studentverseLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 15).isActive = true
        studentverseLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.9).isActive = true
        studentverseLabel.topAnchor.constraint(equalTo: welcomeBackLabel.bottomAnchor).isActive = true
       
        

        studentverseImageView.heightAnchor.constraint(equalToConstant: view.frame.height * (11 / 36)).isActive = true
        studentverseImageView.widthAnchor.constraint(equalToConstant: view.frame.height * (11 / 36)).isActive = true
        studentverseImageView.topAnchor.constraint(equalTo: studentverseLabel.bottomAnchor, constant: view.frame.height / 39).isActive = true
        
        
        
        enterLoginDetailsLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 15).isActive = true
        enterLoginDetailsLabel.widthAnchor.constraint(equalToConstant: view.frame.width * (5 / 6)).isActive = true
        enterLoginDetailsLabel.topAnchor.constraint(equalTo: studentverseImageView.bottomAnchor, constant: view.frame.height / 39).isActive = true
        
        
        
        emailIDTextField.heightAnchor.constraint(equalToConstant: view.frame.height / 20).isActive = true
        emailIDTextField.widthAnchor.constraint(equalToConstant: view.frame.width * (3 / 4)).isActive = true
        emailIDTextField.topAnchor.constraint(equalTo: enterLoginDetailsLabel.bottomAnchor, constant: view.frame.height / 27).isActive = true
        
        
        
        passwordTextField.heightAnchor.constraint(equalToConstant: view.frame.height / 20).isActive = true
        passwordTextField.widthAnchor.constraint(equalToConstant: view.frame.width * (3 / 4)).isActive = true
        passwordTextField.topAnchor.constraint(equalTo: emailIDTextField.bottomAnchor, constant: view.frame.height / 36).isActive = true
        

        
        enterButton.heightAnchor.constraint(equalToConstant: emailIDTextField.frame.height * 1.25).isActive = true
        enterButton.widthAnchor.constraint(equalToConstant: view.frame.width / 3).isActive = true
        enterButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: view.frame.height / 21).isActive = true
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
        } else if passwordTextField.text!.trimmingCharacters(in: .whitespacesAndNewlines) == ""  {
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            passwordTextField.text = ""
            passwordTextField.shake()
        } else {
            if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                sceneDelegate.changeRootViewController(identifier: "TabBarController")
            }
        }
    }
}
