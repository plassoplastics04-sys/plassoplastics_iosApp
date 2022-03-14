
import UIKit
import Photos

import IBAnimatable

class EditProfileVc: UIViewController {
    

    var Details : profiledetail?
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
    
    var Getimage : UIImage?

    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        imgView.layer.cornerRadius = 65
      
    }
    
    
    @IBAction func btnImage(_ sender: Any) {
        imagePicker.present(from:view)
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    
    @IBAction func btnSaveChanges(_ sender: Any) {
        editApi()
        
    }
    
}

extension EditProfileVc{
    func initSetup(){
        txtFldname.text = Details?.name
        txtFldPhone.text = String(Details?.mobile_no ?? 0)
        txtFldEmail.text = Details?.email
        txtFldCompanyName.text = Details?.company_name
        txtFldCompanyPAn.text = Details?.pan_no
        txtFldGST.text = Details?.gst_no
        imgView.kf.setImage(with: URL(string: "\(Details?.image ?? "")"), placeholder: nil, options: nil)
    }
}


extension EditProfileVc: ImagePickerDelegate{
    func didSelect(image: UIImage?) {
        self.imgView.image = image
        Getimage = image
        
    }

}
extension EditProfileVc{
    func editApi(){
        ProfileViewModel.shared.editProfileS(name: txtFldname.text, email: txtFldEmail.text, number: txtFldPhone.text, gstno: txtFldGST.text, panno: txtFldCompanyPAn.text, companyName: txtFldCompanyName.text, profile: Getimage){
            [unowned self] data in
            switch data{
            case .success(let order , let code):
               popup()
                break
            case .failure(_):
                break
            }
            
        }
    }
}
