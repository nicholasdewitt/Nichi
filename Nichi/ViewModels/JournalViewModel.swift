// MARK: - ViewModels/JournalViewModel.swift
import Foundation
import SwiftUI
import Combine

class JournalViewModel: ObservableObject {
    @Published var currentDate: Date = Date()
    @Published var isShowingTableOfContents: Bool = false
    @Published var currentPageData: PageData = PageData()
    @Published var nextPageData: PageData = PageData() // For spreads
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadCurrentPage()
        setupDateChangeListener()
    }
    
    private func setupDateChangeListener() {
        $currentDate
            .sink { [weak self] newDate in
                self?.loadCurrentPage()
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Page Navigation
    func nextDay() {
        guard let nextDate = Calendar.current.date(byAdding: .day, value: 1, to: currentDate) else { return }
        saveCurrentPage()
        currentDate = nextDate
        HapticManager.shared.pageTurn()
    }
    
    func previousDay() {
        guard let prevDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate) else { return }
        saveCurrentPage()
        currentDate = prevDate
        HapticManager.shared.pageTurn()
    }
    
    func goToDate(_ date: Date) {
        saveCurrentPage()
        currentDate = date
        isShowingTableOfContents = false
        HapticManager.shared.dateSelection()
    }
    
    func goToToday() {
        saveCurrentPage()
        currentDate = Date()
        isShowingTableOfContents = false
    }
    
    func showTableOfContents() {
        saveCurrentPage()
        isShowingTableOfContents = true
    }
    
    func hideTableOfContents() {
        isShowingTableOfContents = false
    }
    
    // MARK: - Data Management
    private func loadCurrentPage() {
        do {
            try currentPageData.load(for: currentDate)
            // Load next day for spread view
            if let nextDate = Calendar.current.date(byAdding: .day, value: 1, to: currentDate) {
                try nextPageData.load(for: nextDate)
            }
        } catch {
            print("Error loading page data: \(error)")
        }
    }
    
    private func saveCurrentPage() {
        do {
            try currentPageData.save()
            try nextPageData.save()
        } catch {
            print("Error saving page data: \(error)")
        }
    }
    
    // MARK: - Month Navigation Helpers
    var isFirstDayOfMonth: Bool {
        Calendar.current.component(.day, from: currentDate) == 1
    }
    
    var isLastDayOfMonth: Bool {
        guard let range = Calendar.current.range(of: .day, in: .month, for: currentDate) else { return false }
        return Calendar.current.component(.day, from: currentDate) == range.count
    }
    
    func getMonthRange() -> ClosedRange<Date> {
        let calendar = Calendar.current
        let startOfMonth = calendar.dateInterval(of: .month, for: currentDate)?.start ?? currentDate
        let endOfMonth = calendar.dateInterval(of: .month, for: currentDate)?.end ?? currentDate
        return startOfMonth...endOfMonth
    }
}
