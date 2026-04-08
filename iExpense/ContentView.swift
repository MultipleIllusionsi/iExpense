//
//  ContentView.swift
//  iExpense
//
//  Created by Сергей Захаров on 24.03.2026.
//

import SwiftUI

struct ExpenseItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Double
}

@Observable
class Expenses {
    var items = [ExpenseItem]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }

    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Items") {
            if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) {
                items = decodedItems
                return
            }
        }

        items = []
    }
}

    func AddItemToView(_ item: ExpenseItem) -> some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.headline)
                    Text(item.type)
                }

            Spacer()

            Text(item.amount, format: .currency(code: "USD"))
                .foregroundStyle(item.amount == 0 ? .gray : .primary)
        }
    }

struct ContentView: View {
    enum Route: Hashable {
        case add
    }

    @State private var expenses = Expenses()
    @State private var path = [Route]()

    private var personalExpenses: [ExpenseItem] {
        expenses.items.filter { $0.type == "Personal" }
    }

    private var businessExpenses: [ExpenseItem] {
        expenses.items.filter { $0.type == "Business" }
    }

    var body: some View {
        NavigationStack(path: $path) {
            List {
                if expenses.items.isEmpty {
                    Text("No expenses")
                        .font(.headline)
                        .foregroundStyle(.gray)
                } else {
                    if !personalExpenses.isEmpty {
                        Section("Personal") {
                            ForEach(personalExpenses) { item in
                                AddItemToView(item)
                            }
                            .onDelete(perform: removePersonal)
                        }
                    }

                    if !businessExpenses.isEmpty {
                        Section("Business") {
                            ForEach(businessExpenses) { item in
                                AddItemToView(item)
                            }
                            .onDelete(perform: removeBusiness)
                        }
                    }
                }
            }
            .navigationTitle("iExpense")
            .navigationDestination(for: Route.self) { _ in
                AddView(expenses: expenses, path: $path)
            }
            
            NavigationLink(value: Route.add) {
                HStack {
                    Image(systemName: "plus")
                    Text("Add expenses")
                }
                .font(.title3)
                .padding(.vertical)
            }
        }
    }

    func removePersonal(at offsets: IndexSet) {
        let toRemove = offsets.map { personalExpenses[$0].id }
        expenses.items.removeAll { toRemove.contains($0.id) }
    }

    func removeBusiness(at offsets: IndexSet) {
        let toRemove = offsets.map { businessExpenses[$0].id }
        expenses.items.removeAll { toRemove.contains($0.id) }
    }
}


#Preview {
    ContentView()
}
