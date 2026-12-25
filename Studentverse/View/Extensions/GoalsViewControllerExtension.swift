import UIKit

extension GoalsViewController: UITableViewDelegate, UITableViewDataSource {
    internal func numberOfSections(in tableView: UITableView) -> Int {
        return 5
    }
    
    internal func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return tableView.frame.height / 18
    }
    
    internal func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    internal func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return view.frame.height / 21
    }
  
    internal func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let goalsTableViewCell = tableView.dequeueReusableCell(withIdentifier: "goalsTableViewCell", for: indexPath) as! GoalsTableViewCell
        
        if indexPath.row == 0 {
            goalsTableViewCell.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
            
            goalsTableViewCell.textLabel?.text = "Goals"
            goalsTableViewCell.textLabel?.textColor = .white
            goalsTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
            goalsTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
            
            goalsTableViewCell.selectionStyle = .none
            
            goalsTableViewCell.labelColourView.isHidden = false
        } else {
            goalsTableViewCell.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
            goalsTableViewCell.textLabel?.text = "Goal"
            goalsTableViewCell.textLabel?.textColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
            goalsTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 18)
            goalsTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
            
            goalsTableViewCell.selectionStyle = .gray
        }
        
        return goalsTableViewCell
    }
    
    internal func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if let goalViewController = storyboard?.instantiateViewController(withIdentifier: "GoalViewController") as? GoalViewController {
            present(goalViewController, animated: true)
        }
    }
}
