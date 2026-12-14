//
//  CallModeView.swift
//  Purple Conecpt
//
//  Created by Antonio on 12/10/26.
//
import SwiftUI

// MARK: - Call Mode View

struct CallModeView: View {

    // MARK: - Environment

    @Environment(\.dismiss) private var dismiss

    // MARK: - Call Information

    let phoneNumber: String
    let isEmergency: Bool

    // MARK: - Body

    var body: some View {

        NavigationStack {

            GeometryReader { geometry in

                VStack(spacing: 0) {

                    // MARK: - Interpreter Video

                    Image("TopCall")
                        .resizable()
                        .scaledToFill()
                        .frame(
                            width: geometry.size.width,
                            height: geometry.size.height * 0.50
                        )
                        .clipped()

                    Spacer(minLength: 0)

                    // MARK: - Your Camera

                    Image("BottomCall")
                        .resizable()
                        .scaledToFill()
                        .frame(
                            width: geometry.size.width,
                            height: geometry.size.height * 0.50
                        )
                        .clipped()

                }
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height
                )
                .background(.black)

            }
            .background(.black)

            // MARK: - Navigation Title

            .navigationTitle(phoneNumber)
            .navigationSubtitle(
                isEmergency ? "Emergency" : "Normal Call"
            )
            .navigationBarTitleDisplayMode(.inline)

            // MARK: - Navigation Toolbar

            .toolbar {

                // MARK: - Leading Message Button

                ToolbarItem(placement: .topBarLeading) {

                    Button {

                        // Message UI coming later.

                    } label: {

                        Image(systemName: "message.fill")

                    }
                    .accessibilityLabel("Messages")

                }

                // MARK: - Trailing Interpreter Info

                ToolbarItem(placement: .topBarTrailing) {

                    Button {

                        // Interpreter information coming later.

                    } label: {

                        Text("Eric: CC8246")

                    }

                }

            }
            .toolbarBackground(
                .hidden,
                for: .navigationBar
            )
            // MARK: - Hang Up Button

            .overlay(alignment: .bottom) {

                Button {

                    dismiss()

                } label: {

                    Image(systemName: "phone.down.fill")
                        .font(.system(size: 26, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 64, height: 64)
                        .background(.red, in: Circle())
                        .shadow(
                            color: .red.opacity(0.3),
                            radius: 12
                        )

                }
                .accessibilityLabel("Hang Up")
                .padding(.bottom, 30)

            }
        }
        .tint(.purple)
        .preferredColorScheme(.dark)

    }

}

// MARK: - Preview

#Preview("Normal Call") {

    CallModeView(
        phoneNumber: "(865) 555-1234",
        isEmergency: false
    )

}

#Preview("Emergency Call") {

    CallModeView(
        phoneNumber: "911",
        isEmergency: true
    )

}
