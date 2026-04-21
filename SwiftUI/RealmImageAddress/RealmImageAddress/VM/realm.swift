//
//  realm.swift
//  RealmImageAddress
//
//  Created by Codex.
//

import Combine
import Foundation
import Realm
import RealmSwift

@MainActor
final class RealmViewModel: ObservableObject {
    @Published private(set) var cards: [AddressCard] = []

    private let realm: Realm
    private var token: NotificationToken?

    init() {
        do {
            realm = try Realm()
            observeCards()
        } catch {
            fatalError("Failed to open Realm: \(error.localizedDescription)")
        }
    }

    deinit {
        token?.invalidate()
    }

    func addCard(name: String, phoneNumber: String, address: String, relation: String, imageData: Data?) {
        let card = AddressCard()
        card.name = name
        card.phoneNumber = phoneNumber
        card.address = address
        card.relation = relation
        card.imageData = imageData

        write {
            realm.add(card)
        }
    }

    func updateCard(_ card: AddressCard, name: String, phoneNumber: String, address: String, relation: String, imageData: Data?) {
        guard let storedCard = realm.object(ofType: AddressCard.self, forPrimaryKey: card.id) else {
            return
        }

        write {
            storedCard.name = name
            storedCard.phoneNumber = phoneNumber
            storedCard.address = address
            storedCard.relation = relation
            storedCard.imageData = imageData
        }
    }

    func deleteCard(_ card: AddressCard) {
        guard let storedCard = realm.object(ofType: AddressCard.self, forPrimaryKey: card.id) else {
            return
        }

        write {
            realm.delete(storedCard)
        }
    }

    private func observeCards() {
        let results = realm.objects(AddressCard.self).sorted(byKeyPath: "createdAt", ascending: false)
        cards = Array(results)

        token = results.observe { [weak self] changes in
            guard let self else { return }

            switch changes {
            case .initial(let collection), .update(let collection, _, _, _):
                self.cards = Array(collection)
            case .error(let error):
                assertionFailure("Failed to observe Realm changes: \(error.localizedDescription)")
            }
        }
    }

    private func write(_ block: () -> Void) {
        do {
            try realm.write {
                block()
            }
        } catch {
            assertionFailure("Failed to write Realm data: \(error.localizedDescription)")
        }
    }
}
