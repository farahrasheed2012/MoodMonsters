//
//  MonsterView.swift
//  Mood Monsters
//
//  Procedural monster drawn with SwiftUI shapes. Idle breathing + blinking.
//

import SwiftUI

struct MonsterView: View {
    let definition: MonsterDefinition
    var size: CGFloat = 200
    var showBackground: Bool = true

    @State private var breathe: CGFloat = 1
    @State private var eyesClosed = false

    var body: some View {
        ZStack {
            if showBackground {
                RoundedRectangle(cornerRadius: 24)
                    .fill(definition.colors.secondaryColor.opacity(0.3))
                    .frame(width: size + 48, height: size + 80)
            }

            VStack(spacing: 0) {
                accessoriesTop
                bodyShape
                accessoriesBottom
            }
            .frame(width: size, height: size + 40)
            .scaleEffect(breathe)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) { breathe = 1.06 }
            startBlinking()
        }
    }

    private var bodyShape: some View {
        ZStack {
            bodyPath
            eyesView
            mouthView
        }
        .frame(width: size, height: size)
    }

    private var bodyPath: some View {
        Group {
            switch definition.bodyShape {
            case .round:
                Circle()
                    .fill(definition.colors.primaryColor)
                    .overlay(Circle().stroke(definition.colors.accentColor, lineWidth: 3))
                    .frame(width: size * 0.9, height: size * 0.9)
            case .spiky:
                StarShape(points: 8, innerRatio: 0.5)
                    .fill(definition.colors.primaryColor)
                    .overlay(StarShape(points: 8, innerRatio: 0.5).stroke(definition.colors.accentColor, lineWidth: 2))
                    .frame(width: size * 0.85, height: size * 0.85)
            case .blobby:
                RoundedRectangle(cornerRadius: size * 0.35)
                    .fill(definition.colors.primaryColor)
                    .overlay(RoundedRectangle(cornerRadius: size * 0.35).stroke(definition.colors.accentColor, lineWidth: 3))
                    .frame(width: size * 0.85, height: size * 0.9)
            case .tall:
                Ellipse()
                    .fill(definition.colors.primaryColor)
                    .overlay(Ellipse().stroke(definition.colors.accentColor, lineWidth: 3))
                    .frame(width: size * 0.7, height: size * 0.95)
            case .tiny:
                Circle()
                    .fill(definition.colors.primaryColor)
                    .overlay(Circle().stroke(definition.colors.accentColor, lineWidth: 2))
                    .frame(width: size * 0.6, height: size * 0.6)
            }
        }
    }

    private var eyesView: some View {
        Group {
            if eyesClosed {
                eyesClosedView
            } else {
                switch definition.eyeStyle {
                case .big:
                    HStack(spacing: size * 0.2) {
                        eyeCircle(size: size * 0.18)
                        eyeCircle(size: size * 0.18)
                    }
                case .tiny:
                    HStack(spacing: size * 0.25) {
                        eyeCircle(size: size * 0.08)
                        eyeCircle(size: size * 0.08)
                    }
                case .oneEye:
                    eyeCircle(size: size * 0.2)
                case .manyEyes:
                    HStack(spacing: size * 0.08) {
                        ForEach(0..<4, id: \.self) { _ in eyeCircle(size: size * 0.1) }
                    }
                case .sleepy:
                    HStack(spacing: size * 0.2) {
                        eyeArc(up: false)
                        eyeArc(up: false)
                    }
                case .wide:
                    HStack(spacing: size * 0.15) {
                        Ellipse().fill(definition.colors.accentColor).frame(width: size * 0.12, height: size * 0.22)
                        Ellipse().fill(definition.colors.accentColor).frame(width: size * 0.12, height: size * 0.22)
                    }
                    .offset(y: -size * 0.08)
                }
            }
        }
        .offset(y: -size * 0.12)
    }

    private func eyeCircle(size: CGFloat) -> some View {
        Circle()
            .fill(definition.colors.accentColor)
            .overlay(Circle().fill(.black).frame(width: size * 0.5, height: size * 0.5))
            .frame(width: size, height: size)
    }

    private var eyesClosedView: some View {
        HStack(spacing: definition.eyeStyle == .oneEye ? 0 : size * 0.2) {
            ForEach(0..<(definition.eyeStyle == .oneEye ? 1 : 2), id: \.self) { _ in
                Rectangle()
                    .fill(definition.colors.accentColor)
                    .frame(width: definition.eyeStyle == .oneEye ? size * 0.25 : size * 0.18, height: 4)
            }
        }
    }

    private func eyeArc(up: Bool) -> some View {
        Ellipse()
            .trim(from: up ? 0 : 0.5, to: up ? 0.5 : 1)
            .stroke(definition.colors.accentColor, lineWidth: 4)
            .frame(width: size * 0.15, height: size * 0.1)
            .rotationEffect(.degrees(up ? 0 : 180))
    }

    private var mouthView: some View {
        Group {
            switch definition.mouthStyle {
            case .smile:
                Ellipse()
                    .trim(from: 0.25, to: 0.75)
                    .stroke(definition.colors.accentColor, lineWidth: 4)
                    .frame(width: size * 0.3, height: size * 0.15)
                    .rotationEffect(.degrees(-90))
            case .frown:
                Ellipse()
                    .trim(from: 0.25, to: 0.75)
                    .stroke(definition.colors.accentColor, lineWidth: 4)
                    .frame(width: size * 0.3, height: size * 0.15)
                    .rotationEffect(.degrees(90))
            case .zigzag:
                Path { p in
                    p.move(to: CGPoint(x: size * 0.35, y: size * 0.52))
                    p.addLine(to: CGPoint(x: size * 0.5, y: size * 0.48))
                    p.addLine(to: CGPoint(x: size * 0.65, y: size * 0.52))
                }
                .stroke(definition.colors.accentColor, lineWidth: 4)
            case .tiny:
                Circle()
                    .fill(definition.colors.accentColor)
                    .frame(width: size * 0.06, height: size * 0.06)
                    .offset(y: size * 0.18)
            case .huge:
                Ellipse()
                    .trim(from: 0.2, to: 0.8)
                    .stroke(definition.colors.accentColor, lineWidth: 5)
                    .frame(width: size * 0.5, height: size * 0.25)
                    .rotationEffect(.degrees(-90))
                    .offset(y: size * 0.1)
            }
        }
        .offset(y: size * 0.15)
    }

    private var accessoriesTop: some View {
        Group {
            switch definition.accessory {
            case .horns:
                HStack(spacing: size * 0.5) {
                    horn(flip: false)
                    horn(flip: true)
                }
                .offset(y: -size * 0.05)
            case .antennae:
                HStack(spacing: size * 0.4) {
                    antenna(flip: false)
                    antenna(flip: true)
                }
                .offset(y: -size * 0.08)
            case .wings:
                HStack(spacing: size * 0.7) {
                    wing(flip: false)
                    wing(flip: true)
                }
                .offset(y: size * 0.05)
            default:
                EmptyView()
            }
        }
        .frame(height: size * 0.25)
    }

    private func horn(flip: Bool) -> some View {
        Triangle()
            .fill(definition.colors.secondaryColor)
            .frame(width: size * 0.2, height: size * 0.25)
            .scaleEffect(x: flip ? -1 : 1)
            .rotationEffect(.degrees(-20))
    }

    private func antenna(flip: Bool) -> some View {
        VStack(spacing: 0) {
            Circle()
                .fill(definition.colors.accentColor)
                .frame(width: size * 0.12, height: size * 0.12)
            Rectangle()
                .fill(definition.colors.secondaryColor)
                .frame(width: 3, height: size * 0.15)
        }
        .scaleEffect(x: flip ? -1 : 1)
    }

    private func wing(flip: Bool) -> some View {
        Ellipse()
            .fill(definition.colors.secondaryColor.opacity(0.8))
            .frame(width: size * 0.35, height: size * 0.2)
            .scaleEffect(x: flip ? -1 : 1)
    }

    private var accessoriesBottom: some View {
        Group {
            if definition.accessory == .tentacles {
                HStack(spacing: size * 0.08) {
                    ForEach(0..<4, id: \.self) { _ in
                        Ellipse()
                            .fill(definition.colors.secondaryColor)
                            .frame(width: size * 0.12, height: size * 0.2)
                    }
                }
                .offset(y: size * 0.05)
            }
        }
        .frame(height: size * 0.2)
    }

    private func startBlinking() {
        Task {
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 2_500_000_000)
                await MainActor.run { withAnimation(.easeInOut(duration: 0.1)) { eyesClosed = true } }
                try? await Task.sleep(nanoseconds: 150_000_000)
                await MainActor.run { withAnimation(.easeInOut(duration: 0.1)) { eyesClosed = false } }
            }
        }
    }
}

// MARK: - Helper shapes

struct StarShape: Shape {
    let points: Int
    var innerRatio: CGFloat

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outer = min(rect.width, rect.height) / 2
        let inner = outer * innerRatio
        var path = Path()
        for i in 0..<(points * 2) {
            let r = i.isMultiple(of: 2) ? outer : inner
            let angle = CGFloat(i) * .pi / CGFloat(points) - .pi / 2
            let pt = CGPoint(x: center.x + r * cos(angle), y: center.y + r * sin(angle))
            if i == 0 { path.move(to: pt) } else { path.addLine(to: pt) }
        }
        path.closeSubpath()
        return path
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}
