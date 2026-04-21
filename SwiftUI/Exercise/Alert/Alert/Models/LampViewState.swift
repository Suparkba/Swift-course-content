import Foundation

struct LampViewState {
    var lampStatus: LampStatus = .off
    var activeAlert: LampAlert?

    mutating func handleTurnOnTap() {
        if lampStatus == .on {
            activeAlert = .alreadyOn
        } else {
            lampStatus = .on
        }
    }

    mutating func handleTurnOffTap() {
        activeAlert = .turnOff
    }

    mutating func handleRemoveTap() {
        activeAlert = .remove
    }

    mutating func dismissAlert() {
        activeAlert = nil
    }

    mutating func confirmTurnOff() {
        lampStatus = .off
        activeAlert = nil
    }

    mutating func chooseTurnOffInsteadOfRemove() {
        lampStatus = .off
        activeAlert = nil
    }

    mutating func chooseTurnOnInsteadOfRemove() {
        lampStatus = .on
        activeAlert = nil
    }

    mutating func confirmRemove() {
        lampStatus = .removed
        activeAlert = nil
    }
}
