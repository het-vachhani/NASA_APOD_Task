//
//  ImageDetailViewController.swift
//  NASA_APOD_Task
//
//  Created by Mac on 19/12/25.
//

import UIKit

class ImageDetailViewController: UIViewController {

    var image : UIImage?
    
    let imageVIew = UIImageView()
    let scrollView = UIScrollView()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI(){
        imageVIew.frame = view.bounds
        imageVIew.image = image
        imageVIew.contentMode = .scaleAspectFit
        imageVIew.isUserInteractionEnabled = true
        
        view.addSubview(imageVIew)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(closeTap))
        
        view.addGestureRecognizer(tap)
    }
    
    @objc func closeTap(){
        dismiss(animated: true)
    }
}

extension ImageDetailViewController : UIScrollViewDelegate{
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return imageVIew
    }
}
