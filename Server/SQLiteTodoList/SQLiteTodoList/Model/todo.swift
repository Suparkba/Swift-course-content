//
//  todo.swift
//  SQLiteTodoList
//
//  Created by electrozone on 3/31/26.
//

import Foundation

struct Todo: Identifiable, Hashable {
    var id: Int
    var content: String
    var isCompleted: Bool
    var sortOrder: Int

    init(id: Int, content: String, isCompleted: Bool = false, sortOrder: Int = 0) {
        self.id = id
        self.content = content
        self.isCompleted = isCompleted
        self.sortOrder = sortOrder
    }
}
