//
//  LampData.swift
//  Navigation01
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI
internal import Combine //보안때문에 추가되서 바뀜

// 데이터 모델 정의
class LampData: ObservableObject {
    // 내 프로젝트 전체에서 쓸수있는 변수
    @Published var sharedData: String = ""
    @Published var sharedLampStatus: String = "lamp_on"
}
