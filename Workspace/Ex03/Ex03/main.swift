//
//  main.swift
//  Ex03
//
//  Created by electrozone on 3/25/26.
//

import Foundation

/*
 Input your decimal no. :4
 
 4's factorial value = 24
 */
//
//print("Input your decimal no. :", terminator: "")
//
//if let input = readLine(), let number = Int(input) {
//    var factorial = 1
//
//    for i in 1...number {
//        factorial *= i
//    }
//
//    print("\(number)'s factorial value = \(factorial)")
//} else {
//    print("숫자를 입력하세요.")
//}

var resultNum = 1
print("Input your decimal no. :", terminator: "")
var inpNum = Int(readLine()!)

if let repNum: Int = inpNum {
    action(repNum:repNum)
}else{
    print("Wrong no.")
}

func action(repNum: Int){
    for i in 1...repNum{
        resultNum *= i
    }
    print("\(repNum)'s factorial value = \(resultNum)")
    
}
