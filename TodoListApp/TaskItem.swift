//
//  TaskItem.swift
//  TodoListApp
//
//  Created by endo yuta on 2025/11/01.
//

import Foundation

struct TaskItem: Identifiable, Codable {
    var id = UUID()
    var title: String
    var isConpleted: Bool = false
}
