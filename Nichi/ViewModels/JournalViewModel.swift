// MARK: - ViewModels/JournalViewModel.swift
import Foundation
import SwiftUI
import Combine

@MainActor // <-- 1. Mark the whole class to run on the Main Actor
class JournalViewModel: ObservableObject {
    @Published var currentDate: Date = Date()
    @Published var isShowingTableOfContents: Bool = false
    @Published var currentPageData: PageData = PageData()
    @Published var nextPageData: PageData = PageData() // For spreads
    
    // 2. No cancellables needed anymore
    // private var cancellables = Set<AnyCancellable>()
    
    init() {
        // 3. REMOVED: Initializer is now lightweight. No blocking file I/O.
        // loadCurrentPage()
        // setupDateChangeListener()
    }
    
    // 4. REMOVED: No longer using a Combine sink for date changes.
    /*
    private func setupDateChangeListener() {
        $currentDate
            .sink { [weak self] newDate in
                self?.loadCurrentPage() // This was the old, blocking approach
            }
            .store(in: &cancellables)
    }
    */
    
    // MARK: - Page Navigation
    func nextDay() {
        // 5. Wrap the work in a non-blocking Task
        Task {
            await saveCurrentPage()
            guard let nextDate = Calendar.current.date(byAdding: .day, value: 1, to: currentDate) else { return }
            currentDate = nextDate
            await loadCurrentPage() // Explicitly load after date change
        }
        HapticManager.shared.pageTurn() // Haptics can fire immediately
    }
    
    func previousDay() {
        Task {
            await saveCurrentPage()
            guard let prevDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate) else { return }
            currentDate = prevDate
            await loadCurrentPage()
        }
        HapticManager.shared.pageTurn()
    }
    
    func goToDate(_ date: Date) {
        Task {
            await saveCurrentPage()
            currentDate = date
            isShowingTableOfContents = false
            await loadCurrentPage()
        }
        HapticManager.shared.dateSelection()
    }
    
    func goToToday() {
        Task {
            await saveCurrentPage()
            currentDate = Date()
            isShowingTableOfContents = false
            await loadCurrentPage()
        }
    }
    
    func showTableOfContents() {
        Task {
            await saveCurrentPage()
            isShowingTableOfContents = true
        }
    }
    
    func hideTableOfContents() {
        isShowingTableOfContents = false
    }
    
    // MARK: - Data Management
    // 6. Make data management functions async
    func loadCurrentPage() async {
        do {
            try await currentPageData.load(for: currentDate)
            // Load next day for spread view
            if let nextDate = Calendar.current.date(byAdding: .day, value: 1, to: currentDate) {
                try await nextPageData.load(for: nextDate)
            }
        } catch {
            print("Error loading page data: \(error)")
        }
    }
    
    private func saveCurrentPage() async {
        do {
            try await currentPageData.save()
            try await nextPageData.save()
        } catch {
            print("Error saving page data: \(error)")
        }
    }
    
    // MARK: - Month Navigation Helpers (No changes needed here)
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
