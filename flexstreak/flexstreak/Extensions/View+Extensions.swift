import SwiftUI

extension View {
    func cardStyle() -> some View {
        self
            .background(Color.brandCard)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let p1 = CGPoint(x: rect.minX, y: rect.minY + (corners.contains(.topLeft) ? radius : 0))
        let p2 = CGPoint(x: rect.minX + (corners.contains(.topLeft) ? radius : 0), y: rect.minY)
        let p3 = CGPoint(x: rect.maxX - (corners.contains(.topRight) ? radius : 0), y: rect.minY)
        let p4 = CGPoint(x: rect.maxX, y: rect.minY + (corners.contains(.topRight) ? radius : 0))
        let p5 = CGPoint(x: rect.maxX, y: rect.maxY - (corners.contains(.bottomRight) ? radius : 0))
        let p6 = CGPoint(x: rect.maxX - (corners.contains(.bottomRight) ? radius : 0), y: rect.maxY)
        let p7 = CGPoint(x: rect.minX + (corners.contains(.bottomLeft) ? radius : 0), y: rect.maxY)
        let p8 = CGPoint(x: rect.minX, y: rect.maxY - (corners.contains(.bottomLeft) ? radius : 0))
        
        path.move(to: p1)
        
        if corners.contains(.topLeft) {
            path.addArc(
                tangent1End: CGPoint(x: rect.minX, y: rect.minY),
                tangent2End: p2,
                radius: radius
            )
        } else {
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        }
        
        path.addLine(to: p3)
        
        if corners.contains(.topRight) {
            path.addArc(
                tangent1End: CGPoint(x: rect.maxX, y: rect.minY),
                tangent2End: p5,
                radius: radius
            )
        } else {
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        }
        
        path.addLine(to: p5)
        
        if corners.contains(.bottomRight) {
            path.addArc(
                tangent1End: CGPoint(x: rect.maxX, y: rect.maxY),
                tangent2End: p7,
                radius: radius
            )
        } else {
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        }
        
        path.addLine(to: p7)
        
        if corners.contains(.bottomLeft) {
            path.addArc(
                tangent1End: CGPoint(x: rect.minX, y: rect.maxY),
                tangent2End: p1,
                radius: radius
            )
        } else {
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        }
        
        path.addLine(to: p1)
        
        return path
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}
