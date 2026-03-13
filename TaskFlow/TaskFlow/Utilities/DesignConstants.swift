import SwiftUI

enum Design {
    enum Spacing {
        static let small: Double = 4
        static let medium: Double = 8
        static let large: Double = 16
        static let extraLarge: Double = 24
    }

    enum Corner {
        static let small: Double = 8
        static let medium: Double = 12
        static let large: Double = 16
    }

    enum Animation {
        static let standard: SwiftUI.Animation = .smooth(duration: 0.3)
        static let spring: SwiftUI.Animation = .bouncy(duration: 0.4)
    }
}
