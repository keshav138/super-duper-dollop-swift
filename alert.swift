

@IBAction func showAlert(_ sender : UIButton) {
    let alert = UIAlertController(title : "WorkOut", message : "Start workout now", preferredStyle : .alert)
    alert.addAction(UIAlertAction(title : "Start", style: .default))
    present(alert, animated : true)
}

@IBAction func showAlertSheet(_ sender : UIButton){
    let alert = UIAlertController(title: "Select WorkOut : ", message : nil, preferredStyle : .actionSheet)
    alert.addAction(UIAlertAction(title : "Cycling", preferredStyle : .default))
    alert.addAction(UIAlertAction(title : "Running", preferredStyle : .default))
    alert.addAction(UIAlertAction(title : "Cancel", preferredStyle : .cancel))
    present(alert, animated : true)
}

@IBAction func updateProgress( _ sender : UIProgressView){
    progressView.progress += 0.25
    if progressView.progress >= 1.0 {
        let alert = UIAlertController(title : "Success", message : "You've done it", preferredStyle : .default)
        alert.addAction(UIAlertAction(title : "Awesome", preferredStyle : .default))
        present(alert, animated : true)
    }
}