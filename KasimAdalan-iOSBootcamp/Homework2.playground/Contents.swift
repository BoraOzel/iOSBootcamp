import UIKit

class Homework {
    
    func kmToMile(km: Double) -> Double {
        return km * 1.621
    }
    
    func rectangleArea(width: Double, height: Double) {
        let area = width * height
        print("Calculated area: \(area)")
    }
    
    func factorial(number: Int) -> Int {
        var sum = 1
        for num in 1...number {
            sum = num * sum
        }
        return sum
    }
    
    func charCalculator(word: String) {
        var counter = 0
        for char in word {
            if char == "e" {
                counter += 1
            }
        }
        print("E counter: \(counter)")
    }
    
    func interiorAngle(numberOfEdges: Int) -> Int {
        return ((numberOfEdges - 2) * 180)
    }
    
    func wageCalculetor(day: Int) -> Int {
        let workingHourPerDay = 8
        let hourlyWage = 40
        let overtimeWage = 80
        var totalHours = workingHourPerDay * day
        
        if totalHours < 150 {
            return hourlyWage * totalHours
        }
        else {
            return (hourlyWage * 150) + (overtimeWage * (totalHours - 150))
        }
    }
    
    func parkingFeeCalculator(hour: Int) -> Int {
        return 50 + (10 * (hour - 1))
    }
    
}


let hw = Homework()
//KM to Mile
print("Kilometers to mile: \(hw.kmToMile(km: 20))")

//Rectangle Area
hw.rectangleArea(width: 10, height: 20)

//Factorial
hw.factorial(number: 5)

//Char Counter
hw.charCalculator(word: "element")

//Interior Angle Calculator
print("Sum of interior angle: \(hw.interiorAngle(numberOfEdges: 3))")

//Wage Calculator
print("Wage: \(hw.wageCalculetor(day: 20))")

//Parking Fee Calculator
print("Parking Fee: \(hw.parkingFeeCalculator(hour: 4))")
