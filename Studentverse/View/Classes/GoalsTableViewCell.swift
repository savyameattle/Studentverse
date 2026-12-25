import UIKit

class GoalsTableViewCell: UITableViewCell {
    let labelColourView = UIView()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        labelColourView.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
        labelColourView.layer.borderWidth = 2
        labelColourView.layer.borderColor = UIColor.cyan.cgColor
        labelColourView.layer.cornerRadius = 5
        labelColourView.translatesAutoresizingMaskIntoConstraints = false
        
        self.addSubview(labelColourView)
        labelColourView.heightAnchor.constraint(equalToConstant: self.frame.height * 0.66).isActive = true
        labelColourView.widthAnchor.constraint(equalToConstant: self.frame.height * 0.66).isActive = true
        labelColourView.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        labelColourView.rightAnchor.constraint(equalTo: self.rightAnchor, constant: -self.frame.width / 15).isActive = true
        
        labelColourView.isHidden = true
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
      
        labelColourView.isHidden = true
    }
}
