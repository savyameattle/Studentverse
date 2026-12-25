import UIKit
import AVFoundation

class GoalViewController: UIViewController {
    @IBOutlet weak var goalLabel: UILabel!
    
    @IBOutlet weak var goalTitleLabel: UILabel!
    @IBOutlet weak var goalTitleTextField: UITextField!
    
    @IBOutlet weak var goalDescriptionLabel: UILabel!
    @IBOutlet weak var goalDescriptionTextView: UITextView!
    
    @IBOutlet weak var targetLabel: UILabel!
    @IBOutlet weak var targetDatePickerButton: UIButton!
    
    @IBOutlet weak var nestLabel: UILabel!
    @IBOutlet weak var nestLabelPopUpButton: UIButton!
    @IBOutlet weak var newLabelLabel: UILabel!
    @IBOutlet weak var newLabelSwitch: UISwitch!
    @IBOutlet weak var newLabelTextField: UITextField!
    private let containerView = UIView()
    private let newLabelColourWell = UIColorWell()
    
    @IBOutlet weak var changeStatusButton: UIButton!
    
    @IBOutlet weak var deleteButton: UIButton!
    
    @IBOutlet weak var saveButton: UIButton!
    
    @IBOutlet weak var datePicker: UIDatePicker!
    
    private let blurredView = UIVisualEffectView(effect: UIBlurEffect(style: .light))
    
    
    
    @IBOutlet weak var datePickerBottomAnchor: NSLayoutConstraint!

    
    
    var goalLabelTitle = ""
    
    var goalTitle = ""
    
    var goalDescription = ""
    
    var targetTime = Date.now
 
    var newLabel = false
    
    var selectedGoalLabel: String = ""
    
    var status = false
    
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
//        goalLabel.text = GoalViewController.goalLabelTitle
        goalLabel.textColor = .white
        goalLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        goalLabel.adjustsFontSizeToFitWidth = true
      
        
     
        goalTitleLabel.textColor = .white
        goalTitleLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        goalTitleLabel.adjustsFontSizeToFitWidth = true
      
        
        
//        goalTitleTextField.text =  GoalViewController.goalTitle
        goalTitleTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        goalTitleTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        goalTitleTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        goalTitleTextField.adjustsFontSizeToFitWidth = true
        goalTitleTextField.delegate = self
        
        
        
        goalDescriptionLabel.textColor = .white
        goalDescriptionLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        goalDescriptionLabel.adjustsFontSizeToFitWidth = true
        
        
        
//        goalDescriptionTextView.text = GoalViewController.goalDescription
        goalDescriptionTextView.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        goalDescriptionTextView.font = UIFont(name: "Montserrat-Bold", size: 18)
        goalDescriptionTextView.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        goalDescriptionTextView.isScrollEnabled = true
        goalDescriptionTextView.layer.cornerRadius = 10
        
        
        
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
        
        newLabelTextField.addSubview(containerView)
        
        
        
        newLabelColourWell.selectedColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newLabelColourWell.title = "Select Colour for New Label"
        newLabelColourWell.supportsAlpha = true
        newLabelColourWell.isEnabled = false
        newLabelColourWell.alpha = 0.5
        
        containerView.addSubview(newLabelColourWell)
        newLabelColourWell.center = containerView.center
        newLabelColourWell.center.x = 12.5
        
        
        
        if newLabel == true {
            newLabelSwitch.isOn = true
            
            newLabelTextField.text = selectedGoalLabel
            
            nestLabelPopUpButton.isEnabled.toggle()
            newLabelTextField.isEnabled.toggle()
            newLabelColourWell.isEnabled.toggle()
            
            if newLabelSwitch.isOn {
                nestLabelPopUpButton.alpha = 0.5

                newLabelTextField.alpha = 1

                newLabelColourWell.alpha = 1
            }
        }
        
