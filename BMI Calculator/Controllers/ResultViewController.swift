//
//  ResultViewController.swift
//  BMI Calculator
//
//  Created by Bensu Özyurt on 11.08.2025.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import UIKit

class ResultViewController: UIViewController {
    var bmiValue: BMI?
    @IBOutlet weak var bmiLabel: UILabel!
    @IBOutlet weak var bmiAdvice: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        bmiLabel.text = String(format: "%.1f", bmiValue?.value ?? 0.0)
        bmiAdvice.text = bmiValue?.advice
        self.view.backgroundColor = bmiValue?.color
        // Do any additional setup after loading the view.
    }
    
    @IBAction func recalculateButton(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
