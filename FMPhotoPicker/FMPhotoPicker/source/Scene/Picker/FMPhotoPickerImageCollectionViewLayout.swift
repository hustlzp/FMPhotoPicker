//
//  FMPhotoPickerImageCollectionViewLayout.swift
//  FMPhotoPicker
//
//  Created by c-nguyen on 2018/01/23.
//  Copyright © 2018 Tribal Media House. All rights reserved.
//

import UIKit

class FMPhotoPickerImageCollectionViewLayout: UICollectionViewFlowLayout {
    let numberOfColumns: CGFloat = 3
    let padding: CGFloat = 1

    private var keyWindow: UIWindow? {
        UIApplication.shared.connectedScenes
            .filter({ $0.activationState == .foregroundActive })
            .compactMap({ $0 as? UIWindowScene })
            .first?
            .windows
            .filter({ $0.isKeyWindow })
            .first
    }

    private var screenWidth: CGFloat {
        keyWindow?.frame.width ?? UIScreen.main.bounds.size.width
    }
    
    override init() {
        super.init()
        self.minimumInteritemSpacing = self.padding
        self.minimumLineSpacing = self.padding
        let itemSizeW = (screenWidth - ((self.numberOfColumns - 1) * self.padding)) / numberOfColumns
        self.itemSize = CGSize(width: itemSizeW, height: itemSizeW)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
