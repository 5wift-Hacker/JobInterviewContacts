//
//  ContactCard.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import SwiftUI

struct ContactCard: View {
    
    let contacts: ContactsData
    
    var body: some View {
        HStack{
            InitialsView(initials: contacts.initials)
            VStack(alignment: .leading){
                
                Text("\(contacts.firstName) \(contacts.lastName)")
                
                Text(contacts.email)
            }
            
        }
    }
}

#Preview {
    ContactCard(contacts: ContactsData(id: "1", firstName: "test", lastName: "test", email: "test"))
}
