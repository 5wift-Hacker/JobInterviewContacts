//
//  EditContactView.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import SwiftUI

struct EditContactView: View {
    
    @Environment(ContactsViewModel.self) var viewModel
    
    @Environment(\.dismiss) var dismiss
    
    @State private var showDeleteConfirmationAlert = false
    
    //this is going to change onAppear
    
    @State private var originalContact: ContactsData?
    
    private var contactHasChanged: Bool {
        //type: ContactsData for 'original' constant allows access to
        //properties within ContactsData... i.e. original.firstname
        guard let original = originalContact else {
            return false
        }
        //return whether or not these values are different when comparing
        return contacts.firstName != original.firstName ||
        contacts.lastName != original.lastName ||
        contacts.email != original.email
    }
    
    //use struct copy for this data until saved
    @State var contacts: ContactsData
    
    var body: some View {
        
        VStack {
            Form {
                Section("First Name") {
                    TextField("Enter your First Name", text: $contacts.firstName)
                }
                Section("Last Name") {
                    TextField("Enter your Last Name", text: $contacts.lastName)
                }
                Section("E-Mail") {
                    TextField("Enter your E-Mail", text: $contacts.email)
                }
            }
        }
        .alert("Delete Permanently?", isPresented: $showDeleteConfirmationAlert, actions: {
            Button(role: .destructive) {
                deleteContact()
            }
        })
        .onAppear {
            if originalContact == nil {
                originalContact = contacts
            }
        }
        
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    updateContact()
                    dismiss()
                }
                .disabled(!contactHasChanged)
            }
            
            ToolbarItem(placement: .topBarLeading) {
                Button("Cancel", systemImage: "xmark") {
                    //if no changes {
                    dismiss()
                    //else show alert
                }
            }
            
            ToolbarItem(placement: .bottomBar) {
                Button("Delete", systemImage: "trash") {
                    showDeleteConfirmationAlert.toggle()
                }
                .tint(.red)
            }
            
        }
    }
    
//    func updateContact() {
//        let contactIndex = viewModel.contacts.firstIndex(where: { $0.id == contacts.id }) ?? 0
//        let newContact = contacts
//        viewModel.editContact(at: contactIndex, newContact: newContact)
//    }
    
    func updateContact() {
        viewModel.editContact(contacts)
        dismiss()
    }
    
    func deleteContact() {
        viewModel.deleteContact(contacts)
        dismiss()
    }
    
}

#Preview {
    EditContactView(contacts: ContactsData(id: "1.111", firstName: "test first", lastName: "test last", email: "test@test.com"))
        .environment(ContactsViewModel())
}
