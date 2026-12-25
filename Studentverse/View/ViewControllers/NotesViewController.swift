import UIKit

class NotesViewController: UIViewController {
    @IBOutlet weak var notesView: UIView!
    @IBOutlet weak var notesLabel: UILabel!
    @IBOutlet weak var notesDescriptionLabel: UILabel!
    
    @IBOutlet weak var newNoteButton: UIButton!
    
    @IBOutlet weak var notesTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        
        NotificationCenter.default.addObserver(self, selector: #selector(reloadNotesTableView(notification:)), name: NSNotification.Name(rawValue: "reloadNotesTableView"), object: nil)
        
        customiseElements()
        addConstraints()
    }
    
    private func customiseElements() {
        notesView.layer.cornerRadius = 45
        notesView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        
        
        
        notesLabel.textColor = .white
        notesLabel.font = UIFont(name: "Montserrat-Bold", size: 30)
        notesLabel.adjustsFontSizeToFitWidth = true
        
        
        
        notesDescriptionLabel.textColor = .white
        notesDescriptionLabel.font = UIFont(name: "Montserrat-SemiBold", size: 19.5)
        notesDescriptionLabel.adjustsFontSizeToFitWidth = true
   
        
        
        newNoteButton.titleLabel?.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newNoteButton.titleLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
        newNoteButton.titleLabel?.adjustsFontSizeToFitWidth = true
        newNoteButton.setImage(resizeImage(image: UIImage(named: "Notes")!, targetSize: CGSize(width: newNoteButton.frame.width / 3, height: newNoteButton.frame.width / 3)), for: .normal)
        newNoteButton.tintColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        newNoteButton.semanticContentAttribute = .forceRightToLeft
        
        
        
        notesTableView.backgroundColor = .white
        notesTableView.layer.cornerRadius = 30
        notesTableView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMaxXMinYCorner, .layerMinXMaxYCorner, .layerMinXMinYCorner]
        
        notesTableView.delegate = self
        notesTableView.dataSource = self
    }
    
    private func addConstraints() {
        notesView.heightAnchor.constraint(equalToConstant: view.frame.height / 3.6).isActive = true
        notesView.widthAnchor.constraint(equalToConstant: view.frame.width).isActive = true
        notesView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        notesView.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
        
        
        
        notesLabel.heightAnchor.constraint(equalToConstant: notesView.frame.height / 7.5).isActive = true
        notesLabel.widthAnchor.constraint(equalToConstant: notesView.frame.width / 3).isActive = true
        notesLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.frame.height / 72).isActive = true
        
        
        
        notesDescriptionLabel.widthAnchor.constraint(equalToConstant: notesView.frame.width * 0.75).isActive = true
        notesDescriptionLabel.topAnchor.constraint(equalTo: notesLabel.bottomAnchor).isActive = true
        notesDescriptionLabel.bottomAnchor.constraint(equalTo: notesView.bottomAnchor, constant: -view.frame.height / 72).isActive = true
        
        
        
        newNoteButton.heightAnchor.constraint(equalToConstant: notesLabel.frame.height * 2).isActive = true
        newNoteButton.widthAnchor.constraint(equalToConstant: view.frame.width / 1.8).isActive = true
        newNoteButton.topAnchor.constraint(equalTo: notesView.bottomAnchor, constant: view.frame.width / 12).isActive = true
        
        
        
        notesTableView.topAnchor.constraint(equalTo: newNoteButton.bottomAnchor, constant: view.frame.height / 72).isActive = true
        notesTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -view.frame.width / 12).isActive = true
        notesTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 18).isActive = true
        notesTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -view.frame.width / 18).isActive = true
    }
    
    @IBAction func createNewNote(_ sender: Any) {
        if let newNoteViewController = storyboard?.instantiateViewController(withIdentifier: "NewNoteViewController") as? NewNoteViewController {
            present(newNoteViewController, animated: true)
        }
    }
    
    @objc func reloadNotesTableView(notification: NSNotification) {
        notesTableView.reloadData()
    }
}
