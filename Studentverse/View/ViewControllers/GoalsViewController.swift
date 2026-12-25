import UIKit

class GoalsViewController: UIViewController {
    @IBOutlet weak var goalsView: UIView!
    @IBOutlet weak var goalsLabel: UILabel!
    @IBOutlet weak var goalsDescriptionLabel: UILabel!

    @IBOutlet weak var newGoalButton: UIButton!

    @IBOutlet weak var goalsAchievedLabel: UILabel!
    @IBOutlet weak var goalsAchievedProgressView: UIProgressView!
    
    @IBOutlet weak var goalsTableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        NotificationCenter.default.addObserver(self, selector: #selector(reloadGoalsTableView(notification:)), name: NSNotification.Name(rawValue: "reloadGoalsTableView"), object: nil)
            
        customiseElements()
        addConstraints()
    }
    
    private func customiseElements() {
        goalsView.layer.cornerRadius = 45
        goalsView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]

        

        goalsLabel.textColor = .white
        goalsLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        goalsLabel.adjustsFontSizeToFitWidth = true



        goalsDescriptionLabel.textColor = .white
        goalsDescriptionLabel.font = UIFont(name: "Montserrat-SemiBold", size: 19.5)
        goalsDescriptionLabel.adjustsFontSizeToFitWidth = true
        
        
        
        newGoalButton.titleLabel?.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newGoalButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        newGoalButton.titleLabel?.adjustsFontSizeToFitWidth = true
        newGoalButton.setImage(resizeImage(image: UIImage(named: "Goals")!, targetSize: CGSize(width: newGoalButton.frame.width / 3, height: newGoalButton.frame.width / 3)), for: .normal)
        newGoalButton.tintColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newGoalButton.semanticContentAttribute = .forceRightToLeft



        goalsAchievedLabel.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        goalsAchievedLabel.font = UIFont(name: "Montserrat-Bold", size: 18)
        goalsAchievedLabel.adjustsFontSizeToFitWidth = true
        
        
        
        goalsAchievedProgressView.progressTintColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        goalsAchievedProgressView.trackTintColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        goalsAchievedProgressView.setProgress(0, animated: true)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.goalsAchievedProgressView.setProgress(0.5, animated: false)
            
            UIView.animate(withDuration: 1, delay: 0, options: [], animations: { [unowned self] in
                self.goalsAchievedProgressView.layoutIfNeeded()
            })
        }
       

        
        goalsTableView.backgroundColor = .white
        goalsTableView.layer.cornerRadius = 30
        goalsTableView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMaxXMinYCorner, .layerMinXMaxYCorner, .layerMinXMinYCorner]
        
        goalsTableView.delegate = self
        goalsTableView.dataSource = self
    }

    private func addConstraints() {
        goalsView.heightAnchor.constraint(equalToConstant: view.frame.height / 3.6).isActive = true
        goalsView.widthAnchor.constraint(equalToConstant: view.frame.width).isActive = true
        goalsView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        goalsView.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
        
        
        
        goalsLabel.heightAnchor.constraint(equalToConstant: goalsView.frame.height / 7.5).isActive = true
        goalsLabel.widthAnchor.constraint(equalToConstant: goalsView.frame.width / 3).isActive = true   
        goalsLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.frame.height / 72).isActive = true



        goalsDescriptionLabel.widthAnchor.constraint(equalToConstant: goalsView.frame.width * 0.75).isActive = true
        goalsDescriptionLabel.topAnchor.constraint(equalTo: goalsLabel.bottomAnchor).isActive = true
        goalsDescriptionLabel.bottomAnchor.constraint(equalTo: goalsView.bottomAnchor, constant: -view.frame.height / 72).isActive = true
        
        
        
        newGoalButton.heightAnchor.constraint(equalToConstant: goalsLabel.frame.height * 2).isActive = true
        newGoalButton.widthAnchor.constraint(equalToConstant: view.frame.width / 1.8).isActive = true
        newGoalButton.topAnchor.constraint(equalTo: goalsView.bottomAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        goalsAchievedLabel.heightAnchor.constraint(equalToConstant: newGoalButton.frame.height).isActive = true
        goalsAchievedLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.75).isActive = true
        goalsAchievedLabel.topAnchor.constraint(equalTo: newGoalButton.bottomAnchor, constant: view.frame.height / 54).isActive = true
        
        
        
        goalsAchievedProgressView.heightAnchor.constraint(equalToConstant: goalsAchievedLabel.frame.height * 0.48).isActive = true
        goalsAchievedProgressView.widthAnchor.constraint(equalToConstant: view.frame.width * 0.78).isActive = true
        goalsAchievedProgressView.topAnchor.constraint(equalTo: goalsAchievedLabel.bottomAnchor, constant: view.frame.height / 108).isActive = true
        
        
        
        goalsTableView.topAnchor.constraint(equalTo: goalsAchievedProgressView.bottomAnchor, constant: view.frame.height / 72).isActive = true
        goalsTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -view.frame.width / 12).isActive = true
        goalsTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 18).isActive = true
        goalsTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -view.frame.width / 18).isActive = true
    }
    
    @IBAction func createNewGoal(_ sender: Any) {
        if let newGoalViewController = storyboard?.instantiateViewController(withIdentifier: "NewGoalViewController") as? NewGoalViewController {
            present(newGoalViewController, animated: true)
        }
    }
    
    @objc func reloadGoalsTableView(notification: NSNotification) {
        goalsTableView.reloadData()
    }
}
