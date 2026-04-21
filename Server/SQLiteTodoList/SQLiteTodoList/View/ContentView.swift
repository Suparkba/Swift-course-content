//
//  ContentView.swift
//  SQLiteTodoList
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var todoListDB: TodoListDB
    @State private var isShowingAddSheet = false
    @State private var isShowingEditSheet = false
    @State private var newTodoContent = ""
    @State private var editingTodo: Todo?
    @State private var editingContent = ""

    init(todoListDB: TodoListDB = TodoListDB()) {
        _todoListDB = StateObject(wrappedValue: todoListDB)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.97, green: 0.93, blue: 0.88),
                        Color(red: 0.90, green: 0.94, blue: 0.91),
                        Color(red: 0.84, green: 0.90, blue: 0.94)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    headerCard
                    todoContent
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 16)
            }
            .navigationTitle("Todo List")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                        .font(.system(.body, design: .rounded).weight(.semibold))
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(
                                Circle()
                                    .fill(Color.black.opacity(0.85))
                            )
                    }
                }
            }
            .sheet(isPresented: $isShowingAddSheet) {
                addTodoSheet
                    .presentationDetents([.fraction(0.55)])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $isShowingEditSheet) {
                editTodoSheet
                    .presentationDetents([.fraction(0.52)])
                    .presentationDragIndicator(.visible)
            }
        }
    }

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("오늘의 우선순위를")
                .font(.system(size: 16, weight: .medium, design: .serif))
                .foregroundStyle(.secondary)

            Text("정교하게 정리하세요")
                .font(.system(size: 32, weight: .bold, design: .serif))
                .foregroundStyle(Color.black.opacity(0.88))

            Text("단순한 메모장이 아니라, 시작하기 좋은 투두 리스트 화면입니다.")
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.black.opacity(0.65))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(Color.white.opacity(0.45), lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(0.08), radius: 18, x: 0, y: 10)
        )
    }

    private var todoContent: some View {
        Group {
            if todoListDB.todoList.isEmpty {
                emptyStateCard
            } else {
                List {
                    if !activeTodos.isEmpty {
                        Section {
                            ForEach(activeTodos) { todo in
                                TodoRowView(
                                    todo: todo,
                                    onTap: { beginEditing(todo) },
                                    onMoveUp: { todoListDB.moveTodo(id: todo.id, direction: .up, inCompletedSection: false) },
                                    onMoveDown: { todoListDB.moveTodo(id: todo.id, direction: .down, inCompletedSection: false) }
                                )
                                .listRowInsets(EdgeInsets(top: 10, leading: 0, bottom: 10, trailing: 0))
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .onDelete(perform: deleteActiveTodo)
                        } header: {
                            sectionHeader(title: "In Progress", subtitle: "지금 처리할 항목")
                        }
                    }

                    if !completedTodos.isEmpty {
                        Section {
                            ForEach(completedTodos) { todo in
                                TodoRowView(
                                    todo: todo,
                                    onTap: { beginEditing(todo) },
                                    onMoveUp: { todoListDB.moveTodo(id: todo.id, direction: .up, inCompletedSection: true) },
                                    onMoveDown: { todoListDB.moveTodo(id: todo.id, direction: .down, inCompletedSection: true) }
                                )
                                .listRowInsets(EdgeInsets(top: 10, leading: 0, bottom: 10, trailing: 0))
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .onDelete(perform: deleteCompletedTodo)
                        } header: {
                            sectionHeader(title: "Completed", subtitle: "완료된 항목")
                        }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color.clear)
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.85), value: todoListDB.todoList)
    }

    private var activeTodos: [Todo] {
        todoListDB.todoList
            .filter { !$0.isCompleted }
            .sorted { $0.sortOrder < $1.sortOrder }
    }

    private var completedTodos: [Todo] {
        todoListDB.todoList
            .filter { $0.isCompleted }
            .sorted { $0.sortOrder < $1.sortOrder }
    }

    private func sectionHeader(title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 18, weight: .bold, design: .serif))
                .foregroundStyle(Color.black.opacity(0.84))

            Text(subtitle)
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundStyle(Color.black.opacity(0.56))
        }
        .padding(.top, 12)
        .padding(.bottom, 2)
        .listRowInsets(EdgeInsets(top: 12, leading: 4, bottom: 2, trailing: 4))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
    }

    private var emptyStateCard: some View {
        VStack(spacing: 18) {
            Image(systemName: "checklist.checked")
                .font(.system(size: 34, weight: .semibold))
                .foregroundStyle(Color.black.opacity(0.78))

            Text("첫 번째 할 일을 추가하세요")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(Color.black.opacity(0.88))

            Text("오른쪽 상단의 플러스 버튼을 눌러 바로 시작할 수 있습니다.")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.black.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 56)
        .padding(.horizontal, 24)
        .background(
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .fill(Color.white.opacity(0.72))
                .overlay(
                    RoundedRectangle(cornerRadius: 32, style: .continuous)
                        .stroke(Color.white.opacity(0.55), lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: 12)
        )
    }

    private var addTodoSheet: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Todo List")
                .font(.system(size: 28, weight: .bold, design: .serif))
                .foregroundStyle(Color.black.opacity(0.9))

            Text("추가할 내용을 입력하세요")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color.black.opacity(0.62))

            TextField("예: 장보기, 운동, 문서 정리", text: $newTodoContent)
                .textFieldStyle(.plain)
                .font(.system(size: 17, weight: .medium, design: .rounded))
                .padding(.horizontal, 18)
                .frame(height: 56)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color.black.opacity(0.05))
                )

            HStack(spacing: 12) {
                Button("취소") {
                    resetAddSheet()
                }
                .buttonStyle(SheetActionButtonStyle(backgroundColor: Color.black.opacity(0.08), foregroundColor: Color.black.opacity(0.8)))

                Button("추가") {
                    insertTodo()
                }
                .buttonStyle(SheetActionButtonStyle(backgroundColor: Color.black.opacity(0.88), foregroundColor: .white))
                .disabled(trimmedTodoContent.isEmpty)
                .opacity(trimmedTodoContent.isEmpty ? 0.55 : 1)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 28)
        .padding(.bottom, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    Color(red: 0.95, green: 0.96, blue: 0.98)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }

    private var editTodoSheet: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("선택한 할 일")
                .font(.system(size: 28, weight: .bold, design: .serif))
                .foregroundStyle(Color.black.opacity(0.9))

            Text("내용을 수정하거나 바로 완료 처리할 수 있습니다")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color.black.opacity(0.62))

            TextField("할 일을 수정하세요", text: $editingContent)
                .textFieldStyle(.plain)
                .font(.system(size: 17, weight: .medium, design: .rounded))
                .padding(.horizontal, 18)
                .frame(height: 56)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color.black.opacity(0.05))
                )

            HStack(spacing: 12) {
                Button("취소") {
                    closeEditSheet()
                }
                .buttonStyle(SheetActionButtonStyle(backgroundColor: Color.black.opacity(0.08), foregroundColor: Color.black.opacity(0.8)))

                Button("수정") {
                    saveEditedTodo()
                }
                .buttonStyle(SheetActionButtonStyle(backgroundColor: Color(red: 0.78, green: 0.86, blue: 0.95), foregroundColor: Color.black.opacity(0.82)))
                .disabled(trimmedEditingContent.isEmpty || editingTodo == nil)
                .opacity(trimmedEditingContent.isEmpty || editingTodo == nil ? 0.55 : 1)

                Button("완료") {
                    completeEditedTodo()
                }
                .buttonStyle(SheetActionButtonStyle(backgroundColor: Color.black.opacity(0.88), foregroundColor: .white))
                .disabled(editingTodo == nil)
                .opacity(editingTodo == nil ? 0.55 : 1)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 28)
        .padding(.bottom, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    Color(red: 0.95, green: 0.96, blue: 0.98)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }

    private var trimmedTodoContent: String {
        newTodoContent.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedEditingContent: String {
        editingContent.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func insertTodo() {
        guard !trimmedTodoContent.isEmpty else { return }

        if todoListDB.insertDB(content: trimmedTodoContent) {
            resetAddSheet()
        }
    }

    private func resetAddSheet() {
        newTodoContent = ""
        isShowingAddSheet = false
    }

    private func deleteActiveTodo(at offsets: IndexSet) {
        for index in offsets {
            guard activeTodos.indices.contains(index) else { continue }
            let todo = activeTodos[index]
            _ = todoListDB.deleteDB(id: todo.id)
        }
    }

    private func deleteCompletedTodo(at offsets: IndexSet) {
        for index in offsets {
            guard completedTodos.indices.contains(index) else { continue }
            let todo = completedTodos[index]
            _ = todoListDB.deleteDB(id: todo.id)
        }
    }

    private func beginEditing(_ todo: Todo) {
        editingTodo = todo
        editingContent = todo.content
        isShowingEditSheet = true
    }

    private func saveEditedTodo() {
        guard let editingTodo, !trimmedEditingContent.isEmpty else { return }

        if todoListDB.updateDB(
            id: editingTodo.id,
            content: trimmedEditingContent,
            isCompleted: editingTodo.isCompleted,
            sortOrder: editingTodo.sortOrder
        ) {
            closeEditSheet()
        }
    }

    private func completeEditedTodo() {
        guard let editingTodo else { return }
        let updatedContent = trimmedEditingContent.isEmpty ? editingTodo.content : trimmedEditingContent

        if todoListDB.completeTodo(editingTodo, updatedContent: updatedContent) {
            closeEditSheet()
        }
    }

    private func closeEditSheet() {
        editingTodo = nil
        editingContent = ""
        isShowingEditSheet = false
    }
}

#Preview("Todo List") {
    ContentView(todoListDB: .preview)
}

