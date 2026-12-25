import UIKit

extension NotesViewController: UITableViewDelegate, UITableViewDataSource {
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
        let notesTableViewCell = tableView.dequeueReusableCell(withIdentifier: "notesTableViewCell", for: indexPath) as! NotesTableViewCell

        if indexPath.row == 0 {
            notesTableViewCell.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.1725490196, blue: 0.2431372549, alpha: 1)
            
            notesTableViewCell.textLabel?.text = "Notes"
            notesTableViewCell.textLabel?.textColor = .white
            notesTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 24)
            notesTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
            
            notesTableViewCell.selectionStyle = .none
            
            notesTableViewCell.labelColourView.isHidden = false
        } else {
            notesTableViewCell.backgroundColor = #colorLiteral(red: 1, green: 0.8941176471, blue: 0.9411764706, alpha: 1)
            notesTableViewCell.textLabel?.text = "Note"
            notesTableViewCell.textLabel?.textColor = #colorLiteral(red: 0.2802458704, green: 0.2458382249, blue: 0.588996768, alpha: 1)
            notesTableViewCell.textLabel?.font = UIFont(name: "Montserrat-Bold", size: 18)
            notesTableViewCell.textLabel?.adjustsFontSizeToFitWidth = true
            
            notesTableViewCell.selectionStyle = .gray
        }

        return notesTableViewCell
    }
    
    internal func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if let noteViewController = storyboard?.instantiateViewController(withIdentifier: "NoteViewController") as? NoteViewController {
            present(noteViewController, animated: true)
        }
    }
}
