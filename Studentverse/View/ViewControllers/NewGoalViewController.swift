import UIKit
import UserNotifications
import AVFoundation

class NewGoalViewController: UIViewController, UIGestureRecognizerDelegate {
    @IBOutlet weak var newGoalLabel: UILabel!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var titleTextField: UITextField!

    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var descriptionTextView: UITextView!

    @IBOutlet weak var targetLabel: UILabel!
    @IBOutlet weak var targetDatePickerButton: UIButton!

    @IBOutlet weak var nestLabel: UILabel!
    @IBOutlet weak var nestLabelPopUpButton: UIButton!
    @IBOutlet weak var newLabelLabel: UILabel!
    @IBOutlet weak var newLabelSwitch: UISwitch!
    @IBOutlet weak var newLabelTextField: UITextField!
    private let containerView = UIView()
    private let newLabelColourWell = UIColorWell()

    @IBOutlet weak var reminderLabel: UILabel!
    @IBOutlet weak var reminderSwitch: UISwitch!
    @IBOutlet weak var reminderDatePickerButton: UIButton!
    
    @IBOutlet weak var saveButton: UIButton!
    
    @IBOutlet weak var datePicker: UIDatePicker!
    
    @IBOutlet weak var alertView: UIView!
    @IBOutlet weak var alertViewLabel: UILabel!
    @IBOutlet weak var alertViewConfirmButton: UIButton!
    @IBOutlet weak var alertViewCancelButton: UIButton!
    
    private let blurredView = UIVisualEffectView(effect: UIBlurEffect(style: .light))
    
    
    
    @IBOutlet weak var datePickerBottomAnchor: NSLayoutConstraint!
    
    @IBOutlet weak var alertViewBottomAnchor: NSLayoutConstraint!
    
    
   
    private var selectedGoalLabel: String = "General"
    
