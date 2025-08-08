//
//  ContactsData.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import Foundation

struct ContactsData: Identifiable, Hashable {
    var id: String
    var firstName: String
    var lastName: String
    var email: String
    var initials: String {
        let firstName = firstName.prefix(1)
        let lastName = lastName.prefix(1)
        return String(firstName + lastName)
    }
}
