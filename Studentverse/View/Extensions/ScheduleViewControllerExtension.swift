import UIKit

extension ScheduleViewController: UITableViewDelegate, UITableViewDataSource {
    internal func numberOfSections(in tableView: UITableView) -> Int {
        return 2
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
        let scheduleTableViewCell = tableView.dequeueReusableCell(withIdentifier: "scheduleTableViewCell", for: indexPath)
        
        if indexPath.row == 0 {
            scheduleTableViewCell.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
            
            scheduleTableViewCell.textLabel?.textColor = .white
            scheduleTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
            scheduleTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
            
            scheduleTableViewCell.selectionStyle = .none
            
            if indexPath.section == 0 {
                scheduleTableViewCell.textLabel?.text = "Past"
            } else {
                scheduleTableViewCell.textLabel?.text = "Upcoming"
            }
        } else {
            scheduleTableViewCell.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
            scheduleTableViewCell.textLabel?.text = "Event"
            scheduleTableViewCell.textLabel?.textColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
            scheduleTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 18)
            scheduleTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
            
            scheduleTableViewCell.selectionStyle = .gray
        }
        
        return scheduleTableViewCell
    }
    
    internal func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if let eventViewController = storyboard?.instantiateViewController(withIdentifier: "EventViewController") as? EventViewController {
            present(eventViewController, animated: true)
        }
    }
}
