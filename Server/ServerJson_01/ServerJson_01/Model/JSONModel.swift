//
//  JSONModel.swift
//  ServerJson_01
//
//  Created by electrozone on 3/31/26.
//

import Foundation

struct StudentJSON: Decodable{            //JSON 에서 리스트 로바꿔주는게 디코더
    let code: String
    let phone: String
    let name: String
    let dept: String
}

extension StudentJSON: Hashable{     //Hashable 퍼포먼스가 좋아진다
    func hash(into hasher: inout Hasher) {
        hasher.combine(code)
    }
}

