//
//  ProductTableViewCell.swift
//  01_07_25_TableView_Demo_2
//
//  Created by Vishal Jagtap on 16/08/25.
//

import UIKit

class ProductTableViewCell: UITableViewCell {
    
    @IBOutlet var productImageView: UIImageView!
    @IBOutlet var productTitleLabel: UILabel!
    @IBOutlet var productDescriptionLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        if selected == true{
            
        }else{
            
        }
        
    }
}
