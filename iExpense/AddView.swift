//
//  AddView.swift
//  iExpense
//
//  Created by Сергей Захаров on 29.03.2026.
//

import SwiftUI

struct AddView: View {
    @State private var name = "Expense name"
    @State private var type = "Personal"
    @State private var amount = 0.0

    var expenses: Expenses
    @Binding var path: [ContentView.Route]

    let types = ["Business", "Personal"]

    var body: some View {
        Form {
//            TextField("Name", text: $name)

            Picker("Type", selection: $type) {
                ForEach(types, id: \.self) {
                    Text($0)
                }
            }

            TextField("Amount", value: $amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                .keyboardType(.decimalPad)
        }
//        .navigationTitle("Add new expense")
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Cancel") {
                    path.removeLast()
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    let item = ExpenseItem(name: name, type: type, amount: amount)
                    expenses.items.append(item)
                    path.removeLast()
                }
            }
        }
        .navigationTitle($name)
        .toolbarTitleDisplayMode(.inline)
    }
}

#Preview {
    struct PreviewHost: View {
        @State private var path: [ContentView.Route] = [.add]

        var body: some View {
            NavigationStack(path: $path) {
                Text("iExpense")
                    .navigationDestination(for: ContentView.Route.self) { _ in
                        AddView(expenses: Expenses(), path: $path)
                    }
            }
        }
    }
    return PreviewHost()
}
