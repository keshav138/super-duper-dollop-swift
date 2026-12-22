
// view controller - page 1


@IBOutlet weak var nameTextField : UITextField!
@IBOutlet weak var rollNoTextField : UITextField!
@IBOutlet weak var marksSlider : UISlider!
@IBOutlet weak var switch : UISwitch!
@IBOutlet weak var marksLabel : UILabel!
@IBOutlet weak var progressView : UIProgressView!


@IBAction func marksSliderChanged( _ sender : UISlider){
    marksLabel.text = "Marks \(Int(sender.value))"
    progressView.progress = sender.value / 100.0
}


@IBAction func submitTapped( _ sender : UIButton) {
    let alert = UIAlertController(title : "Submit", message : "Would you like to submit", preferredStyle : .actionSheet)
    alert.addAction(UIAlertAction(title : "Submit Data", preferredStyle : .default)  {
        _ in preformSegue(withIdentifier : "successSegue", sender : nil)
    })

    alert.addAction(UIAlertAction(title: "Cancel", preferredStyle : .cancel) {
        _ in preformSegue(withIdentifier : "cancelSegue", sender : nil)
    })
    present(alert, animated : true)
}

func override prepare(for segue : UIStoryBoardSegue,  sender : Any?){
    if let vc = segue.destination as? SuccessViewController
    {
        vc.NameLabel = nextTextField.text
        vc.Marks = Int(marksSlider.value)
        vc.RollNo = rollNoTextField.text
    }
}

// successview controller - page 2

class SuccessViewController : UIViewController{
    override func viewDidLoad(){
        super.viewDidLoad()

        nameLabel.text = "Name : \(NameLabel ?? "")"
        rollNo.text = "Roll No : \(RollNo ?? "")"
        marks.text = "Marks : \(Marks ?? 0)"
        progress.progress  = 1.0

    }
    @IBOutlet weak var nameLabel : UILabel!
    @IBOutlet weak var rollNo : UILabel!
    @IBOutlet weak var marks : UILabel!
    @IBOutlet weak var progress : UIProgressView!

    let NameLabel : String?
    let Marks  : Int?
    let RollNo : String?
}

// cancel controller

@IBAction func goBack(_ sender : UIButton){
    navigationController.popViewController(animated : true)
}