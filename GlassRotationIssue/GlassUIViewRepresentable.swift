//
//  GlassUIViewRepresentable.swift
//  GlassRotationIssue
//
//  Created by juniperphoton on 10/1/25.
//
import SwiftUI

#if canImport(UIKit)
extension View {
    func glassEffectUsingUIKit(
        shape: some Shape,
        regular: Bool = true,
        tintColor: UIColor? = nil
    ) -> some View {
        self.background(
            GlassUIViewRepresentable(
                shape: shape,
                regular: regular,
                tintColor: tintColor
            )
        )
    }
}

/// A UIViewRepresentable of a UIVisualEffectView with UIGlassEffect,
/// which helps create a glass effect that can response to the view's rotation transformation.
@available(iOS 26, *)
public struct GlassUIViewRepresentable<Shape: SwiftUI.Shape>: UIViewRepresentable {
    var shape: Shape
    var regular: Bool = true
    var isInteractive: Bool = true
    var tintColor: UIColor? = nil
    
    public func makeUIView(context: Context) -> some UIView {
        let effect = UIGlassEffect(style: regular ? .regular : .clear)
        effect.isInteractive = isInteractive
        effect.tintColor = nil
        let view = UIVisualEffectView(effect: effect)
        
        let backgroundView = UIView()
        backgroundView.backgroundColor = tintColor
        backgroundView.tag = 100
        backgroundView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.contentView.addSubview(backgroundView)
        
        return view
    }
    
    public func updateUIView(_ uiView: UIViewType, context: Context) {
        guard let view = uiView as? UIVisualEffectView,
              let effect = view.effect as? UIGlassEffect,
              let backgroundView = view.contentView.viewWithTag(100)
        else {
            return
        }
        
        effect.isInteractive = isInteractive
        
        if tintColor == .clear {
            backgroundView.alpha = 0
        } else {
            backgroundView.alpha = 1
            backgroundView.backgroundColor = tintColor
        }
        
        if type(of: shape) == Capsule.self {
            view.cornerConfiguration = .capsule()
            backgroundView.cornerConfiguration = .capsule()
        } else if type(of: shape) == Circle.self {
            // TODO: We need to change the frame of the UIVisualEffectView as well as the backgroundView
            // to achieve the circle shape.
        } else if let rect = shape as? RoundedRectangle {
            view.cornerConfiguration = .corners(radius: .fixed(rect.cornerSize.width))
            backgroundView.cornerConfiguration = .corners(radius: .fixed(rect.cornerSize.width))
        } else if shape is Rectangle {
            view.cornerConfiguration = .uniformCorners(radius: .fixed(0))
            backgroundView.cornerConfiguration = .uniformCorners(radius: .fixed(0))
        }
    }
}
#endif
