import UIKit

let dateFormatter: DateFormatter = {
    let dateFormatter = DateFormatter()
    dateFormatter.timeZone = .current
    dateFormatter.locale = .current
    dateFormatter.dateFormat = "h:mm a, MMM d, y"
    return dateFormatter
}()
// goalLabelsArray, // notesLabelsArray
var confettiEnabled = true
var vibrate = true
