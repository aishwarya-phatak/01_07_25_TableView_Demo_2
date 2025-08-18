//
//  SecondViewController.swift
//  01_07_25_TableView_Demo_2
//
//  Created by Vishal Jagtap on 18/08/25.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet var productTitleLabel: UILabel!
    @IBOutlet var productDescriptionLabel: UILabel!
    
    var productContainer : Product?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        extractDataAndBind()
    }
    
    func extractDataAndBind(){
        self.productTitleLabel.text = productContainer?.productTitle
        self.productDescriptionLabel.text = productContainer?.productDescription
    }
}
