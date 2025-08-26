// MARK: - Helpers/HapticManager.swift
import UIKit

class HapticManager {
    static let shared = HapticManager()
    
    private let lightImpact = UIImpactFeedbackGenerator(style: .light)
    private let mediumImpact = UIImpactFeedbackGenerator(style: .medium)
    private let heavyImpact = UIImpactFeedbackGenerator(style: .heavy)
    private let selection = UISelectionFeedbackGenerator()
    private let notification = UINotificationFeedbackGenerator()
    
    private init() {}
    
    func pageTurn() {
        mediumImpact.impactOccurred()
    }
    
    func toolSelection() {
        selection.selectionChanged()
    }
    
    func dateSelection() {
        lightImpact.impactOccurred()
    }
    
    func longPress() {
        heavyImpact.impactOccurred()
    }
    
    func success() {
        notification.notificationOccurred(.success)
    }
    
    func error() {
        notification.notificationOccurred(.error)
    }
}
