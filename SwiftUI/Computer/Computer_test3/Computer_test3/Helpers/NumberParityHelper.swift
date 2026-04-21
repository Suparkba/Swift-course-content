//
//  NumberParityHelper.swift
//  Computer_test3
//
//  Created by electrozone on 3/26/26.
//

import Foundation

enum NumberParityHelper {
    static func isEven(_ value: Int) -> Bool {
        value.isMultiple(of: 2)
    }
}
