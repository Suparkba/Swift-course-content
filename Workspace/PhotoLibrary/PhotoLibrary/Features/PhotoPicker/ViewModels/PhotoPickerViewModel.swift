//
//  PhotoPickerViewModel.swift
//  PhotoLibrary
//
//  Created by electrozone on 3/31/26.
//

import Foundation
import Observation
import UIKit

@MainActor
@Observable
final class PhotoPickerViewModel {
    var selectedImage: UIImage?

    func updateSelectedImage(from imageData: Data?) {
        guard let imageData else {
            selectedImage = nil
            return
        }
        
        selectedImage = UIImage(data: imageData)
    }
}
