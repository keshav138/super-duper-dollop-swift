
@IBOutlet weak var tableView : UITableView!

let students = [
        ("arjun", "101"),
        ("harsh", "102"),
        ("holo", "103"),
        ("ariwn", "104"),
        ("dfohs", "105")
]

override func viewDidLoad(){
    super.viewDidLoad()
    tableView.delegate = self
    tableView.dataSource = self
}

func tableView( _ tableView : UITableView, numberOfRowsInSection section : Int) -> Int {sender.count}

func tableView( _ tableView : UITableView, cellForRowAt indexPath : IndexPath) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: "StudentCell", for : indexPath)
    var content = cell.defaultContentConfiguration()
    content.text = students[indexPath.row].0
    content.secondaryText = students[indexPath.row].1
    cell.contentConfiguration = content
    return cell
}

func tableView (_ tableView : UITable, didSelectRow indexPath : IndexPath){
    tableView.deselectRow(at : indexPath, animated : true)
    let student = indexPath.row 
    let alert = UIAlertController(title : "Student Details", message : "Name : \(student.0) \n Roll No: \(Int(student.1))", preferredStyle : .alert)
    alert.addAction(UIAlertAction(title:"Ok", style : .default))
    present(alert, animated : true)
}

