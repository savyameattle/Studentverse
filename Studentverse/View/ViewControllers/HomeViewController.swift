import UIKit

class HomeViewController: UIViewController {
    @IBOutlet weak var headerView: UIView!
    
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var studentverseImageView: UIImageView!
    
    @IBOutlet weak var descriptionLabel: UILabel!
    
    @IBOutlet weak var jumpToLabel: UILabel!
    
    @IBOutlet weak var jumpToCollectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        customiseElements()
        addConstraints()
    }
    
    private func customiseElements() {
        headerView.layer.cornerRadius = 45
        headerView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        
        
        
        titleLabel.font = UIFont(name: "Montserrat-Bold", size: 48)
        titleLabel.adjustsFontSizeToFitWidth = true
        
        
        
        descriptionLabel.text = "Your all-in-one solution to being organised and having a fun and successful student life!"
        descriptionLabel.font = UIFont(name: "Montserrat-SemiBold", size: 21)
        descriptionLabel.adjustsFontSizeToFitWidth = true
         
        
        
        jumpToLabel.text = "Hey there, Jump To"
        jumpToLabel.textColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        jumpToLabel.font = UIFont(name: "Montserrat-Bold", size: 24)
        jumpToLabel.adjustsFontSizeToFitWidth = true
        
        
        
        jumpToCollectionView.backgroundColor = .white
        jumpToCollectionView.dataSource = self
        jumpToCollectionView.delegate = self
    }
    
    private func addConstraints() {
        headerView.heightAnchor.constraint(equalToConstant: view.frame.height / 2).isActive = true
        headerView.widthAnchor.constraint(equalToConstant: view.frame.width).isActive = true
        headerView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        
        
        
        titleLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 18).isActive = true
        titleLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.75).isActive = true
        titleLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height / 18).isActive = true
        
        
        
        studentverseImageView.heightAnchor.constraint(equalToConstant: view.frame.height / 4.8).isActive = true
        studentverseImageView.widthAnchor.constraint(equalToConstant: view.frame.height / 4.8).isActive = true
        studentverseImageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: view.frame.height / 42).isActive = true
        
        
        
        descriptionLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 5.4).isActive = true
        descriptionLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.75).isActive = true
        descriptionLabel.topAnchor.constraint(equalTo: studentverseImageView.bottomAnchor, constant: view.frame.height / 42).isActive = true
        
        
        
        jumpToLabel.heightAnchor.constraint(equalToConstant: view.frame.height / 21).isActive = true
        jumpToLabel.widthAnchor.constraint(equalToConstant: view.frame.width * 0.85).isActive = true
        jumpToLabel.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: view.frame.height / 33).isActive = true
        
        
        
        jumpToCollectionView.heightAnchor.constraint(equalToConstant: view.frame.height * (13 / 48)).isActive = true
        jumpToCollectionView.topAnchor.constraint(equalTo: jumpToLabel.bottomAnchor, constant: view.frame.height / 33).isActive = true
        jumpToCollectionView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: view.frame.width / 12).isActive = true
        jumpToCollectionView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -view.frame.width / 12).isActive = true
    }
}
