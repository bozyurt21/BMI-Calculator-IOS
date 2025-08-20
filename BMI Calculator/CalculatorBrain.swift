//
//  CalculatorBrain.swift
//  BMI Calculator
//
//  Created by Bensu Özyurt on 11.08.2025.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import Foundation
import UIKit

struct CalculatorBrain {
    var bmi : BMI?
    
    
    mutating func calculateBMI(_ weight: Float, _ height: Float) {
        let bmiValue = weight / pow(height, 2)
        
        if bmiValue < 18.5 {
            self.bmi = BMI(value: bmiValue, advice: "Eat more pies 🫡", color: UIColor.blue )
        }
        else if bmiValue >= 18.5 && bmiValue <= 24.9 {
            self.bmi = BMI(value: bmiValue, advice: "You are fit, good job 💪", color: UIColor.green)
        }
        else {
            self.bmi = BMI(value: bmiValue, advice: "Eat less pies 🤬", color: UIColor.red )
        }
    }
    
    func getBMI() -> BMI {
        return self.bmi ?? BMI(value: 0.0, advice: "Your BMI couldn't calculated", color: UIColor.lightGray)
    }
}
