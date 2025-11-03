//
//  ContentView.swift
//  TodoListApp
//
//  Created by endo yuta on 2025/11/01.
//

import SwiftUI

struct ContentView: View {
    @State private var tasks: [TaskItem] = [] {
        didSet {
            saveTasks()
        }
    }
    
    let tasksKey = "saveTasks"
    @State private var newTaskTitle: String = ""
    
    init() {
        loadTasks()
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("新しいタスクを入力", text: $newTaskTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button(action: addTask) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                        
                    }
                }
                .padding()
                
                List {
                    ForEach(tasks) { task in
                        HStack {
                            Image(systemName: task.isConpleted ? "checkmark.circle.fill" : "circle")
                                .onTapGesture {
                                    toggleTask(task)
                                }
                            Text(task.title)
                                .strikethrough(task.isConpleted)
                        }
                    }
                    .onDelete(perform: deleteTask)
                }
            }
            .navigationTitle(Text("Todo List"))
        }
    }

    // タスク追加
    func addTask() {
        guard !newTaskTitle.isEmpty else { return }
        let task = TaskItem(title: newTaskTitle)
        tasks.append(task)
        newTaskTitle = ""
    }

    // タスク完了切り替え
    func toggleTask(_ task: TaskItem) {
        if let index = tasks.firstIndex(where : { $0.id == task.id }) {
            tasks[index].isConpleted.toggle()
        }
    }

    // タスク削除
    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
    
    func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: tasksKey)
        }
    }
    
    func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: tasksKey),
           let decoded = try? JSONDecoder().decode([TaskItem].self, from: data) {
            tasks = decoded
        }
    }
}
