// MARK: - Helpers/OrientationHelpers.swift
import UIKit
import SwiftUI

class OrientationManager: ObservableObject {
    @Published var orientation: UIDeviceOrientation = UIDevice.current.orientation
    
    init() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(orientationDidChange),
            name: UIDevice.orientationDidChangeNotification,
            object: nil
        )
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc private func orientationDidChange() {
        DispatchQueue.main.async {
            self.orientation = UIDevice.current.orientation
        }
    }
    
    var isLandscape: Bool {
        return orientation.isLandscape
    }
    
    var isPortrait: Bool {
        return orientation.isPortrait || orientation == .unknown
    }
}

