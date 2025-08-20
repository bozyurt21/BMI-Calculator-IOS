//
//  ViewController.swift
//  BMI Calculator
//
//  Created by Angela Yu on 21/08/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit

class CalculateViewController: UIViewController {
    
    
    @IBOutlet weak var height: UILabel!
    
    @IBOutlet weak var heightSlider: UISlider!
    @IBOutlet weak var weightSlider: UISlider!
    @IBOutlet weak var heightValue: UILabel!
    @IBOutlet weak var weightValue: UILabel!
    
    var calculatorBrain = CalculatorBrain()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
    
  
    @IBAction func heightChanged(_ sender: UISlider) {
        heightValue.text = String(format: "%.2f", sender.value) + "m"
        
    }
    
    
    @IBAction func weightChanged(_ sender: UISlider) {
        weightValue.text = "\(Int(sender.value))Kg"
    }
    
    @IBAction func calculate(_ sender: UIButton) {
        calculatorBrain.calculateBMI(weightSlider.value, heightSlider.value)
        
        self.performSegue(withIdentifier: "goToResults", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResults" {
            let destinationVC = segue.destination as! ResultViewController
            destinationVC.bmiValue = calculatorBrain.getBMI()
        }
    }
}

