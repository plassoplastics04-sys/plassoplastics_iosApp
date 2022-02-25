
import UIKit
import Photos

import IBAnimatable

class EditProfileVc: UIViewController {
    

    @IBOutlet weak var ViewTop: UIView!
    @IBOutlet weak var txtFldname: UITextField!
    @IBOutlet weak var txtFldPhone: AnimatableTextField!
    @IBOutlet weak var txtFldCompanyName: UITextField!
    @IBOutlet weak var txtFldEmail: UITextField!
    @IBOutlet weak var txtFldCompanyPAn: UITextField!
    @IBOutlet weak var txtFldGST: UITextField!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblPhone: UILabel!
    @IBOutlet weak var lblCompanyNAme: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblCompanyPan: UILabel!
    @IBOutlet weak var lblGstNumber: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    private lazy var imagePicker = ImagePicker(presentationController: self, delegate: self)

    override func viewDidLoad() {
        super.viewDidLoad()
        imgView.layer.cornerRadius = 65
      
    }
    
    
    @IBAction func btnImage(_ sender: Any) {
        imagePicker.present(from:view)
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    
    @IBAction func btnSaveChanges(_ sender: Any) {
        
    }
    
}
extension EditProfileVc: ImagePickerDelegate{
    func didSelect(image: UIImage?) {
        self.imgView.image = image
    }

}
extension EditProfileVc{
    func editApi(){
        
    }
}
