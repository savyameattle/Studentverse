import UIKit
import AVFoundation

class NoteViewController: UIViewController {
    @IBOutlet weak var noteLabel: UILabel!
    
    @IBOutlet weak var noteTitleLabel: UILabel!
    @IBOutlet weak var noteTitleTextField: UITextField!
    
    @IBOutlet weak var noteContentLabel: UILabel!
    @IBOutlet weak var noteContentTextView: UITextView!
    
    @IBOutlet weak var nestLabel: UILabel!
    @IBOutlet weak var nestLabelPopUpButton: UIButton!
    @IBOutlet weak var newLabelLabel: UILabel!
    @IBOutlet weak var newLabelSwitch: UISwitch!
    @IBOutlet weak var newLabelTextField: UITextField!
    private let containerView = UIView()
    private let newLabelColourWell = UIColorWell()
    
    @IBOutlet weak var deleteButton: UIButton!
    
    @IBOutlet weak var saveButton: UIButton!
    

    
    static var noteLabelTitle = ""
    
    static var noteTitle = ""
    
    static var noteContent = ""
    
    static var newLabel = false
    
    static var selectedNoteLabel = ""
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
        //        noteLabel.text = noteViewController.goalLabelTitle
        noteLabel.textColor = .white
        noteLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        noteLabel.adjustsFontSizeToFitWidth = true
      
        
        
        noteTitleLabel.textColor = .white
        noteTitleLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        noteTitleLabel.adjustsFontSizeToFitWidth = true
        
        
        
        //        noteTitleTextField.text =  NoteViewController.goalTitle
        noteTitleTextField.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        noteTitleTextField.font = UIFont(name: "Montserrat-Bold", size: 22)
        noteTitleTextField.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        noteTitleTextField.adjustsFontSizeToFitWidth = true
        noteTitleTextField.delegate = self
        
        
        
        noteContentLabel.textColor = .white
        noteContentLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        noteContentLabel.adjustsFontSizeToFitWidth = true
        
        
        
        //        noteDescriptionTextView.text =  NoteViewController.goalDescription
        noteContentTextView.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        noteContentTextView.font = UIFont(name: "Montserrat-Bold", size: 18)
        noteContentTextView.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        noteContentTextView.isScrollEnabled = true
        noteContentTextView.layer.cornerRadius = 10
        
        
        
        nestLabel.textColor = .white
        nestLabel.font = UIFont(name: "Montserrat-Bold", size: 22)
        nestLabel.adjustsFontSizeToFitWidth = true
        
        
        
        let nestLabelPopUpButtonClosure = {(action: UIAction) in
            NoteViewController.selectedNoteLabel = action.title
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
        
        
        
        if NoteViewController.newLabel == true {
            newLabelSwitch.isOn = true
            
            newLabelTextField.text = NoteViewController.selectedNoteLabel
            
            nestLabelPopUpButton.isEnabled.toggle()
            newLabelTextField.isEnabled.toggle()
            newLabelColourWell.isEnabled.toggle()
            
            if newLabelSwitch.isOn {
                nestLabelPopUpButton.alpha = 0.5

                newLabelTextField.alpha = 1

                newLabelColourWell.alpha = 1
            }
        }
        
        
        
        deleteButton.setTitleColor(.white, for: .normal)
        deleteButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        deleteButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        deleteButton.layer.cornerRadius = saveButton.frame.height / 4
        
        
        
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        saveButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        saveButton.layer.cornerRadius = saveButton.frame.height / 4
    }
    
    private func addConstraints() {
        noteLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 30).isActive = true
        noteLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        noteTitleLabel.topAnchor.constraint(equalTo: noteLabel.bottomAnchor, constant: view.frame.height / 48).isActive = true
        noteTitleLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
       
        
        
        noteTitleTextField.topAnchor.constraint(equalTo: noteTitleLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        noteTitleTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        noteContentLabel.topAnchor.constraint(equalTo: noteTitleTextField.bottomAnchor, constant: view.frame.height / 48).isActive = true
        noteContentLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        noteContentTextView.topAnchor.constraint(equalTo: noteContentLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        noteContentTextView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        nestLabel.topAnchor.constraint(equalTo: noteContentTextView.bottomAnchor, constant: view.frame.height / 48).isActive = true
        nestLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        nestLabelPopUpButton.topAnchor.constraint(equalTo: nestLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        nestLabelPopUpButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newLabelLabel.topAnchor.constraint(equalTo: nestLabelPopUpButton.bottomAnchor, constant: view.frame.height / 72).isActive = true
        newLabelLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newLabelSwitch.topAnchor.constraint(equalTo: newLabelLabel.topAnchor).isActive = true
        
        
        
        newLabelTextField.topAnchor.constraint(equalTo: newLabelLabel.bottomAnchor, constant: view.frame.height / 72).isActive = true
        newLabelTextField.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        deleteButton.topAnchor.constraint(equalTo: newLabelTextField.bottomAnchor, constant: view.frame.height / 30).isActive = true
        
        
        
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
    
    @IBAction func deleteNote(_ sender: Any) {
        if deleteButton.titleLabel?.text == "Confirm" {
            noteLabel.fadeTransition(0.25)
            noteLabel.text = "Deleting..."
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
            
            if noteTitleTextField.text!.isEmpty {
                noteLabel.fadeTransition(0.5)
                noteLabel.text = "Enter Title!"
                saveButton.isEnabled.toggle()
                noteTitleTextField.shake()
                if vibrate {
                    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                    noteLabel.fadeTransition(1)
                    noteLabel.text = "Create a New Note!"
                    saveButton.isEnabled.toggle()
                })
            } else if newLabelSwitch.isOn && newLabelTextField.text!.isEmpty {
                noteLabel.fadeTransition(0.5)
                noteLabel.text = "Enter New Label Title!"
                saveButton.isEnabled.toggle()
                newLabelLabel.shake()
                if vibrate {
                    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                    noteLabel.fadeTransition(1)
                    noteLabel.text = "Create a New Note!"
                    saveButton.isEnabled.toggle()
                })
            } else {
                noteLabel.fadeTransition(0.5)
                noteLabel.text = "Saving..."
                saveButton.isEnabled.toggle()

                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                    dismiss(animated: true)
                })
            }
        }
    }
    
    @objc func keyboardNotification(notification: NSNotification) {
        guard let info = notification.userInfo else {
            return
        }
        
        let keyboardFrame: CGRect = (info[UIResponder.keyboardFrameEndUserInfoKey] as! NSValue).cgRectValue
        
        if noteTitleTextField.isEditing || noteContentTextView.isFirstResponder {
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
