//
//  main.swift
//  11_클래스
//
//  Created by greg0046 on 3/26/26.
//

import Foundation

class Sample1{
    var sampleProperty : Int = 10
    let fixedSampleProperty : Int = 10
    static var typeProperty : Int = 100
    
    func instanceMethod(){
        print("Instance Method")
    }
    
    static func typeMethod(){
        print("Type Method")
    }
}

var sample1: Sample1 = Sample1()
print(sample1.sampleProperty)

// Class와 Struct
// 클래스와 구조체는 프로그램의 코드를 조직화하기 위해 일반적으로 사용합니다.
// 객체지향 프로그램을 위한 필수 요소이기도 하다.

struct Resolution{
    var width = 0
    var height = 0
}

class VideoMode{
    var resolution = Resolution()
    var interlaced: Bool = false
    var frameRate = 0.0
    var name : String?
}

let someVideoMode = VideoMode()
someVideoMode.resolution.width = 1920
someVideoMode.resolution.height = 1080

// 시험 점수 총점 및 평균 출력 // 전체가 하나의 class이므로 따로 import 해주지 않아도 됨 (class exam은 exam.swift에 들어가있음)


let st1: Exam = Exam()
st1.input(name: "유비", score: 76,67,88)


// Class의 상속

// parent class
class Animal{
    var name: String
    
    init(name: String){
        self.name = name
    }
    
    func speak(){
        print("\(name)가 소리를 냅니다.")
    }
}

let animal : Animal = Animal(name: "강아지")
animal.speak()


// Sub Class
class Cat: Animal{
    override func speak() {
        print("\(name)가 야옹 소리를 냅니다.")
    }
}

let cat: Cat = Cat(name: "복실이")
cat.speak( )

class Cat1: Animal{
    var breed: String
    
    init(name: String, breed: String){
        self.breed = breed
        super.init(name: name)
    }
    override func speak() {
        print("\(name)가 \(breed)가 야옹 소리를 냅니다.")
    }
}

let cat1: Cat1 = Cat1(name: "치즈", breed: "야옹이")
cat1.speak()


// lazy Property : 클래스의 인스턴스가 생성될 때 초기화 되지 않고 실제로 사용할때 초기화 되는 프로퍼티

// 일반 class
class OnCreate{
    init (){
        print("OnCreate")
    }
}

var onCreate = OnCreate()
print("------------")

class NormalTest{
    var late = OnCreate()
    init(){
        print("Normal Test")
    }
}
var normalTest = NormalTest()
print("--------------------")

class LazyTest{
    lazy var late: OnCreate = OnCreate()
    init(){
        print("Lazy Test")
    }
}
var lazyTest = LazyTest()
print(lazyTest.late)
