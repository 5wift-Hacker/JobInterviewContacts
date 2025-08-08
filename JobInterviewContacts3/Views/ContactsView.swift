

import SwiftUI

struct ContactsView: View {
    
    @Environment(ContactsViewModel.self) var viewModel
    
    @State var searchText = ""
    
    private var searchResults: [ContactsData] {
        viewModel.searchResults(for: searchText)
    }
    
    //SHEET
    @State private var showAddContactSheet = false
    
    var body: some View {
        
        NavigationStack {
            
            List {
                ForEach(searchResults) { contact in
                    //each contact in contacts will generate a contactcard and initials view, within a nav link. each receives its own nav link
                    NavigationLink(value: contact, label: {
                        HStack {
                            ContactCard(contacts: contact)
                        }
                    })
                }
            }
            
            .searchable(text: $searchText, prompt: "Search Contacts")
            
            .navigationDestination(for: ContactsData.self, destination: { contact in
                EditContactView(contacts: contact)
                    .navigationBarBackButtonHidden(true)
            })
            
            .sheet(isPresented: $showAddContactSheet) {
                AddContactSheet()
                    .presentationDetents([.fraction(0.65)])
            }
            
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddContactSheet.toggle()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationTitle("Guardian Contacts")
        }
    }
}

#Preview {
    ContactsView()
        .environment(ContactsViewModel())
}
