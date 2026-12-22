@IBAction func themeSwitchToggled(_ sender : UISwitch) {
    overrideUserInterfaceStyle = sender.isOn ? .dark : .light
}

@IBAction func sliderChanged(_ sender : UISlider) {
   durationLabel.text = "Reading \(Int(sender.value)) mins"
}

@IBAction func buttonTapped(_ sender : UIButton) {
    let name = nameTextField.text?.isEmpty() == false ? nameTextField.text : "Friend"
    titleLabel.text = "Saved \(name)"
}

