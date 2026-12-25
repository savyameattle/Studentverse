import UIKit
import AVFoundation

class EventViewController: UIViewController {
   @IBOutlet weak var eventLabel: UILabel!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var titleTextField: UITextField!

    @IBOutlet weak var startDateLabel: UILabel!
    @IBOutlet weak var startDatePickerButton: UIButton!
    
    @IBOutlet weak var endDateLabel: UILabel!
    @IBOutlet weak var endDatePickerButton: UIButton!
    
    @IBOutlet weak var detailsLabel: UILabel!
    @IBOutlet weak var detailsTextView: UITextView!
    
    @IBOutlet weak var deleteButton: UIButton!
    
    @IBOutlet weak var saveButton: UIButton!
    
    @IBOutlet weak var datePicker: UIDatePicker!
    
    private let blurredView = UIVisualEffectView(effect: UIBlurEffect(style: .light))
    
    
    
    @IBOutlet weak var datePickerBottomAnchor: NSLayoutConstraint!
    
    
    
    private var tag = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        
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
        eventLabel.textColor = .white
        eventLabel.font = UIFont(name: "Montserrat-Bold", size: 31.5)
        eventLabel.adjustsFontSizeToFitWidth = true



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

        
        
        deleteButton.setTitleColor(.white, for: .normal)
        deleteButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        deleteButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 27)
        deleteButton.layer.cornerRadius = saveButton.frame.height / 4

        

        saveButton.setTitleColor(.white, for: .normal)
        saveButton.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        saveButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 27)
        saveButton.layer.cornerRadius = saveButton.frame.height / 4
    }

    private func addConstraints() {
        eventLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 30).isActive = true
        eventLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true



        titleLabel.topAnchor.constraint(equalTo: eventLabel.bottomAnchor, constant: view.frame.height / 48).isActive = true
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

        
        
        deleteButton.topAnchor.constraint(equalTo: detailsTextView.bottomAnchor, constant: view.frame.height / 30).isActive = true



        saveButton.topAnchor.constraint(equalTo: detailsTextView.bottomAnchor, constant: view.frame.height / 30).isActive = true



        datePickerBottomAnchor.isActive = true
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

    @IBAction func deleteEvent(_ sender: Any) {
        if deleteButton.titleLabel?.text == "Confirm" {
            eventLabel.fadeTransition(0.25)
            eventLabel.text = "Deleting..."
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
            saveButton.setTitle("Save!", for: .normal)
            
            deleteButton.setTitle("Delete", for: .normal)
        } else if titleTextField.text!.isEmpty {
            eventLabel.fadeTransition(0.5)
            eventLabel.text = "Enter Title!"

            saveButton.isEnabled.toggle()

            titleTextField.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                eventLabel.fadeTransition(1)
                eventLabel.text = "Add a New Event!"

                saveButton.isEnabled.toggle()
            })
        } else if dateFormatter.date(from: (startDatePickerButton.titleLabel?.text)!)!.timeIntervalSinceNow.sign == .minus {
            eventLabel.fadeTransition(0.5)
            eventLabel.text = "Start date must be after now!"

            saveButton.isEnabled.toggle()

            startDatePickerButton.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                eventLabel.fadeTransition(1)
                eventLabel.text = "Add a New Event!"

                saveButton.isEnabled.toggle()
            })
        } else if dateFormatter.date(from: (startDatePickerButton.titleLabel?.text)!)! > dateFormatter.date(from: (endDatePickerButton.titleLabel?.text)!)! {
            eventLabel.fadeTransition(0.5)
            eventLabel.text = "End date must follow the start date!"

            saveButton.isEnabled.toggle()

            startDatePickerButton.shake()
            endDatePickerButton.shake()
            if vibrate {
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: { [self] in
                eventLabel.fadeTransition(1)
                eventLabel.text = "Add a New Event!"

                saveButton.isEnabled.toggle()
            })
        } else {
            eventLabel.fadeTransition(0.5)
            eventLabel.text = "Saving..."
            saveButton.isEnabled.toggle()

            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [self] in
                dismiss(animated: true)
            })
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
            } else {
                endDatePickerButton.setTitle(dateFormatter.string(from: datePicker.date), for: .normal)
            }
        }
    }
}
