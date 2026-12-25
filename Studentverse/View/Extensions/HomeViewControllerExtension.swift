import UIKit

extension HomeViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UICollectionViewDelegate {
    internal func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 3
    }
    
    internal func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let jumpToCollectionViewCell = collectionView.dequeueReusableCell(withReuseIdentifier: "jumpToCollectionViewCell", for: indexPath)
        jumpToCollectionViewCell.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
        jumpToCollectionViewCell.layer.cornerRadius = 30
        
        
        
        let previewImageNames = ["Target", "Note", "Calendar"]
        
        let previewImageView = UIImageView(image: UIImage(named: previewImageNames[indexPath.row]))
        previewImageView.contentMode = .scaleAspectFit
        
        jumpToCollectionViewCell.addSubview(previewImageView)
        previewImageView.translatesAutoresizingMaskIntoConstraints = false
        
        previewImageView.heightAnchor.constraint(equalToConstant: jumpToCollectionViewCell.frame.height * (7 / 24)).isActive = true
        previewImageView.widthAnchor.constraint(equalToConstant: jumpToCollectionViewCell.frame.height * (7 / 24)).isActive = true
        previewImageView.topAnchor.constraint(equalTo: jumpToCollectionViewCell.topAnchor, constant: jumpToCollectionViewCell.frame.height / 15).isActive = true
        previewImageView.leftAnchor.constraint(equalTo: jumpToCollectionViewCell.leftAnchor, constant: jumpToCollectionViewCell.frame.height / 15).isActive = true
        
        
        
        let previewTitles = ["Goals", "Notes", "Schedule"]
        
        let previewLabel = UILabel(frame: .zero)
        previewLabel.text = previewTitles[indexPath.row]
        previewLabel.textColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
        previewLabel.textAlignment = .center
        previewLabel.font = UIFont(name: "Montserrat-Bold", size: 28)
        previewLabel.adjustsFontSizeToFitWidth = true
        
        jumpToCollectionViewCell.addSubview(previewLabel)
        previewLabel.translatesAutoresizingMaskIntoConstraints = false
        
        previewLabel.heightAnchor.constraint(equalToConstant: previewImageView.frame.height / 2.7).isActive = true
        previewLabel.widthAnchor.constraint(equalToConstant: jumpToCollectionViewCell.frame.width * (59 / 120)).isActive = true
        previewLabel.centerYAnchor.constraint(equalTo: previewImageView.centerYAnchor).isActive = true
        previewLabel.leftAnchor.constraint(equalTo: previewImageView.rightAnchor, constant: jumpToCollectionViewCell.frame.width / 15).isActive = true

        return jumpToCollectionViewCell
    }
    
    internal func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: jumpToCollectionView.frame.height, height: jumpToCollectionView.frame.height)
    }
    
    internal func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return collectionView.frame.height / 10
    }
    
    internal func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        collectionView.frame.height / 10
    }
    
    internal func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        tabBarController?.selectedIndex = indexPath.row + 1
    }
}
