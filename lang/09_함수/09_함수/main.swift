//
//  main.swift
//  09_함수
//
//  Created by electrozone on 3/25/26.
//

import Foundation

func integerSum(num1: Int, num2: Int) -> Int{
    return num1 + num2
}

print(integerSum(num1: 1, num2: 2))
print(integerSum(num1: 10, num2: 20))

func integerSum1(_ num1: Int,_ num2: Int) -> Int{
    return num1 + num2
}

print(integerSum1(2, 3))

func integerSum2(숫자1 num1 : Int,숫자2 num2 : Int) -> Int{
    return num1 + num2
}

print(integerSum2(숫자1: 10, 숫자2: 20))

// 기본값
func greeting(friend: String, me:String="조조"){
    print("Hello \(friend)! I'm \(me)")
}

greeting(friend: "유비")
greeting(friend: "장비", me: "유비")

// Ex
// 시작 숫자부터 끝 숫자의 합계를 구하는 함수 만들기
//func addRange(start:Int,end:Int) -> Int{
//    let lowerBound = min(start, end)
//    let upperBound = max(start, end)
//    
//    return (lowerBound...upperBound).reduce(0, +)
//}
//
//let startNumber = 1
//let endNumber = 100
//
//print("\(startNumber)부터 \(endNumber)까지의 합은 \(addRange(start: startNumber, end: endNumber)) 입니다.")


func addRange(start: Int, end:Int) -> String{
    var sum: Int = 0
    for i in start...end{
        sum+=i
    }
    return "\(start)부터 \(end)까지의 합은 \(sum) 입니다."
}
print(addRange(start: 1, end : 100))
// 1부터 100까지의 합은 5050 입니다.



//Ex
// 해당 범위의 짝수와 홀수를 판단하여 합계를 구하는 함수 만들기

func evenRange(start: Int, end: Int) -> String {
    var sum = 0
    
    for number in start...end {
        if number % 2 == 0 {
            sum += number
        }
    }
    
    return "\(start)부터 \(end)까지의 수중 짝수의 합은 \(sum) 입니다."
}

func oddRange(start: Int, end: Int) -> String {
    var sum = 0
    
    for number in start...end {
        if number % 2 == 1 {
            sum += number
        }
    }
    
    return "\(start)부터 \(end)까지의 수중 홀수의 합은 \(sum) 입니다."
}

print(evenRange(start: 1, end: 10))
print(oddRange(start: 1, end: 10))
// 1부터 10까지의 수중 짝수의 합은 30 입니다.
// 1부터 10까지의 수중 홀수의 합은 25 입니다.
// 입력된 항복이 잘못 되었습니다.

func shortRange(_ type: String, _ start: Int, _ end: Int) -> String {
    var sum = 0
    if type == "even" { for i in start...end where i % 2 == 0 { sum += i }; return "\(start)부터 \(end)까지의 수중 짝수의 합은 \(sum) 입니다." }
    if type == "odd" { for i in start...end where i % 2 == 1 { sum += i }; return "\(start)부터 \(end)까지의 수중 홀수의 합은 \(sum) 입니다." }
    return "입력된 항목이 잘못 되었습니다."
}

print(shortRange("even", 1, 10))
print(shortRange("odd", 1, 10))
print(shortRange("abc", 1, 10))

func evenSum(start: Int, end: Int) -> String {
    var sum = 0
    for i in min(start, end)...max(start, end) {
        if i % 2 == 0 { sum += i }
    }
    return "\(min(start, end))부터 \(max(start, end))까지의 수중 짝수의 합은 \(sum) 입니다."
}
func oddSum(start: Int, end: Int) -> String {
    var sum = 0
    for i in min(start, end)...max(start, end) {
        if i % 2 == 1 { sum += i }
    }
    return "\(min(start, end))부터 \(max(start, end))까지의 수중 홀수의 합은 \(sum) 입니다."
}

let startNumber2 = 1
let endNumber2 = 10
func numberSum(type: String, start: Int, end: Int) -> String {
    if type == "even" {
        return evenSum(start: start, end: end)
    }
    
    if type == "odd" {
        return oddSum(start: start, end: end)
    }
    
    return "입력된 항목이 잘못 되었습니다."
}

print(numberSum(type: "even", start: startNumber2, end: endNumber2))
print(numberSum(type: "odd", start: startNumber2, end: endNumber2))
print(numberSum(type: "abc", start: startNumber2, end: endNumber2))

//
//// 1. 범위 정렬, 2. 합계 계산, 3. 타입 판단 및 결과 출력
//func getRange(_ s: Int, _ e: Int) -> ClosedRange<Int> { min(s, e)...max(s, e) }
//
//func getSum(_ r: ClosedRange<Int>, _ isEven: Bool) -> Int { r.filter { ($0 % 2 == 0) == isEven }.reduce(0, +) }
//
//func decisionRange(type: String, start: Int, end: Int) -> String {
//    let r = getRange(start, end)
//    if type == "even" { return "\(getSum(r, true))" }
//    if type == "odd" { return "\(getSum(r, false))" }
//    return "Error: 잘못된 타입입니다."
//}
//
//// 한 줄로 출력
//["even", "odd", "abc"].forEach { print(decisionRange(type: $0, start: 10, end: 1)) }
//
// overloading :  함수의 이름은 중복되도 매개변수의 갯수로 구분이 가능
//
// 도형의 면적, 둘레를 구하는 함수 (원, 직사각형, 직각삼각형)

func shape(_ r: Double){
    let pi=3.14159
    let area=pi*r*r
    let border = 2*pi*r
    print("원의 면적은 \(area), 둘레: \(border) ")
}

func shape(_ w: Int, _ h: Int){
    let area = w*h
    let border = 2*(w+h)
    print("넓이 \(area), 둘레: \(border)")
}

func shape(_ w: Int, _ h: Int, _ l: Int){
    let area = w*h/2
    let border = w+h+1
    print("넓이 : \(area), 둘레 : \(border)")
}

shape(3)
shape(5, 6)
shape(5,6,7)

// 여러개의 return value
func sizeConverter(_ length: Float) -> (yards: Float, centimeter: Float, meter: Float){
    let yards = length * 0.0277778
    let centimeter = length * 2.54
    let meter = length * 0.0254
    
    return (yards, centimeter, meter)
}

let lengthTuple = sizeConverter(20)
print(lengthTuple)
print(lengthTuple.meter)

// 가변인자
func mean(score: Int...) -> Double{
    print(type(of: score))
    var total = 0
    for i in score{
        total += i
    }
    return Double(total) / Double(score.count)
}
print(mean(score: 10, 20, 30))
print(mean(score: 10, 20, 30, 40, 50))
