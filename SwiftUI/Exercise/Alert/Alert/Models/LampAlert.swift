import Foundation

enum LampAlert: Identifiable {
    case alreadyOn
    case turnOff
    case remove

    var id: Self { self }

    var title: String {
        switch self {
        case .alreadyOn:
            return "현재 on 상태 입니다."
        case .turnOff:
            return "램프를 끄겠습니까 ?"
        case .remove:
            return "램프를 제거 할까요 ?"
        }
    }
}
