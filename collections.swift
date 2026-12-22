/*
Navigation controller
add collectionView
set items to 1
Give cell size to  165x150
min spacing to 16 all sides
section insets to 16 as well
add a image to a cell in the view, 50x50, 25 from top, horizontally centered
add a label, 25 above , horizontally centered
click collection view and add a touch class name it, AppCollectionViewCell
Attach it to the mini one item in the view on the right
Add the iamge and the label to appcollectionviewcell
make sure to give reuse identifier to the one cell in the view

open the main view controller

and write

*/

import UIKit

class ViewController : UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {
    @IBOutlet weak var UICollectionView : UICollectionView!

    let apps = [
        ("calender", "calender"),
        ("camera", "camera.fill"),
        ("music", "music.fill"),
        ("photos", "photos.fill")
    ]

    func collectionView(_ collectionView : UICollectionView, numberOfItemsInSection section : Int) -> Int {return apps.count}

    func collectionView(_ collectionView : UICollectionView, cellForItemAt indexPath : IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier : "AppCell", for : indexPath) as! AppCollectionViewCell
        cell.appNameLabel.text = apps[indexPath.item].0
        cell.appImageView.image = UIImage(systemName : apps[indexPath.item].1)
        return cell
    }

    override func viewDidLoad(){
        super.viewDidLoad()
        UICollectionView.delegate = self
        UICollectionView.dataSource = self
    }
    

}