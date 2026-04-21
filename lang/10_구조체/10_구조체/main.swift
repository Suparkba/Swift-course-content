//
//  main.swift
//  10_구조체
//
//  Created by greg0046 on 3/26/26.
//

import Foundation

// 구조체 : Class와 유사한 기능을 하는 사용자 정의 데이터 타입
// 상속이 불가능하다는 점을 제외하곤 Class와 동일하다.


struct Sample {
    var sampleProperty: Int = 10 // 가변 Property
    let fixedSampleProperty: Int = 10 // 불변 Property
    static var typeProperty: Int = 1000
    
    func instanceMethod() {
        print("instanceMethod")
    }
    
    static func typeMethod() {
        print("typeMethod")
    }

}

// 구조체 사용
var samp: Sample = Sample()
print(samp.sampleProperty)
samp.sampleProperty = 100
print(samp.sampleProperty)

// samp.fixedSampleProperty = 100 - 안 됨

var samp1: Sample = Sample()
print(samp1.sampleProperty)

// Type Property
Sample.typeProperty = 300
Sample.typeMethod()

// 학생 구조체
struct Student {
    var name: String = "unknown"
    var `class`: String = "swift"
    
    static func selfIntroduce(){
        print("학생 타입입니다. ")
    }
    
    func selfIntroduce(){
        print("저는 \(`class`)반 \(name) 입니다.")
    }
}

Student.selfIntroduce()

var james: Student = Student()
james.name = "James"
james.class = "스위프트"
james.selfIntroduce()

var cathy: Student = Student()
cathy.name = "Cathy"
cathy.class = "스위프트"
cathy.selfIntroduce()




