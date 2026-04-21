//
//  todoListDB.swift
//  SQLiteTodoList
//
//  Created by electrozone on 3/31/26.
//

import Foundation
import Combine
import SQLite3
import SwiftUI

final class TodoListDB: ObservableObject {
    var db: OpaquePointer?
    @Published var todoList: [Todo] = []

    init() {
        openDatabase()
        createTable()
        todoList = queryDB()
    }

    init(previewTodos: [Todo]) {
        todoList = previewTodos.sorted { $0.sortOrder < $1.sortOrder }
    }

    deinit {
        sqlite3_close(db)
    }

    private func openDatabase() {
        let fileURL = try? FileManager.default
            .url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            .appendingPathComponent("TodoList.sqlite")

        guard let fileURL else {
            print("error locating database file")
            return
        }

        if sqlite3_open(fileURL.path, &db) != SQLITE_OK {
            print("error opening database")
        }
    }

    private func createTable() {
        let createQuery = """
        CREATE TABLE IF NOT EXISTS todo (
            sid INTEGER PRIMARY KEY AUTOINCREMENT,
            scontent TEXT NOT NULL,
            sisCompleted INTEGER NOT NULL DEFAULT 0,
            sorder INTEGER NOT NULL DEFAULT 0
        )
        """

        if sqlite3_exec(db, createQuery, nil, nil, nil) != SQLITE_OK {
            let errMsg = String(cString: sqlite3_errmsg(db))
            print("error creating table: \(errMsg)")
        }

        let alterOrderQuery = "ALTER TABLE todo ADD COLUMN sorder INTEGER NOT NULL DEFAULT 0"
        sqlite3_exec(db, alterOrderQuery, nil, nil, nil)
    }

    func insertDB(content: String) -> Bool {
        var stmt: OpaquePointer?
        let sqliteTransient = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        let nextOrder = (todoList.map(\.sortOrder).max() ?? -1) + 1
        let query = "INSERT INTO todo (scontent, sisCompleted, sorder) VALUES (?, ?, ?)"

        guard sqlite3_prepare_v2(db, query, -1, &stmt, nil) == SQLITE_OK else {
            let errMsg = String(cString: sqlite3_errmsg(db))
            print("error preparing insert: \(errMsg)")
            return false
        }

        defer { sqlite3_finalize(stmt) }

        sqlite3_bind_text(stmt, 1, content, -1, sqliteTransient)
        sqlite3_bind_int(stmt, 2, 0)
        sqlite3_bind_int(stmt, 3, Int32(nextOrder))

        if sqlite3_step(stmt) == SQLITE_DONE {
            todoList = queryDB()
            return true
        }

        let errMsg = String(cString: sqlite3_errmsg(db))
        print("error inserting todo: \(errMsg)")
        return false
    }

    func queryDB() -> [Todo] {
        var stmt: OpaquePointer?
        let query = "SELECT sid, scontent, sisCompleted, sorder FROM todo ORDER BY sorder ASC, sid ASC"
        var items: [Todo] = []

        guard sqlite3_prepare_v2(db, query, -1, &stmt, nil) == SQLITE_OK else {
            let errMsg = String(cString: sqlite3_errmsg(db))
            print("error preparing select: \(errMsg)")
            return items
        }

        defer { sqlite3_finalize(stmt) }

        while sqlite3_step(stmt) == SQLITE_ROW {
            let id = Int(sqlite3_column_int(stmt, 0))
            let content = String(cString: sqlite3_column_text(stmt, 1))
            let isCompleted = sqlite3_column_int(stmt, 2) == 1
            let sortOrder = Int(sqlite3_column_int(stmt, 3))

            items.append(Todo(id: id, content: content, isCompleted: isCompleted, sortOrder: sortOrder))
        }

        return items
    }

    func deleteDB(id: Int) -> Bool {
        var stmt: OpaquePointer?
        let query = "DELETE FROM todo WHERE sid = ?"

        guard sqlite3_prepare_v2(db, query, -1, &stmt, nil) == SQLITE_OK else {
            let errMsg = String(cString: sqlite3_errmsg(db))
            print("error preparing delete: \(errMsg)")
            return false
        }

        defer { sqlite3_finalize(stmt) }

        sqlite3_bind_int(stmt, 1, Int32(id))

        if sqlite3_step(stmt) == SQLITE_DONE {
            todoList = queryDB()
            return true
        }

        let errMsg = String(cString: sqlite3_errmsg(db))
        print("error deleting todo: \(errMsg)")
        return false
    }

    func updateDB(id: Int, content: String, isCompleted: Bool, sortOrder: Int) -> Bool {
        var stmt: OpaquePointer?
        let sqliteTransient = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        let query = "UPDATE todo SET scontent = ?, sisCompleted = ?, sorder = ? WHERE sid = ?"

        guard sqlite3_prepare_v2(db, query, -1, &stmt, nil) == SQLITE_OK else {
            let errMsg = String(cString: sqlite3_errmsg(db))
            print("error preparing update: \(errMsg)")
            return false
        }

        defer { sqlite3_finalize(stmt) }

        sqlite3_bind_text(stmt, 1, content, -1, sqliteTransient)
        sqlite3_bind_int(stmt, 2, isCompleted ? 1 : 0)
        sqlite3_bind_int(stmt, 3, Int32(sortOrder))
        sqlite3_bind_int(stmt, 4, Int32(id))

        if sqlite3_step(stmt) == SQLITE_DONE {
            todoList = queryDB()
            return true
        }

        let errMsg = String(cString: sqlite3_errmsg(db))
        print("error updating todo: \(errMsg)")
        return false
    }

    func toggleCompletion(for todo: Todo) {
        _ = updateDB(id: todo.id, content: todo.content, isCompleted: !todo.isCompleted, sortOrder: todo.sortOrder)
    }

    func moveTodo(id: Int, direction: MoveDirection, inCompletedSection: Bool) {
        let items = todoList
            .filter { $0.isCompleted == inCompletedSection }
            .sorted { $0.sortOrder < $1.sortOrder }

        guard let currentIndex = items.firstIndex(where: { $0.id == id }) else { return }

        let targetIndex: Int
        switch direction {
        case .up:
            targetIndex = currentIndex - 1
        case .down:
            targetIndex = currentIndex + 1
        }

        guard items.indices.contains(targetIndex) else { return }

        let currentTodo = items[currentIndex]
        let targetTodo = items[targetIndex]

        let currentUpdated = updateDB(
            id: currentTodo.id,
            content: currentTodo.content,
            isCompleted: currentTodo.isCompleted,
            sortOrder: targetTodo.sortOrder
        )

        guard currentUpdated else { return }

        _ = updateDB(
            id: targetTodo.id,
            content: targetTodo.content,
            isCompleted: targetTodo.isCompleted,
            sortOrder: currentTodo.sortOrder
        )
    }

    enum MoveDirection {
        case up
        case down
    }

    func completeTodo(_ todo: Todo, updatedContent: String) -> Bool {
        let nextOrder = (todoList.map(\.sortOrder).max() ?? -1) + 1
        return updateDB(id: todo.id, content: updatedContent, isCompleted: true, sortOrder: nextOrder)
    }
}
