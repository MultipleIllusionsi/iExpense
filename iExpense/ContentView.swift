//
//  ContentView.swift
//  iExpense
//
//  Created by Сергей Захаров on 24.03.2026.
//

import SwiftUI
import SwiftData

@Model
class Expense {
    var id = UUID()
    var name: String
    var type: String
    var amount: Double

    init(id: UUID = UUID(), name: String, type: String, amount: Double) {
        self.id = id
        self.name = name
        self.type = type
        self.amount = amount
    }
}

func AddItemToView(_ item: Expense) -> some View {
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

    @State private var sortOrder = [
        SortDescriptor(\Expense.amount),
        SortDescriptor(\Expense.name),
    ]

    @State private var expenseFilter: ExpenseFilter = .all

    @State private var path = [Route]()

    var body: some View {
        NavigationStack(path: $path) {
            ExpenseListView(sortDescriptors: sortOrder, filter: expenseFilter)
                .toolbar {
                    Menu {
                        Picker("Filter", selection: $expenseFilter) {
                            ForEach(ExpenseFilter.allCases) { option in
                                Text(option.title).tag(option)
                            }
                        }
                    } label: {
                        Label("Filter", systemImage: "line.3.horizontal.decrease.circle")
                    }

                    Menu {
                        Picker("Sort", selection: $sortOrder) {
                            Text("Sort by Amount")
                                .tag([
                                    SortDescriptor(\Expense.amount),
                                    SortDescriptor(\Expense.name),
                                ])

                            Text("Sort by Name")
                                .tag([
                                    SortDescriptor(\Expense.name),
                                    SortDescriptor(\Expense.amount),
                                ])
                        }
                    } label: {
                        Label("Sort", systemImage: "arrow.up.arrow.down")
                    }
                }
                .navigationTitle("iExpense")
                .navigationDestination(for: Route.self) { _ in
                    AddView(path: $path)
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
}

#Preview {
    ContentView()
}
