
@IBAction func BlueButton ( _ sender : UIButton){
    preformSegue(withIdentifier : "blueSegue", sender : nil)
}

@IBAction func BlackButton( _ sender : UIButton) {
    performSegue(withIdentifier : "blackSegue", sender : nil)
}
