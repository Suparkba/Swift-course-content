//
//  main.swift
//  05_Optional
//
//  Created by electrozone on 3/25/26.
//

import Foundation


/* Optional
 - 데이터가 있을수도 있고 없을 수도 있다.
 - nil값을 포함할수도 있고 안할수도 있다.
 */

// 암시적 추출 옵셔널 : Forced Unwrapping(메모리 체크없이 무조건 Unwrapping)
let constantNum = 100
var optionalNum: Int? = nil
optionalNum = 100
print(optionalNum! + 10)

// Optional Unwrapping
// nil check + 안전한 추출값 추출 (memory에 변수의 값이 있는지 없는지를 확인하고 추출한다)

var myName : String? = nil
myName = "apple"
if let name = myName {
    print("Hello, \(name)")
}else{
    print("nil")
}

var myName2: String? = "James"
var yourName2: String? = nil

if let name2 = myName2, let friend = yourName2{
    print("\(name2) and \(friend)")
}else{
    print("nil")
}

// guard let
func multiplyByTen(value: Int?){
    guard let number = value, number < 10 else{
        return
    }
    let result = number * 10
    print(result)
}

multiplyByTen(value: 5)
