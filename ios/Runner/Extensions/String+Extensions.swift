//
//  String+Extensions.swift
//  Runner
//
//  Created by Mcoder on 3/28/22.
//

extension String {
    var isEmptyOrWhiteSpace: Bool {
        return self.isEmpty || (self.trimmingCharacters(in: .whitespaces)) == ""
    }
}
