import UIKit
import AVFoundation

class NewNoteViewController: UIViewController {
    @IBOutlet weak var newNoteLabel: UILabel!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var titleTextField: UITextField!
    
    @IBOutlet weak var contentLabel: UILabel!
    @IBOutlet weak var contentTextView: UITextView!
    
    @IBOutlet weak var nestLabel: UILabel!
    @IBOutlet weak var nestLabelPopUpButton: UIButton!
    @IBOutlet weak var newLabelLabel: UILabel!
    @IBOutlet weak var newLabelSwitch: UISwitch!
    @IBOutlet weak var newLabelTextField: UITextField!
    private let containerView = UIView()
    private let newLabelColourWell = UIColorWell()
    
    @IBOutlet weak var saveButton: UIButton!
    
    
 
    private var selectedNoteLabel = "General"
    #warning("Later change data type to NoteLabel - selectedNOte: NoteLabel = noteLabels[0]")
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
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "reloadNotesTableView"), object: nil)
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
        newNoteLabel.textColor = .white
        newNoteLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        newNoteLabel.adjustsFontSizeToFitWidth = true
      
        
        
        titleLabel.textColor = .white
        titleLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        titleLabel.adjustsFontSizeToFitWidth = true
        
        
        
        titleTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        titleTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        titleTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        titleTextField.adjustsFontSizeToFitWidth = true
        titleTextField.delegate = self
        
        
        
        contentLabel.textColor = .white
        contentLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        contentLabel.adjustsFontSizeToFitWidth = true
        
        
        
        contentTextView.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        contentTextView.font = UIFont(name: "Montserrat-Bold", size: 18)
        contentTextView.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        contentTextView.isScrollEnabled = true
        contentTextView.layer.cornerRadius = 10
        
        
        
        nestLabel.textColor = .white
        nestLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        nestLabel.adjustsFontSizeToFitWidth = true
        
        
        
        let nestLabelPopUpButtonClosure = {(action: UIAction) in
            self.selectedNoteLabel = action.title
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
            UIAction(title: "Class Notes", handler: nestLabelPopUpButtonClosure)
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
        
        
        
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        saveButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        saveButton.layer.cornerRadius = saveButton.frame.height / 4
    }
    
    private func addConstraints() {
        newNoteLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 30).isActive = true
        newNoteLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        titleLabel.topAnchor.constraint(equalTo: newNoteLabel.bottomAnchor, constant: view.frame.height / 48).isActive = true
        titleLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
       
        
        
        titleTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        titleTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        contentLabel.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: view.frame.height / 48).isActive = true
        contentLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        contentTextView.topAnchor.constraint(equalTo: contentLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        contentTextView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        nestLabel.topAnchor.constraint(equalTo: contentTextView.bottomAnchor, constant: view.frame.height / 48).isActive = true
        nestLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        nestLabelPopUpButton.topAnchor.constraint(equalTo: nestLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        nestLabelPopUpButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newLabelLabel.topAnchor.constraint(equalTo: nestLabelPopUpButton.bottomAnchor, constant: view.frame.height / 72).isActive = true
        newLabelLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newLabelSwitch.topAnchor.constraint(equalTo: newLabelLabel.topAnchor).isActive = true
        
        
        
        newLabelTextField.topAnchor.constraint(equalTo: newLabelLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        newLabelTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        saveButton.topAnchor.constraint(equalTo: newLabelTextField.bottomAnchor, constant: view.frame.height / 30).isActive = true
    }
    
    @IBAction func newLabelSwitchTapped(_ sender: Any) {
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
    
    @IBAction func save(_ sender: Any) {
        UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseIn) { [self] in
            view.endEditing(true)
            view.frame.origin.y = 0
        }
        
        if titleTextField.text!.isEmpty {
            newNoteLabel.fadeTransition(0.5)
            newNoteLabel.text = "Enter Title!"
            
            saveButton.isEnabled.toggle()
            
            titleTextField.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newNoteLabel.fadeTransition(1)
                newNoteLabel.text = "Create a New Note!"
                
                saveButton.isEnabled.toggle()
            })
        } else if contentTextView.text == "" {
            newNoteLabel.fadeTransition(0.5)
            newNoteLabel.text = "Enter Description!"
            
            saveButton.isEnabled.toggle()
            
            contentTextView.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newNoteLabel.fadeTransition(1)
                newNoteLabel.text = "Create a New Note!"
                
                saveButton.isEnabled.toggle()
            })
        } else if newLabelSwitch.isOn && newLabelTextField.text!.isEmpty {
            newNoteLabel.fadeTransition(0.5)
            newNoteLabel.text = "Enter New Label Title!"
            
            saveButton.isEnabled.toggle()
            
            newLabelLabel.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                newNoteLabel.fadeTransition(1)
                newNoteLabel.text = "Create a New Note!"
                
                saveButton.isEnabled.toggle()
            })
        } else {
            newNoteLabel.fadeTransition(0.5)
            newNoteLabel.text = "Saving..."
            
            saveButton.isEnabled.toggle()

            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                dismiss(animated: true)
            })
        }
    }
    
    @objc func keyboardNotification(notification: NSNotification) {
        guard let info = notification.userInfo else {
            return
        }
        
        let keyboardFrame: CGRect = (info[UIResponder.keyboardFrameEndUserInfoKey] as! NSValue).cgRectValue
        
        if titleTextField.isEditing || contentTextView.isFirstResponder {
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
