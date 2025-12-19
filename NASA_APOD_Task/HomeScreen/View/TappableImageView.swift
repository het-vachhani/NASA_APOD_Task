//
//  TappableImageView.swift
//  NASA_APOD_Task
//
//  Created by Mac on 19/12/25.
//

import UIKit

class TappableImageView: UIImageView {

    var onTap: (() -> Void)?

    private func setup() {
        isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self,
                                         action: #selector(handleTap))
        addGestureRecognizer(tap)
    }

    @objc private func handleTap() {
        onTap?()
    }
}
