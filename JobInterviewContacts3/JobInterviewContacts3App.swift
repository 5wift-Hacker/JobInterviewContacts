//
//  JobInterviewContacts3App.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import SwiftUI

@main
struct JobInterviewContacts3App: App {
    var body: some Scene {
        WindowGroup {
            ContactsView()
                .environment(ContactsViewModel())
        }
    }
}
