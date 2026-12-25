import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let _ = (scene as? UIWindowScene) else { return }
    }
    
    func changeRootViewController(identifier: String) {
        guard let window = self.window else {
            return
        }

        window.rootViewController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: identifier)
        
        if identifier == "LogInViewController" {
            UIView.transition(with: window, duration: 0.75, options: [.transitionCrossDissolve], animations: nil)
        } else {
            UIView.transition(with: window, duration: 0.5, options: [.transitionFlipFromLeft], animations: nil)
        }
       
    }
    
    func sceneDidDisconnect(_ scene: UIScene) {}

    func sceneDidBecomeActive(_ scene: UIScene) {}

    func sceneWillResignActive(_ scene: UIScene) {}

    func sceneWillEnterForeground(_ scene: UIScene) {}

    func sceneDidEnterBackground(_ scene: UIScene) {}
}
