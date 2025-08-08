//
//  InitialsView.swift
//  JobInterviewContacts3
//
//  Created by John Newman on 16/6/2025.
//

import SwiftUI

struct InitialsView: View {
    
    let initials: String
    
    var body: some View {
            Text("\(initials)")
                .padding()
                .glassEffect(.regular.interactive(), in: .circle)
    }
}

#Preview {
    InitialsView(initials: "test")
}
