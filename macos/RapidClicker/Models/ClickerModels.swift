import Foundation

enum ClickPositionMode: String, CaseIterable, Identifiable {
    case cursor = "Current cursor position"
    case custom = "Custom coordinates"

    var id: Self { self }
}

enum MouseButtonOption: String, CaseIterable, Identifiable {
    case left = "Left"
    case right = "Right"
    case middle = "Middle"

    var id: Self { self }
}

enum ClickTypeOption: String, CaseIterable, Identifiable {
    case single = "Single"
    case double = "Double"

    var id: Self { self }
}

enum ClickRepeatMode: String, CaseIterable, Identifiable {
    case continuously = "Continuously"
    case customCount = "Custom count"

    var id: Self { self }
}