private struct TodoRowView: View {
    let todo: Todo
    let onTap: () -> Void
    let onMoveUp: () -> Void
    let onMoveDown: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Circle()
                .fill(todo.isCompleted ? Color.green.opacity(0.9) : Color.black.opacity(0.14))
                .frame(width: 12, height: 12)
                .overlay {
                    if todo.isCompleted {
                        Image(systemName: "checkmark")
                            .font(.system(size: 7, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }

            Text(todo.content)
                .font(.system(size: 17, weight: .semibold, design: .rounded))
                .foregroundStyle(todo.isCompleted ? Color.black.opacity(0.42) : Color.black.opacity(0.84))
                .strikethrough(todo.isCompleted, color: Color.black.opacity(0.35))
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 6) {
                Button(action: onMoveUp) {
                    Image(systemName: "chevron.up")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Color.black.opacity(0.72))
                        .frame(width: 28, height: 20)
                }
                .buttonStyle(.plain)

                Text(todo.isCompleted ? "Done" : "Move")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(todo.isCompleted ? Color.green.opacity(0.9) : Color.black.opacity(0.78))
                    .frame(width: 38, height: 28)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(todo.isCompleted ? Color.green.opacity(0.14) : Color.black.opacity(0.07))
                    )

                Button(action: onMoveDown) {
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Color.black.opacity(0.72))
                        .frame(width: 28, height: 20)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 18)
        .contentShape(Rectangle())
        .onTapGesture(perform: onTap)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(todo.isCompleted ? Color.white.opacity(0.58) : Color.white.opacity(0.82))
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(todo.isCompleted ? Color.green.opacity(0.28) : Color.white.opacity(0.55), lineWidth: 1)
                )
                .shadow(color: todo.isCompleted ? Color.green.opacity(0.08) : Color.black.opacity(0.06), radius: 16, x: 0, y: 8)
        )
        .overlay(alignment: .leading) {
            if todo.isCompleted {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.green.opacity(0.16),
                                Color.clear
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            }
        }
    }
}

private struct SheetActionButtonStyle: ButtonStyle {
    let backgroundColor: Color
    let foregroundColor: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .bold, design: .rounded))
            .foregroundStyle(foregroundColor)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(backgroundColor)
                    .scaleEffect(configuration.isPressed ? 0.98 : 1)
            )
    }
}
private extension TodoListDB {
    static var preview: TodoListDB {
        TodoListDB(previewTodos: [
            Todo(id: 1, content: "오늘 미팅 아젠다 정리", sortOrder: 0),
            Todo(id: 2, content: "SQLite CRUD 구조 점검", sortOrder: 1),
            Todo(id: 3, content: "디자인 디테일 마감", isCompleted: true, sortOrder: 2),
            Todo(id: 4, content: "리팩터링 체크리스트 작성", isCompleted: true, sortOrder: 3)
        ])
    }
}