    private var tag = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardNotification(notification:)), name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
        
        customiseElements()
        addConstraints()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
   
        if isBeingDismissed {
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "reloadGoalsTableView"), object: nil)
        }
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
        newGoalLabel.textColor = .white
        newGoalLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        newGoalLabel.adjustsFontSizeToFitWidth = true
      
        
     
        titleLabel.textColor = .white
        titleLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        titleLabel.adjustsFontSizeToFitWidth = true
      
        
        
        titleTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        titleTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        titleTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        titleTextField.adjustsFontSizeToFitWidth = true
        titleTextField.delegate = self
        
        
        
        descriptionLabel.textColor = .white
        descriptionLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        descriptionLabel.adjustsFontSizeToFitWidth = true
        
        
        
        descriptionTextView.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        descriptionTextView.font = UIFont(name: "Montserrat-Bold", size: 18)
        descriptionTextView.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        descriptionTextView.isScrollEnabled = true
        descriptionTextView.layer.cornerRadius = 10
        
        
        
        targetLabel.textColor = .white
        targetLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        targetLabel.adjustsFontSizeToFitWidth = true
     
        

        targetDatePickerButton.setTitle(dateFormatter.string(from: Date()), for: .normal)
        targetDatePickerButton.setTitleColor(.white, for: .normal)
        targetDatePickerButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        targetDatePickerButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        targetDatePickerButton.layer.cornerRadius = saveButton.frame.height / 4
        targetDatePickerButton.titleLabel?.adjustsFontSizeToFitWidth = true
        
        
        
        nestLabel.textColor = .white
        nestLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        nestLabel.adjustsFontSizeToFitWidth = true
        
        
        
        let nestLabelPopUpButtonClosure = {(action: UIAction) in
            self.selectedGoalLabel = action.title
        }
        
        nestLabelPopUpButton.setTitleColor(.white, for: .normal)
        nestLabelPopUpButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        nestLabelPopUpButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        nestLabelPopUpButton.layer.cornerRadius = nestLabelPopUpButton.frame.height / 4
        nestLabelPopUpButton.showsMenuAsPrimaryAction = true
        nestLabelPopUpButton.changesSelectionAsPrimaryAction = true
        nestLabelPopUpButton.menu = UIMenu(children: [
            UIAction(title: "General", state: .on, handler: nestLabelPopUpButtonClosure),
            UIAction(title: "To-Do", handler: nestLabelPopUpButtonClosure),
            UIAction(title: "Homework", handler: nestLabelPopUpButtonClosure)
        ])
        
        
        
        newLabelLabel.textColor = .white
        newLabelLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        newLabelLabel.adjustsFontSizeToFitWidth = true
        
        
        
        newLabelTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        newLabelTextField.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        newLabelTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newLabelTextField.adjustsFontSizeToFitWidth = true
        newLabelTextField.isEnabled = false
        newLabelTextField.alpha = 0.5
        newLabelTextField.rightView = containerView
        newLabelTextField.rightViewMode = .always
        newLabelTextField.delegate = self
        
        
        
        containerView.backgroundColor = .clear
        containerView.layer.cornerRadius = 5
        containerView.frame = CGRect(x: 0, y: 0, width: newLabelTextField.bounds.height, height: newLabelTextField.bounds.height)
        
        newLabelTextField.addSubview(containerView)
        
        
        
        newLabelColourWell.selectedColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newLabelColourWell.title = "Select Colour for New Label"
        newLabelColourWell.supportsAlpha = true
        newLabelColourWell.isEnabled = false
        newLabelColourWell.alpha = 0.5
        
        containerView.addSubview(newLabelColourWell)
        newLabelColourWell.center = containerView.center
        newLabelColourWell.center.x = 12.5
        
        
        
        reminderLabel.textColor = .white
        reminderLabel.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        reminderLabel.adjustsFontSizeToFitWidth = true
        
        
        
        reminderDatePickerButton.setTitle(dateFormatter.string(from: Date()), for: .normal)
        reminderDatePickerButton.setTitleColor(.white, for: .normal)
        reminderDatePickerButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        reminderDatePickerButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        reminderDatePickerButton.layer.cornerRadius = saveButton.frame.height / 4
        reminderDatePickerButton.titleLabel?.adjustsFontSizeToFitWidth = true
        reminderDatePickerButton.alpha = 0.5
        
        
        
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        saveButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        saveButton.layer.cornerRadius = saveButton.frame.height / 4
        
        
    
        alertView.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        alertView.layer.cornerRadius = 30
        alertView.layer.shadowRadius = 15
        alertView.layer.shadowOpacity = 0.25
        
        

        alertView.addSubview(alertViewLabel)
        alertViewLabel.textColor = .white
        alertViewLabel.font = UIFont(name: "Montserrat-Bold", size: 28)
        alertViewLabel.adjustsFontSizeToFitWidth = true
        alertViewLabel.translatesAutoresizingMaskIntoConstraints = false
  
        

        alertView.addSubview(alertViewConfirmButton)
        alertViewConfirmButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        alertViewConfirmButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 20)
        alertViewConfirmButton.titleLabel?.textColor = .white
        alertViewConfirmButton.titleLabel?.adjustsFontSizeToFitWidth = true
        alertViewConfirmButton.layer.cornerRadius = alertViewConfirmButton.frame.height / 4
        alertViewConfirmButton.translatesAutoresizingMaskIntoConstraints = false
        
        
         
        alertView.addSubview(alertViewCancelButton)
        alertViewCancelButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        alertViewCancelButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 20)
        alertViewCancelButton.titleLabel?.textColor = .white
        alertViewCancelButton.titleLabel?.adjustsFontSizeToFitWidth = true
        alertViewCancelButton.layer.cornerRadius = alertViewCancelButton.frame.height / 4
        alertViewCancelButton.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func addConstraints() {
        newGoalLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 30).isActive = true
        newGoalLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        titleLabel.topAnchor.constraint(equalTo: newGoalLabel.bottomAnchor, constant: view.frame.height / 48).isActive = true
        titleLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
       
        
        
        titleTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        titleTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        descriptionLabel.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: view.frame.height / 48).isActive = true
        descriptionLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        descriptionTextView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        descriptionTextView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        targetLabel.topAnchor.constraint(equalTo: descriptionTextView.bottomAnchor, constant: view.frame.height / 48).isActive = true
        targetLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        targetDatePickerButton.topAnchor.constraint(equalTo: targetLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        targetDatePickerButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true

        
        
        nestLabel.topAnchor.constraint(equalTo: targetDatePickerButton.bottomAnchor, constant: view.frame.height / 48).isActive = true
        nestLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        nestLabelPopUpButton.topAnchor.constraint(equalTo: nestLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        nestLabelPopUpButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newLabelLabel.topAnchor.constraint(equalTo: nestLabelPopUpButton.bottomAnchor, constant: view.frame.height / 72).isActive = true
        newLabelLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newLabelSwitch.topAnchor.constraint(equalTo: newLabelLabel.topAnchor).isActive = true
        
        
        
        newLabelTextField.topAnchor.constraint(equalTo: newLabelLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        newLabelTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true

        
        
        reminderLabel.topAnchor.constraint(equalTo: newLabelTextField.bottomAnchor, constant: view.frame.height / 48).isActive = true
        reminderLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        reminderSwitch.centerYAnchor.constraint(equalTo: reminderLabel.centerYAnchor).isActive = true
        
        
        
        reminderDatePickerButton.topAnchor.constraint(equalTo: reminderLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        reminderDatePickerButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        saveButton.topAnchor.constraint(equalTo: reminderDatePickerButton.bottomAnchor, constant: view.frame.height / 30).isActive = true
   
        
        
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
        
        
        
        alertViewBottomAnchor.isActive = true

        
        
        datePickerBottomAnchor.isActive = true
    }
    
    @IBAction func newLabelSwitchTapped(_ sender: Any) {
        UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) {
            self.view.frame.origin.y = 0
        }
        
        nestLabelPopUpButton.isEnabled.toggle()
        newLabelTextField.isEnabled.toggle()
        newLabelColourWell.isEnabled.toggle()
        
        if newLabelSwitch.isOn {
            nestLabelPopUpButton.alpha = 0.5

            newLabelTextField.alpha = 1

            newLabelColourWell.alpha = 1
        } else {
            nestLabelPopUpButton.alpha = 1
            
            newLabelTextField.alpha = 0.5
            
            newLabelColourWell.alpha = 0.5
            
            newLabelTextField.text = ""
            
            newLabelColourWell.selectedColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
            
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) { [self] in
                view.frame.origin.y = 0
            }
        }
    }
    
    @IBAction func reminderSwitchTapped(_ sender: Any) {
        if reminderSwitch.isOn {
            reminderDatePickerButton.isEnabled = true
            reminderDatePickerButton.alpha = 1
        } else {
            reminderDatePickerButton.isEnabled = false
            reminderDatePickerButton.alpha = 0.5
        }
    }
    
    @IBAction func datePickerCalled(_ sender: UIButton) {
        tag = sender.tag
        
        datePicker.date = Date.now
        
        let dismissTapGestureRecogniser = UITapGestureRecognizer()
        dismissTapGestureRecogniser.addTarget(self, action: #selector(tapped))
        
        blurredView.alpha = 0
        blurredView.isUserInteractionEnabled = true
        blurredView.addGestureRecognizer(dismissTapGestureRecogniser)
        blurredView.frame = view.bounds
        view.addSubview(blurredView)
        
        UIView.animate(withDuration: 0.5, delay: 0.25, options: .curveEaseInOut) { [self] in
            view.endEditing(true)
            view.frame.origin.y = 0
            
            blurredView.alpha = 1
            
            datePickerBottomAnchor.constant = view.frame.height / 2 + datePicker.frame.height / 2
            view.layoutIfNeeded()

            view.bringSubviewToFront(datePicker)
        }
    }
    
    @IBAction func save(_ sender: Any) {
        UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) { [self] in
            view.endEditing(true)
            view.frame.origin.y = 0
        }
        
        if titleTextField.text!.isEmpty {
            newGoalLabel.fadeTransition(0.5)
            newGoalLabel.text = "Enter Title!"
            
            saveButton.isEnabled.toggle()
            
            titleTextField.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newGoalLabel.fadeTransition(1)
                newGoalLabel.text = "Create a New Goal!"
        
                saveButton.isEnabled.toggle()
            })
        } else if newLabelSwitch.isOn && newLabelTextField.text!.isEmpty {
            newGoalLabel.fadeTransition(0.5)
            newGoalLabel.text = "Enter New Label Title!"
            
            saveButton.isEnabled.toggle()
            
            newLabelLabel.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newGoalLabel.fadeTransition(1)
                newGoalLabel.text = "Create a New Goal!"
                
                saveButton.isEnabled.toggle()
            })
        } else {
            if reminderSwitch.isOn {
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
                newGoalLabel.fadeTransition(0.5)
                newGoalLabel.text = "Saving..."
                
                saveButton.isEnabled.toggle()

                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                    dismiss(animated: true)
                })
            }
        }
    }
    
    @IBAction func confirm(_ sender: Any) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { [self] granted, error in
            if !granted {
                DispatchQueue.main.async { [self] in
                    newGoalLabel.fadeTransition(0.5)
                    newGoalLabel.text = "Allow Notifications!"
                    
                    saveButton.isEnabled.toggle()
                    
                    if vibrate {
                        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                        newGoalLabel.fadeTransition(1.5)
                        newGoalLabel.text = "Create a New Goal!"
                        
                        saveButton.isEnabled.toggle()
                    })
                }
            } else {
                DispatchQueue.main.async { [self] in
                    let content = UNMutableNotificationContent()
                    content.title = "Studentverse: \(titleTextField.text!)"
                    if descriptionTextView.text == "" {
                        content.body = "Hurry! Your deadline for \(selectedGoalLabel): \(titleTextField.text!) is approaching soon!"
                    } else {
                        content.body = "Hurry! Your deadline for \(selectedGoalLabel): \(titleTextField.text!) is approaching soon! Description: \(descriptionTextView.text!)"
                    }

                
                    let dateComponents = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: dateFormatter.date(from: (reminderDatePickerButton.titleLabel?.text)!)!)
                    let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
                    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                    
                    UNUserNotificationCenter.current().add(request) { [self] error in
                        DispatchQueue.main.async { [self] in
                            if error == nil {
                                alertViewBottomAnchor.constant = -view.frame.height / 4
                                
                                UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut) { [self] in
                                    view.layoutIfNeeded()
                                    
                                    blurredView.alpha = 0
                                }
                                
                                newGoalLabel.fadeTransition(0.5)
                                newGoalLabel.text = "Saving..."
                                saveButton.isEnabled.toggle()
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5, execute: { [self] in
                                    dismiss(animated: true)
                                })
                            } else {
                                newGoalLabel.fadeTransition(0.5)
                                newGoalLabel.text = "An Error Occurred! 😅"
                                saveButton.isEnabled.toggle()
                                if vibrate {
                                    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                                }
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                                    newGoalLabel.fadeTransition(1.5)
                                    newGoalLabel.text = "Create a New Goal!"
                                    saveButton.isEnabled.toggle()
                                })
                            }
                        }
                    }
                }
            }
        }
    }
    
    @IBAction func cancel(_ sender: Any) {
        alertViewBottomAnchor.constant = -view.frame.height / 4
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut) { [self] in
            view.layoutIfNeeded()
            
            blurredView.alpha = 0
        }
    }
    
    @objc func tapped() {
        datePickerBottomAnchor.constant =  -view.frame.height / 4
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut) { [self] in
            view.layoutIfNeeded()

            blurredView.alpha = 0
            blurredView.isUserInteractionEnabled = false
            
            if tag == 0 {
                targetDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
            } else {
                reminderDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
            }
        }
    }
    
    @objc func keyboardNotification(notification: NSNotification) {
        guard let info = notification.userInfo else {
            return
        }
        
        let keyboardFrame: CGRect = (info[UIResponder.keyboardFrameEndUserInfoKey] as! NSValue).cgRectValue
        
        if titleTextField.isEditing || descriptionTextView.isFirstResponder {
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) {
                self.view.frame.origin.y = -keyboardFrame.size.height / 4
            }
        } else {
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) {
                self.view.frame.origin.y = -keyboardFrame.size.height
            }
        }
    }
}
