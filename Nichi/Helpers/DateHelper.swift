// MARK: - Helpers/DateHelpers.swift
import Foundation

extension Calendar {
    func startOfDay(for date: Date) -> Date {
        return self.dateInterval(of: .day, for: date)?.start ?? date
    }
    
    func endOfDay(for date: Date) -> Date {
        guard let start = self.dateInterval(of: .day, for: date)?.start else { return date }
        return self.date(byAdding: .day, value: 1, to: start)!.addingTimeInterval(-1)
    }
    
    func isDate(_ date1: Date, sameDayAs date2: Date) -> Bool {
        return self.isDate(date1, equalTo: date2, toGranularity: .day)
    }
    
    func numberOfDaysInMonth(for date: Date) -> Int {
        return self.range(of: .day, in: .month, for: date)?.count ?? 30
    }
    
    func firstDayOfMonth(for date: Date) -> Date {
        let components = self.dateComponents([.year, .month], from: date)
        return self.date(from: components) ?? date
    }
    
    func lastDayOfMonth(for date: Date) -> Date {
        let firstDay = firstDayOfMonth(for: date)
        let nextMonth = self.date(byAdding: .month, value: 1, to: firstDay)!
        return self.date(byAdding: .day, value: -1, to: nextMonth)!
    }
}

extension Date {
    var dayOfYear: Int {
        return Calendar.current.ordinality(of: .day, in: .year, for: self) ?? 1
    }
    
    var weekOfYear: Int {
        return Calendar.current.component(.weekOfYear, from: self)
    }
    
    var isToday: Bool {
        return Calendar.current.isDateInToday(self)
    }
    
    var formattedForStorage: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: self)
    }
    
    static func from(storageString: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.date(from: storageString)
    }
    
    func adding(days: Int) -> Date {
        return Calendar.current.date(byAdding: .day, value: days, to: self) ?? self
    }
    
    func adding(months: Int) -> Date {
        return Calendar.current.date(byAdding: .month, value: months, to: self) ?? self
    }
}
