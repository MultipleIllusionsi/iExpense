//
//  AddView.swift
//  iExpense
//
//  Created by Сергей Захаров on 29.03.2026.
//

import SwiftUI
import SwiftData

struct AddView: View {
    @State private var name = "Expense name"
    @State private var type = "Personal"
    @State private var amount = 0.0

    @Environment(\.modelContext) var modelContext
    
    @Binding var path: [ContentView.Route]

    let types = ["Business", "Personal"]

    var body: some View {
        Form {
            Picker("Type", selection: $type) {
                ForEach(types, id: \.self) {
                    Text($0)
                }
            }

            TextField("Amount", value: $amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                .keyboardType(.decimalPad)
        }
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Cancel") {
                    path.removeLast()
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    let item = Expense(name: name, type: type, amount: amount)
                    modelContext.insert(item)
                    path.removeLast()
                }
            }
        }
        .navigationTitle($name)
        .toolbarTitleDisplayMode(.inline)
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Expense.self, configurations: config)
        let user = Expense(name: "Expense", type: "Bussiness", amount: 12.5)
        return AddView(path: .constant([]))
            .modelContainer(container)
    } catch {
        return Text("Failed to create container: \(error.localizedDescription)")
    }
}
