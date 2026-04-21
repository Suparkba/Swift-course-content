//
//  AddressCard.swift
//  RealmImageAddress
//
//  Created by Codex.
//

import Foundation
import RealmSwift

final class AddressCard: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: ObjectId
    @Persisted var name: String = ""
    @Persisted var phoneNumber: String = ""
    @Persisted var address: String = ""
    @Persisted var relation: String = ""
    @Persisted var imageData: Data?
    @Persisted var createdAt: Date = Date()
}
