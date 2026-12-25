import UIKit

class ScheduleViewController: UIViewController {
    @IBOutlet weak var scheduleView: UIView!
    @IBOutlet weak var scheduleLabel: UILabel!
    @IBOutlet weak var scheduleDescriptionLabel: UILabel!
    
    @IBOutlet weak var todaysDateLabel: UILabel!
    
    @IBOutlet weak var newEventButton: UIButton!
    
    @IBOutlet weak var eventsTableView: UITableView!
    
    
    
    private let todayDateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = .current
        dateFormatter.locale = .current
        dateFormatter.dateFormat = "EEEE, MMM d, yyyy"
        return dateFormatter
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        
        NotificationCenter.default.addObserver(self, selector: #selector(reloadScheduleTableView(notification:)), name: NSNotification.Name(rawValue: "reloadScheduleTableView"), object: nil)
     
        customiseElements()
        addConstraints()
    }
    
    private func customiseElements() {
        scheduleView.layer.cornerRadius = 45
        scheduleView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]



        scheduleLabel.textColor = .white
        scheduleLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        scheduleLabel.adjustsFontSizeToFitWidth = true



        scheduleDescriptionLabel.textColor = .white
        scheduleDescriptionLabel.font = UIFont(name: "Montserrat-SemiBold", size: 19.5)
        scheduleDescriptionLabel.adjustsFontSizeToFitWidth = true
        
        
        
        todaysDateLabel.text = "Today: \(todayDateFormatter.string(from: Date()))"
        todaysDateLabel.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        todaysDateLabel.font = UIFont(name: "Montserrat-Bold", size: 21)
        todaysDateLabel.adjustsFontSizeToFitWidth = true
        
        
        
        newEventButton.titleLabel?.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newEventButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        newEventButton.titleLabel?.adjustsFontSizeToFitWidth = true
        newEventButton.setImage(resizeImage(image: UIImage(named: "Event")!, targetSize: CGSize(width: newEventButton.frame.width / 3, height: newEventButton.frame.width / 3)), for: .normal)
        newEventButton.tintColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newEventButton.semanticContentAttribute = .forceRightToLeft
       


        eventsTableView.backgroundColor = .white
        eventsTableView.layer.cornerRadius = 30
        eventsTableView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMaxXMinYCorner, .layerMinXMaxYCorner, .layerMinXMinYCorner]

        eventsTableView.delegate = self
        eventsTableView.dataSource = self
    }
    
    private func addConstraints() {
        scheduleView.heightAnchor.constraint(equalToConstant: view.frame.height / 3.6).isActive = true
        scheduleView.widthAnchor.constraint(equalToConstant: view.frame.width).isActive = true
        scheduleView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        scheduleView.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
        
        
        
        scheduleLabel.heightAnchor.constraint(equalToConstant: scheduleView.frame.height / 7.5).isActive = true
        scheduleLabel.widthAnchor.constraint(equalToConstant: scheduleView.frame.width / 3).isActive = true
        scheduleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.frame.height / 72).isActive = true
        
        
        
        scheduleDescriptionLabel.widthAnchor.constraint(equalToConstant: scheduleView.frame.width * 0.75).isActive = true
        scheduleDescriptionLabel.topAnchor.constraint(equalTo: scheduleLabel.bottomAnchor).isActive = true
        scheduleDescriptionLabel.bottomAnchor.constraint(equalTo: scheduleView.bottomAnchor, constant: -view.frame.height / 72).isActive = true
        
        
        
        todaysDateLabel.heightAnchor.constraint(equalToConstant: scheduleLabel.frame.height * 2.1).isActive = true
        todaysDateLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.75).isActive = true
        todaysDateLabel.topAnchor.constraint(equalTo: scheduleView.bottomAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        newEventButton.heightAnchor.constraint(equalToConstant: scheduleLabel.frame.height * 2).isActive = true
        newEventButton.widthAnchor.constraint(equalToConstant: view.frame.width / 1.8).isActive = true
        newEventButton.topAnchor.constraint(equalTo: todaysDateLabel.bottomAnchor, constant: view.frame.width / 24).isActive = true
        
        
        
        eventsTableView.topAnchor.constraint(equalTo: newEventButton.bottomAnchor, constant: view.frame.height / 72).isActive = true
        eventsTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -view.frame.width / 12).isActive = true
        eventsTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 18).isActive = true
        eventsTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -view.frame.width / 18).isActive = true
    }
    
    @IBAction func createNewEvent(_ sender: Any) {
        if let newEventViewController = storyboard?.instantiateViewController(withIdentifier: "NewEventViewController") as? NewEventViewController {
            present(newEventViewController, animated: true)
        }
    }
    
    @objc func reloadScheduleTableView(notification: NSNotification) {
        eventsTableView.reloadData()
    }
}
