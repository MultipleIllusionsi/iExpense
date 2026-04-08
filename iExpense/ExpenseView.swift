//
//  ExpenseView.swift
//  iExpense
//
//  Created by Сергей Захаров on 09.04.2026.
//

import SwiftData
import SwiftUI

enum ExpenseFilter: String, CaseIterable, Identifiable {
    case all
    case personal
    case business

    var id: String { rawValue }

    var title: String {
        switch self {
        case .all: "All"
        case .personal: "Personal"
        case .business: "Business"
        }
    }
}

/// `Query(sort:)` must be initialized with values passed into `init`; it cannot read `@State` from the outer view.
/// When `sortDescriptors` changes, SwiftUI recreates this view and the query uses the new sort order.
struct ExpenseListView: View {
    let filter: ExpenseFilter

    @Environment(\.modelContext) private var modelContext
    @Query private var expenses: [Expense]

    init(sortDescriptors: [SortDescriptor<Expense>], filter: ExpenseFilter) {
        self.filter = filter
        _expenses = Query(sort: sortDescriptors)
    }

    private var personalExpenses: [Expense] {
        expenses.filter { $0.type == "Personal" }
    }

    private var businessExpenses: [Expense] {
        expenses.filter { $0.type == "Business" }
    }

    private var showPersonalSection: Bool {
        (filter == .all || filter == .personal) && !personalExpenses.isEmpty
    }

    private var showBusinessSection: Bool {
        (filter == .all || filter == .business) && !businessExpenses.isEmpty
    }

    private var emptyFilterMessage: String {
        switch filter {
        case .all: "No expenses"
        case .personal: "No personal expenses"
        case .business: "No business expenses"
        }
    }

    var body: some View {
        List {
            if expenses.isEmpty {
                Text("No expenses")
                    .font(.headline)
                    .foregroundStyle(.gray)
            } else if !showPersonalSection && !showBusinessSection {
                Text(emptyFilterMessage)
                    .font(.headline)
                    .foregroundStyle(.gray)
            } else {
                if showPersonalSection {
                    Section("Personal") {
                        ForEach(personalExpenses) { item in
                            AddItemToView(item)
                        }
                        .onDelete(perform: removePersonalExpenses)
                    }
                }

                if showBusinessSection {
                    Section("Business") {
                        ForEach(businessExpenses) { item in
                            AddItemToView(item)
                        }
                        .onDelete(perform: removeBusinessExpenses)
                    }
                }
            }
        }
    }

    private func removePersonalExpenses(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(personalExpenses[index])
        }
    }

    private func removeBusinessExpenses(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(businessExpenses[index])
        }
    }
}
