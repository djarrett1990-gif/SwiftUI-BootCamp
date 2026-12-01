//
//  P3_Models.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/6/26.
//

import Foundation
import SwiftUI

struct Reminder: Identifiable {
    var id: UUID = UUID()
    var title: String
    var isCompleted: Bool = false
}

struct RemindersPage: Identifiable {
    var id: UUID = UUID()
    var title: String
    var items: [Reminder]
    var color: Color
}
