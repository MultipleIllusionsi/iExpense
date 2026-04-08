//
//  iExpenseApp.swift
//  iExpense
//
//  Created by Сергей Захаров on 24.03.2026.
//

import SwiftUI
import SwiftData

@main
struct iExpenseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Expense.self)
    }
}
