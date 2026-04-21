//
//  main.swift
//  Ex02
//
//  Created by electrozone on 3/25/26.
//

import Foundation

// : 10의 0승 부터 10의 10승까지의 제곱승을 구하라

//let maxExponent = 10
//let maxValue = Int(pow(10.0, Double(maxExponent)))
//let width = String(maxValue).count
//
//for exponent in 0...maxExponent {
//    let value = Int(pow(10.0, Double(exponent)))
//    let padding = String(repeating: " ", count: width - String(value).count)
//    print("\(padding)\(value)")
//}

var dispNum: Double = 1.0

for _ in 0...10{
    print(String(format: "%12.0f", dispNum))
    dispNum*=10
}
