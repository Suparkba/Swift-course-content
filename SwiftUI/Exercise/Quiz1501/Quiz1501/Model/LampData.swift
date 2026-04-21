//
//  LampData.swift
//  Quiz1501
//
//  Created by electrozone on 3/30/26.
//
import SwiftUI
import Combine

final class LampData: ObservableObject {
    @Published var isOn = true
    @Published var isRed = false
}
import Foundation
