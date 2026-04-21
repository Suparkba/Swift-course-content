//
//  JsonModel.swift
//  ServerJsonCardList
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct MovieJSON: Decodable, Hashable {
    let image: String
    let category: String
    let heading: String
    let author: String

    var imageURL: URL? {
        URL(string: image)
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(heading)
    }
}