        if status == false {
            changeStatusButton.setTitle("Mark as Done", for: .normal)
        } else {
            changeStatusButton.setTitle("Mark as Not Done", for: .normal)
        }
        changeStatusButton.setTitleColor(.white, for: .normal)
        changeStatusButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        changeStatusButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 17.5)
        changeStatusButton.titleLabel?.adjustsFontSizeToFitWidth = true
        changeStatusButton.layer.cornerRadius = saveButton.frame.height / 4
        
        
        
        deleteButton.setTitleColor(.white, for: .normal)
        deleteButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        deleteButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 21)
        deleteButton.layer.cornerRadius = saveButton.frame.height / 4
        
        
        
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        saveButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        saveButton.layer.cornerRadius = saveButton.frame.height / 4
    }
    
    private func addConstraints() {
        goalLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 30).isActive = true
        goalLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        goalTitleLabel.topAnchor.constraint(equalTo: goalLabel.bottomAnchor, constant: view.frame.height / 48).isActive = true
        goalTitleLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
       
        
        
        goalTitleTextField.topAnchor.constraint(equalTo: goalTitleLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        goalTitleTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        goalDescriptionLabel.topAnchor.constraint(equalTo: goalTitleTextField.bottomAnchor, constant: view.frame.height / 48).isActive = true
        goalDescriptionLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        goalDescriptionTextView.topAnchor.constraint(equalTo: goalDescriptionLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        goalDescriptionTextView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        targetLabel.topAnchor.constraint(equalTo: goalDescriptionTextView.bottomAnchor, constant: view.frame.height / 48).isActive = true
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
        
        
        
        changeStatusButton.topAnchor.constraint(equalTo: newLabelTextField.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
        deleteButton.topAnchor.constraint(equalTo: newLabelTextField.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
        saveButton.topAnchor.constraint(equalTo: deleteButton.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
        datePickerBottomAnchor.isActive = true
    }
    
    @IBAction func newLabelSwitchTapped(_ sender: Any?) {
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
    
    @IBAction func datePickerCalled(_ sender: UIButton) {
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
    
    @IBAction func changeStatus(_ sender: Any) {
        status.toggle()
        
        let layer = CAEmitterLayer()
        layer.emitterPosition = CGPoint(x: view.center.x, y: -100)
        
        let colors: [UIColor] = [.systemRed, .systemBlue, .systemOrange, .systemGreen, .systemPurple, .systemYellow]
        
        let images = ["RectangleConfetti", "CircleConfetti"]
        
        var cells: [CAEmitterCell] = []
        
        for color in colors {
            let cell = CAEmitterCell()
            cell.scale = 0.01
            cell.emissionRange = .pi * 2
            cell.lifetime = 5
            cell.birthRate = 200
            cell.velocity = 300
            cell.color = color.cgColor
            cell.spin = 5
            cell.scaleRange = 0.02
            cell.contents = UIImage(named: images.randomElement()!)!.cgImage
            cells += [cell]
        }
            
        layer.emitterCells = cells
        
        if status != false {
            if confettiEnabled {
                view.layer.addSublayer(layer)
                
                changeStatusButton.isEnabled = false
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.75, execute: {
                    layer.birthRate = 0
                    self.changeStatusButton.isEnabled = true
                })
            }
            
            goalLabel.text = "Goal (Done!)"
            
            changeStatusButton.setTitle("Mark as Not Done", for: .normal)
        } else {
            layer.birthRate = 0
            
            goalLabel.text = "Goal"
            
            changeStatusButton.setTitle("Mark as Done", for: .normal)
        }
    }
    
    @IBAction func deleteGoal(_ sender: Any) {
        if deleteButton.titleLabel?.text == "Confirm" {
            goalLabel.fadeTransition(0.25)
            goalLabel.text = "Deleting..."
            saveButton.isEnabled.toggle()

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: { [self] in
                dismiss(animated: true)
            })
        } else {
            deleteButton.setTitle("Confirm", for: .normal)
            
            saveButton.setTitle("Cancel", for: .normal)
        }
    }
    
    @IBAction func save(_ sender: Any) {
        if saveButton.titleLabel?.text == "Cancel" {
            saveButton.setTitle("Save", for: .normal)
            
            deleteButton.setTitle("Delete", for: .normal)
        } else {
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) { [self] in
                view.endEditing(true)
                view.frame.origin.y = 0
            }
            
            if goalTitleTextField.text!.isEmpty {
                goalLabel.fadeTransition(0.5)
                goalLabel.text = "Enter Title!"
                saveButton.isEnabled.toggle()
                goalTitleTextField.shake()
                if vibrate {
                    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                }
              
                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                    goalLabel.fadeTransition(1)
                    goalLabel.text = "Create a New Goal!"
                    saveButton.isEnabled.toggle()
                })
            } else if newLabelSwitch.isOn && newLabelTextField.text!.isEmpty {
                goalLabel.fadeTransition(0.5)
                goalLabel.text = "Enter New Label Title!"
                saveButton.isEnabled.toggle()
                newLabelLabel.shake()
                if vibrate {
                    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                    goalLabel.fadeTransition(1)
                    goalLabel.text = "Create a New Goal!"
                    saveButton.isEnabled.toggle()
                })
            } else {
                goalLabel.fadeTransition(0.5)
                goalLabel.text = "Saving..."
                saveButton.isEnabled.toggle()

                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                dismiss(animated: true)
                })
            }
        }
    }
    
    @objc func tapped() {
        datePickerBottomAnchor.constant =  -view.frame.height / 4
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut) { [self] in
            view.layoutIfNeeded()

            blurredView.alpha = 0
            blurredView.isUserInteractionEnabled = false
            
            targetDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
        }
    }
    
    @objc func keyboardNotification(notification: NSNotification) {
        guard let info = notification.userInfo else {
            return
        }
        
        let keyboardFrame: CGRect = (info[UIResponder.keyboardFrameEndUserInfoKey] as! NSValue).cgRectValue
        
        if newLabelTextField.isEditing {
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) {
                self.view.frame.origin.y = -keyboardFrame.size.height
            }
        }
    }
}
