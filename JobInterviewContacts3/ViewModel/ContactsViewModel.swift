//
//  ContactsViewModel.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import Foundation
import Observation

@Observable
class ContactsViewModel {
    
    var contacts: [ContactsData] = [
        .init(id: "1", firstName: "Star", lastName: "Lord", email: "thebestguardian@hotmail.com"),
        .init(id: "2", firstName: "Drax", lastName: "The Destroyer", email: "drax@spacedelivery.com"),
        .init(id: "3", firstName: "Gamora", lastName: "Unknown", email: "gammy@galaxysmash.com"),
        .init(id: "4", firstName: "I..Am", lastName: "Groot", email: "groot@groot.groot"),
        .init(id: "5", firstName: "Rocket", lastName: "Bomberman", email: "blowitup@rocket.com"),
    ]
    
    func addContact(_ contact: ContactsData) {
        contacts.append(contact)
    }
    
    func editContact(_ contact: ContactsData) {
        guard let contactIndex = contacts.firstIndex(where: { $0.id == contact.id }) else { return }
        contacts[contactIndex] = contact
    }
    
    func deleteContact(_ contact: ContactsData) {
        guard let contactIndex = contacts.firstIndex(where: { $0.id == contact.id }) else { return }
        contacts.remove(at: contactIndex)
    }
    
    func searchResults(for query: String) -> [ContactsData] {
        guard !query.isEmpty else {
            return contacts
        }
        return contacts.filter {
            $0.firstName.localizedCaseInsensitiveContains(query) ||
            $0.lastName.localizedCaseInsensitiveContains(query) ||
            $0.email.localizedCaseInsensitiveContains(query)
        }
    }
    
}
