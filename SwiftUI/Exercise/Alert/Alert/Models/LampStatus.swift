import Foundation

enum LampStatus {
    case on
    case off
    case removed

    var imageName: String {
        switch self {
        case .on:
            return "KakaoTalk_Photo_2026-03-27-12-22-45 2"
        case .off, .removed:
            return "KakaoTalk_Photo_2026-03-27-12-22-45 1"
        }
    }
}
