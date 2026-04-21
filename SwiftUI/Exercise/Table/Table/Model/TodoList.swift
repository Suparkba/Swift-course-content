//
//  TodoList.swift
//  Table
//
//  Created by electrozone on 3/30/26.
//

import Foundation
struct TodoList: Identifiable{
    var id = UUID() // Unique Identifier
    var items: String
    var itemsImageFile: String
}
import Combine


