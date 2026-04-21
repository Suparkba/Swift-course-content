//
//  main.swift
//  Ex01
//
//  Created by electrozone on 3/25/26.
//

import Foundation

/*
 Input your decimal no. :5
 *
 **
 ***
 ****
 *****
 ****
 ***
 **
 *
 
 
 */

print("Input your decimal no. : ", terminator: "")

if let input = readLine(), let number = Int(input), number > 0 {
    for count in 1...number {
        print(String(repeating: "*", count: count))
    }
    if number > 1 {
        for count in stride(from: number - 1, through: 1, by: -1) {
            print(String(repeating: "*", count: count))
        }
    }
} else {
    print("Invalid input")
}

