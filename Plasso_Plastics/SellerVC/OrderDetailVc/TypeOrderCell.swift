
  import UIKit

   class TypeOrderCell: UITableViewCell {
    @IBOutlet weak var cellview : UIView!
    @IBOutlet weak var title_lbl : UILabel!
    @IBOutlet weak var subtitle_lbl : UILabel!
    @IBOutlet weak var showDatelist : UILabel!




    override func awakeFromNib() {
    super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

}
