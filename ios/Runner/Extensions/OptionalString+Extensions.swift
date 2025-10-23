//
//  OptionalString+Extensions.swift
//  Runner
//
//  Created by Mcoder on 3/28/22.
//

extension Optional where Wrapped == String {
    var isNilOrEmpty: Bool {
        return self == nil || self!.isEmpty || (self!.trimmingCharacters(in: .whitespaces)) == ""
    }
}

