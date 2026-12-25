import UIKit
import AVFoundation

class NewEventViewController: UIViewController {
    @IBOutlet weak var newEventLabel: UILabel!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var titleTextField: UITextField!

    @IBOutlet weak var startDateLabel: UILabel!
    @IBOutlet weak var startDatePickerButton: UIButton!
    
    @IBOutlet weak var endDateLabel: UILabel!
    @IBOutlet weak var endDatePickerButton: UIButton!
    
    @IBOutlet weak var detailsLabel: UILabel!
    @IBOutlet weak var detailsTextView: UITextView!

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
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "reloadScheduleTableView"), object: nil)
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
        newEventLabel.textColor = .white
        newEventLabel.font = UIFont(name: "Montserrat-Bold", size: 31.5)
        newEventLabel.adjustsFontSizeToFitWidth = true
      
        
     
        titleLabel.textColor = .white
        titleLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        titleLabel.adjustsFontSizeToFitWidth = true
      
        
        
        titleTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        titleTextField.font = UIFont(name: "Montserrat-Bold", size: 24)
        titleTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        titleTextField.adjustsFontSizeToFitWidth = true
        titleTextField.delegate = self
        
        
        
        startDateLabel.textColor = .white
        startDateLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        startDateLabel.adjustsFontSizeToFitWidth = true
     
        

        startDatePickerButton.setTitle(dateFormatter.string(from: Date()), for: .normal)
        startDatePickerButton.setTitleColor(.white, for: .normal)
        startDatePickerButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        startDatePickerButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 21)
        startDatePickerButton.layer.cornerRadius = saveButton.frame.height / 4
        startDatePickerButton.titleLabel?.adjustsFontSizeToFitWidth = true
        
        
        
        endDateLabel.textColor = .white
        endDateLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        endDateLabel.adjustsFontSizeToFitWidth = true
     
        

        endDatePickerButton.setTitle(dateFormatter.string(from: Date()), for: .normal)
        endDatePickerButton.setTitleColor(.white, for: .normal)
        endDatePickerButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        endDatePickerButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 21)
        endDatePickerButton.layer.cornerRadius = saveButton.frame.height / 4
        endDatePickerButton.titleLabel?.adjustsFontSizeToFitWidth = true
        
        
        
        detailsLabel.textColor = .white
        detailsLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        detailsLabel.adjustsFontSizeToFitWidth = true
        
        
        
        detailsTextView.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        detailsTextView.font = UIFont(name: "Montserrat-Bold", size: 19.5)
        detailsTextView.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        detailsTextView.isScrollEnabled = true
        detailsTextView.layer.cornerRadius = 10
        
        
        
        reminderLabel.textColor = .white
        reminderLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        reminderLabel.adjustsFontSizeToFitWidth = true
        
        
        
        reminderDatePickerButton.setTitle(dateFormatter.string(from: Date()), for: .normal)
        reminderDatePickerButton.setTitleColor(.white, for: .normal)
        reminderDatePickerButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        reminderDatePickerButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 21)
        reminderDatePickerButton.layer.cornerRadius = saveButton.frame.height / 4
        reminderDatePickerButton.titleLabel?.adjustsFontSizeToFitWidth = true
        reminderDatePickerButton.isEnabled = false
        reminderDatePickerButton.alpha = 0.5
        


        saveButton.setTitleColor(.white, for: .normal)
        saveButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        saveButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 27)
        saveButton.layer.cornerRadius = saveButton.frame.height / 4
        
        
        
        alertView.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        alertView.layer.cornerRadius = 30
        alertView.layer.shadowRadius = 15
        alertView.layer.shadowOpacity = 0.25
        
        

        alertView.addSubview(alertViewLabel)
        alertViewLabel.textColor = .white
        alertViewLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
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
        newEventLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 30).isActive = true
        newEventLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        titleLabel.topAnchor.constraint(equalTo: newEventLabel.bottomAnchor, constant: view.frame.height / 48).isActive = true
        titleLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
       
        
        
        titleTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        titleTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        startDateLabel.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: view.frame.height / 48).isActive = true
        startDateLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        startDatePickerButton.topAnchor.constraint(equalTo: startDateLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        startDatePickerButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        endDateLabel.topAnchor.constraint(equalTo: startDatePickerButton.bottomAnchor, constant: view.frame.height / 48).isActive = true
        endDateLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        endDatePickerButton.topAnchor.constraint(equalTo: endDateLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        endDatePickerButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        detailsLabel.topAnchor.constraint(equalTo: endDatePickerButton.bottomAnchor, constant: view.frame.height / 48).isActive = true
        detailsLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true

        
        
        detailsTextView.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        detailsTextView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        reminderLabel.topAnchor.constraint(equalTo: detailsTextView.bottomAnchor, constant: view.frame.height / 48).isActive = true
        reminderLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        reminderSwitch.topAnchor.constraint(equalTo: reminderLabel.topAnchor).isActive = true
        
        
        
        reminderDatePickerButton.topAnchor.constraint(equalTo: reminderLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        reminderDatePickerButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        saveButton.topAnchor.constraint(equalTo: reminderDatePickerButton.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
        alertViewBottomAnchor.isActive = true



        alertViewLabel.heightAnchor.constraint(equalToConstant: alertView.frame.height * (3.5 / 8)).isActive = true
        alertViewLabel.widthAnchor.constraint(equalToConstant: alertView.frame.width * 0.8).isActive = true
        alertViewLabel.topAnchor.constraint(equalTo: alertView.topAnchor, constant: alertView.frame.height / 10).isActive = true



        alertViewConfirmButton.heightAnchor.constraint(equalToConstant: alertView.frame.height / 4.5).isActive = true
        alertViewConfirmButton.widthAnchor.constraint(equalToConstant: alertView.frame.width * 0.35).isActive = true
        alertViewConfirmButton.topAnchor.constraint(equalTo: alertViewLabel.bottomAnchor, constant: alertView.frame.height / 10).isActive = true
        alertViewConfirmButton.leftAnchor.constraint(equalTo: alertView.leftAnchor, constant: alertView.frame.width / 10).isActive = true



        alertViewCancelButton.heightAnchor.constraint(equalToConstant: alertView.frame.height / 4.5).isActive = true
        alertViewCancelButton.widthAnchor.constraint(equalToConstant: alertView.frame.width * 0.35).isActive = true
        alertViewCancelButton.topAnchor.constraint(equalTo: alertViewLabel.bottomAnchor, constant: alertView.frame.height / 10).isActive = true
        alertViewCancelButton.rightAnchor.constraint(equalTo: alertView.rightAnchor, constant: -alertView.frame.width / 10).isActive = true
        
        
        
        datePickerBottomAnchor.isActive = true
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
        
        if sender.tag != 1 {
            datePicker.date = Date.now
        }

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
            newEventLabel.fadeTransition(0.5)
            newEventLabel.text = "Enter Title!"
            
            saveButton.isEnabled.toggle()
            
            titleTextField.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newEventLabel.fadeTransition(1)
                newEventLabel.text = "Add a New Event!"
                
                saveButton.isEnabled.toggle()
            })
        } else if dateFormatter.date(from: (startDatePickerButton.titleLabel?.text)!)!.timeIntervalSinceNow.sign == .minus {
            newEventLabel.fadeTransition(0.5)
            newEventLabel.text = "Start date must be after now!"
           
            saveButton.isEnabled.toggle()
            
            startDatePickerButton.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newEventLabel.fadeTransition(1)
                newEventLabel.text = "Add a New Event!"
                
                saveButton.isEnabled.toggle()
            })
        } else if dateFormatter.date(from: (startDatePickerButton.titleLabel?.text)!)! > dateFormatter.date(from: (endDatePickerButton.titleLabel?.text)!)! {
            newEventLabel.fadeTransition(0.5)
            newEventLabel.text = "End date must follow the start date!"
            
            saveButton.isEnabled.toggle()
            
            startDatePickerButton.shake()
            endDatePickerButton.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                newEventLabel.fadeTransition(1)
                newEventLabel.text = "Add a New Event!"
                
                saveButton.isEnabled.toggle()
            })
        } else if reminderSwitch.isOn && dateFormatter.date(from: (reminderDatePickerButton.titleLabel?.text)!)!.timeIntervalSinceNow.sign == .minus {
            newEventLabel.fadeTransition(0.5)
            newEventLabel.text = "Reminder must be set after now!"
            
            saveButton.isEnabled.toggle()
            
            reminderDatePickerButton.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newEventLabel.fadeTransition(1)
                newEventLabel.text = "Add a New Event!"
                
                saveButton.isEnabled.toggle()
            })
        } else if reminderDatePickerButton.isEnabled && dateFormatter.date(from: (reminderDatePickerButton.titleLabel?.text)!)! > dateFormatter.date(from: (endDatePickerButton.titleLabel?.text)!)! {
            newEventLabel.fadeTransition(0.5)
            newEventLabel.text = "Reminder cannot be set after end date!"
            
            saveButton.isEnabled.toggle()
            
            reminderDatePickerButton.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                newEventLabel.fadeTransition(1)
                newEventLabel.text = "Add a New Event!"
                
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
                newEventLabel.fadeTransition(0.5)
                newEventLabel.text = "Saving..."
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
                    newEventLabel.fadeTransition(0.5)
                    newEventLabel.text = "Allow Notifications!"
                    
                    saveButton.isEnabled.toggle()
                    
                    if vibrate {
                        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                        newEventLabel.fadeTransition(1.5)
                        newEventLabel.text = "Add a New Event!"
                        
                        saveButton.isEnabled.toggle()
                    })
                }
            } else {
                DispatchQueue.main.async { [self] in
                    let content = UNMutableNotificationContent()
                    content.title = "Studentverse: \(titleTextField.text!)"
                    if detailsTextView.text == "" {
                        content.body = "Hurry! Your deadline for \(titleTextField.text!) is approaching soon!"
                    } else {
                        content.body = "Hurry! Your deadline for \(titleTextField.text!) is approaching soon! Details: \(detailsTextView.text!)"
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
                                
                                newEventLabel.fadeTransition(0.5)
                                newEventLabel.text = "Saving..."
                                saveButton.isEnabled.toggle()
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5, execute: { [self] in
                                    dismiss(animated: true)
                                })
                            } else {
                                newEventLabel.fadeTransition(0.5)
                                newEventLabel.text = "An Error Occurred! 😅"
                                saveButton.isEnabled.toggle()
                                if vibrate {
                                    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                                }
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                                    newEventLabel.fadeTransition(1.5)
                                    newEventLabel.text = "Add a New Event!"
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
                startDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
                endDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
            } else if tag == 1 {
                endDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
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
        
        if detailsTextView.isFirstResponder {
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) {
                self.view.frame.origin.y = -keyboardFrame.size.height / 2
            }
        }
    }
}
