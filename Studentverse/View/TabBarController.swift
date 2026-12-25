import UIKit

class TabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tabBar.shadowImage = UIImage()
        tabBar.backgroundImage = UIImage()
        
        customiseTabBar()
    }
    
    private func customiseTabBar() {
        let images = ["Home", "Goals", "Notes", "Schedule", "Settings"]
        
        guard let items = tabBar.items else {
            return
        }
        
        for i in 1...items.count {
            items[i - 1].image = resizeImage(image: UIImage(named: images[i - 1])!, targetSize: CGSize(width: view.frame.width / 10, height: view.frame.width / 10))
            items[i - 1].selectedImage = resizeImage(image: UIImage(named: "\(images[i - 1])-Selected")!, targetSize: CGSize(width: view.frame.width / 10, height: view.frame.width / 10))
        }
    }
}
