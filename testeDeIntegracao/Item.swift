//
//  Item.swift
//  testeDeIntegracao
//
//  Created by israel lacerda gomes santos on 08/03/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}


