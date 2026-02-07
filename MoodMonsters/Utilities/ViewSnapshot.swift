//
//  ViewSnapshot.swift
//  Mood Monsters
//
//  Render a SwiftUI view as UIImage for sharing.
//

import SwiftUI
import UIKit

extension View {
    /// Renders the view as UIImage. Pass size for consistent output (SwiftUI often reports zero intrinsic size).
    func snapshot(size: CGSize = CGSize(width: 350, height: 420)) -> UIImage? {
        let controller = UIHostingController(rootView: self)
        let view = controller.view!
        view.bounds = CGRect(origin: .zero, size: size)
        view.backgroundColor = .clear
        controller.view.layoutIfNeeded()
        let format = UIGraphicsImageRendererFormat()
        format.scale = UIScreen.main.scale
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        return renderer.image { _ in
            view.drawHierarchy(in: CGRect(origin: .zero, size: size), afterScreenUpdates: true)
        }
    }
}
