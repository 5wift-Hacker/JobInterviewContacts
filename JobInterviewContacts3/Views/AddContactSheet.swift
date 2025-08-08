//
//  AddContactSheet.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import SwiftUI

struct AddContactSheet: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(ContactsViewModel.self) var viewModel
    
    @State var firstName = ""
    @State var lastName = ""
    @State var email = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    Section("First Name") {
                        TextField("Enter your First Name", text: $firstName)
                    }
                    Section("Last Name") {
                        TextField("Enter your Last Name", text: $lastName)
                    }
                    Section("E-Mail") {
                        TextField("Enter your E-Mail", text: $email)
                    }
                }
                
                .toolbar {
                    ToolbarItem(placement: .bottomBar) {
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "xmark")
                            }
                            .tint(.red)
                    }
                    ToolbarItem(placement: .bottomBar) {
                        Button {
                            addContact()
                            dismiss()
                        } label: {
                            Image(systemName: "checkmark")
                        }
                        .tint(.green)
                    }
                }
                .navigationTitle("Add Contact")
            }
        }
    }
    
    func addContact() {
        
        let contact = ContactsData(id: UUID().uuidString, firstName: firstName, lastName: lastName, email: email)
        
        viewModel.addContact(contact)
    }
    
}

#Preview {
    AddContactSheet()
        .environment(ContactsViewModel())
}
