//
//  Signmail.swift
//  Purple Conecpt
//
//  Created by Antonio Adrian Chavez on 11/7/24.
//
import SwiftUI

// MARK: - SignMail Contact Model

struct SignMailContactModel: Identifiable, Hashable {

    let id = UUID()

    var contactName: String
    var contactLabel: String
    var videoThumbnail: String

    var messageTime: String = "11:00 PM"

}

// MARK: - SignMail View

struct SignMailView: View {

    // MARK: - Data

    @State var contacts: [SignMailContactModel]

    // MARK: - Search

    @State private var searchText = ""

    // MARK: - Filtered Contacts

    private var filteredContacts: [SignMailContactModel] {

        guard !searchText.isEmpty else {
            return contacts
        }

        return contacts.filter {

            $0.contactName.localizedCaseInsensitiveContains(searchText)
            ||
            $0.contactLabel.localizedCaseInsensitiveContains(searchText)

        }

    }

    // MARK: - Body

    var body: some View {

        NavigationStack {

            Group {

                if filteredContacts.isEmpty {

                    // MARK: - Empty State

                    ContentUnavailableView {

                        Label(
                            searchText.isEmpty
                                ? "No SignMail"
                                : "No Results",
                            systemImage: searchText.isEmpty
                                ? "video.slash"
                                : "magnifyingglass"
                        )

                    } description: {

                        Text(
                            searchText.isEmpty
                                ? "Your video messages will appear here."
                                : "Try searching for another contact."
                        )

                    }

                } else {

                    // MARK: - SignMail List

                    List {

                        ForEach(filteredContacts) { contact in

                            SignMailRow(
                                contactInfo: contact
                            )

                        }
                        .onDelete(perform: deleteSignMail)

                    }
                    .listStyle(.insetGrouped)

                }

            }

            // MARK: - Navigation

            .navigationTitle("SignMail")
            .navigationBarTitleDisplayMode(.large)

            // MARK: - Search

            .searchable(
                text: $searchText,
                prompt: "Search SignMail"
            )

            // MARK: - Toolbar

            .toolbar {

                ToolbarItem(
                    placement: .topBarTrailing
                ) {

                    Button {

                        // New SignMail action coming later.

                    } label: {

                        Image(systemName: "square.and.pencil")

                    }
                    .accessibilityLabel("New SignMail")

                }

            }

        }
        .tint(.purple)

    }

    // MARK: - Delete SignMail

    private func deleteSignMail(at offsets: IndexSet) {

        let selectedContacts = offsets.map {
            filteredContacts[$0]
        }

        withAnimation {

            contacts.removeAll { contact in

                selectedContacts.contains(contact)

            }

        }

    }

}

// MARK: - SignMail Row

struct SignMailRow: View {

    // MARK: - Contact

    let contactInfo: SignMailContactModel

    // MARK: - Body

    var body: some View {

        HStack(spacing: 14) {

            // MARK: - Video Thumbnail

            ZStack {

                Image(contactInfo.videoThumbnail)
                    .resizable()
                    .scaledToFill()
                    .frame(
                        width: 84,
                        height: 60
                    )
                    .clipped()

                // MARK: - Play Icon

                Image(systemName: "play.fill")
                    .font(.system(size: 15))
                    .foregroundStyle(.white)
                    .frame(
                        width: 32,
                        height: 32
                    )
                    .background(
                        Color.black.opacity(0.55),
                        in: Circle()
                    )

            }
            .frame(
                width: 84,
                height: 60
            )
            .clipShape(
                RoundedRectangle(cornerRadius: 12)
            )

            // MARK: - Contact Information

            VStack(
                alignment: .leading,
                spacing: 5
            ) {

                Text(contactInfo.contactName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text(contactInfo.contactLabel)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

            }

            Spacer(minLength: 4)

            // MARK: - Trailing Information

            VStack(
                alignment: .trailing,
                spacing: 10
            ) {

                Text(contactInfo.messageTime)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Button {

                    // SignMail information action coming later.

                } label: {

                    Image(systemName: "info.circle")
                        .font(.system(size: 20))

                }
                .buttonStyle(.borderless)
                .accessibilityLabel(
                    "Information for \(contactInfo.contactName)"
                )

            }

        }
        .padding(.vertical, 6)
        .contentShape(Rectangle())

    }

}

// MARK: - Preview

#Preview("SignMail Inbox") {

    SignMailView(
        contacts: [

            SignMailContactModel(
                contactName: "Alice Johnson",
                contactLabel: "Interpreter",
                videoThumbnail: "video_thumbnail",
                messageTime: "11:00 PM"
            ),

            SignMailContactModel(
                contactName: "Bob Smith",
                contactLabel: "Deaf",
                videoThumbnail: "video_thumbnail",
                messageTime: "Yesterday"
            ),

            SignMailContactModel(
                contactName: "Eric",
                contactLabel: "Interpreter",
                videoThumbnail: "TopCall",
                messageTime: "Monday"
            )

        ]
    )

}

#Preview("Empty SignMail") {

    SignMailView(contacts: [])

}
