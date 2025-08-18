//
//  ViewController.swift
//  01_07_25_TableView_Demo_2
//
//  Created by Vishal Jagtap on 16/08/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet var productTableView: UITableView!
    let resuableCellIdentifier = "ProductTableViewCell"
    var products = [
        Product(productId: 10034, productTitle: "Microwave", productDescription: "easy cooking"),
        Product(productId: 20024, productTitle: "Laptop", productDescription: "portable"),
        Product(productId: 32012, productTitle: "Television", productDescription: "HD Smart TV"),
        Product(productId: 40121, productTitle: "iPhone", productDescription: "16 pro"),
        Product(productId: 12091, productTitle: "Mac mini", productDescription: "Best portable CPU"),
        Product(productId: 12001, productTitle: "Microwave", productDescription: "easy cooking"),
        Product(productId: 20981, productTitle: "Laptop", productDescription: "portable"),
        Product(productId: 23111, productTitle: "Television", productDescription: "HD Smart TV"),
        Product(productId: 42011, productTitle: "iPhone", productDescription: "16 pro"),
        Product(productId: 12341, productTitle: "Mac mini", productDescription: "Best portable CPU")]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        intitializeTableView()
        registerTableViewCell()
    }

    func intitializeTableView(){
        productTableView.delegate = self
        productTableView.dataSource = self
    }
    
    func registerTableViewCell(){
        let uiNib = UINib(nibName: "ProductTableViewCell", bundle: nil)
        self.productTableView.register(uiNib, forCellReuseIdentifier: resuableCellIdentifier)
    }
}

//MARK : View Controller conforms to UITableViewDataSource
extension ViewController : UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let productTableViewCell = self.productTableView.dequeueReusableCell(withIdentifier: resuableCellIdentifier, for: indexPath) as! ProductTableViewCell
        
        productTableViewCell.productTitleLabel.text = products[indexPath.row].productTitle
        productTableViewCell.productDescriptionLabel.text = products[indexPath.row].productDescription
        productTableViewCell.productImageView.image = UIImage(named: "test_image_2")
        
        return productTableViewCell
    }
}


//MARK : View Controller conforms to UITableViewDelegate
extension ViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 95.0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: "SecondViewController") as! SecondViewController
        secondViewController.productContainer = products[indexPath.row]
        self.navigationController?.pushViewController(secondViewController, animated: true)
    }
}
