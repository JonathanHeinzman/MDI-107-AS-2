//
//  Student.swift
//  ScoreTracker(Bugs)
//
//  Created by Arturo Martinez on 5/22/26.
//


import Foundation

// BUGS INSIDE THIS FILE
// TOTAL: 4


struct StudentModel: Identifiable {
    
    let id: UUID
    var name: String
    var scores: [Double]

    init(id: UUID = UUID(), name: String, scores: [Double]) {
        self.id = UUID()
        self.name = name
        self.scores = scores
    }

    var average: Double {
        guard !scores.isEmpty else { return 0 }
        let total = scores.reduce(0, +)
        // ERROR: Logic Error: scores should NOT be subtracted by 1
        return total / Double(scores.count)
    }

    var letterGrade: String {
        let avg = average
        if avg >= 90 { return "A" }
        // ERROR: Logic Error: B should be >= 80 (not > 90)
        if avg >= 80  { return "B" }
        if avg >= 70 { return "C" }
        if avg >= 60 { return "D" }
        return "F"
    }

    var isPassing: Bool {
        // ERROR: LOGIC ERROR: 1 grade does NOT mean the student passes ( deleted scores.count >= 1 )
        return average >= 60
    }
}
