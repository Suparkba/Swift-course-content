//
//  ViewController.swift
//  testkit
//
//  Created by electrozone on 3/26/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var lblHello: UILabel!
    
    private var isShowingNiceToMeetYou = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblHello.text = "안녕하세요"
    }

    @IBAction func btnAction(_ sender: UIButton) {
        if isShowingNiceToMeetYou {
            lblHello.text = "안녕하세요"
        } else {
            lblHello.text = "반갑습니다"
        }

        isShowingNiceToMeetYou.toggle()
    }
}



