//
//  Dial.swift
//  Purple Conecpt
//
//  Created by Antonio Adrian Chavez on 11/6/24.
//
import SwiftUI

// MARK: - Dial Pad Model
import SwiftUI

// MARK: - Dial Pad Model

struct DialPadModel: Hashable, Identifiable {

    let id = UUID()
    let dialNumber: String
    let dialValue: String

}

// MARK: - Dial View

struct DialView: View {

    // MARK: - State

    @State private var dialedNumber = ""
    @State private var showReviewYourself = false
    @State private var showCallMode = false

    // MARK: - Layout

    private let unfoldedWidth: CGFloat = 700

    private let buttonSize: CGFloat = 80
    private let buttonSpacing: CGFloat = 20

    // MARK: - Dial Input

    private let dialInput: [[DialPadModel]] = [
        [
            DialPadModel(dialNumber: "1", dialValue: ""),
            DialPadModel(dialNumber: "2", dialValue: "ABC"),
            DialPadModel(dialNumber: "3", dialValue: "DEF")
        ],
        [
            DialPadModel(dialNumber: "4", dialValue: "GHI"),
            DialPadModel(dialNumber: "5", dialValue: "JKL"),
            DialPadModel(dialNumber: "6", dialValue: "MNO")
        ],
        [
            DialPadModel(dialNumber: "7", dialValue: "PQRS"),
            DialPadModel(dialNumber: "8", dialValue: "TUV"),
            DialPadModel(dialNumber: "9", dialValue: "WXYZ")
        ],
        [
            DialPadModel(dialNumber: "*", dialValue: ""),
            DialPadModel(dialNumber: "0", dialValue: "+"),
            DialPadModel(dialNumber: "#", dialValue: "")
        ]
    ]

    // MARK: - Phone Number

    private var rawPhoneNumber: String {
        dialedNumber.filter { $0.isNumber }
    }

    private var isEmergencyNumber: Bool {
        dialedNumber == "911"
    }

    private var isValidPhoneNumber: Bool {

        if isEmergencyNumber {
            return true
        }

        return dialedNumber.count == 10
            && dialedNumber.allSatisfy { $0.isNumber }
    }

    // MARK: - Phone Number Formatting

    private var formattedPhoneNumber: String {

        if isEmergencyNumber {
            return "911"
        }

        if dialedNumber.contains("*") ||
            dialedNumber.contains("#") {
            return dialedNumber
        }

        let number = rawPhoneNumber

        switch number.count {

        case 0...2:
            return number

        case 3:
            return "(\(number))"

        case 4...6:

            let area = number.prefix(3)
            let middle = number.dropFirst(3)

            return "(\(area)) \(middle)"

        default:

            let area = number.prefix(3)
            let middle = number.dropFirst(3).prefix(3)
            let last = number.dropFirst(6)

            return "(\(area)) \(middle)-\(last)"
        }
    }

    // MARK: - Body

    var body: some View {

        GeometryReader { geometry in

            let isUnfolded = geometry.size.width >= unfoldedWidth

            Group {

                if isUnfolded {

                    // MARK: - Unfolded Layout

                    HStack(spacing: 0) {

                        // MARK: - Left Camera

                        unfoldedCameraView
                            .frame(
                                width: geometry.size.width / 2
                            )

                        // MARK: - Right Dial Pad

                        dialPadContent(
                            showsCameraButton: false
                        )
                        .frame(
                            width: geometry.size.width / 2
                        )

                    }
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height
                    )

                } else {

                    // MARK: - Folded Layout

                    dialPadContent(
                        showsCameraButton: true
                    )
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height
                    )

                }

            }
            .frame(
                width: geometry.size.width,
                height: geometry.size.height
            )
            .background(.black)

        }
        // IMPORTANT:
        // Keep the main DialView inside the safe area.
        .background(.black)

        // MARK: - Review Yourself

        .fullScreenCover(
            isPresented: $showReviewYourself
        ) {

            NavigationStack {

                ReviewYourselfView(
                    isPresented: $showReviewYourself
                )

            }
            .toolbarBackground(
                .hidden,
                for: .navigationBar
            )
            .preferredColorScheme(.dark)

        }

        // MARK: - Call Mode Full Screen

        .fullScreenCover(
            isPresented: $showCallMode
        ) {

            CallModeView(
                phoneNumber: formattedPhoneNumber,
                isEmergency: isEmergencyNumber
            )

        }

    }

    // MARK: - Dial Pad Content

    private func dialPadContent(
        showsCameraButton: Bool
    ) -> some View {

        VStack(spacing: 0) {

            // MARK: - Number Area

            Spacer(minLength: 0)

            VStack(spacing: 6) {

                Text(formattedPhoneNumber)
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .frame(
                        maxWidth: .infinity,
                        minHeight: 44
                    )
                    .contentTransition(.numericText())
                    .animation(
                        .smooth(duration: 0.2),
                        value: formattedPhoneNumber
                    )

                if !dialedNumber.isEmpty {

                    Button("Add Number") {

                        // Add number to contacts.

                    }
                    .font(.system(size: 15))
                    .tint(.purple)

                }

            }
            .frame(maxWidth: .infinity)

            Spacer(minLength: 0)

            // MARK: - Dial Pad

            VStack(spacing: buttonSpacing) {

                ForEach(dialInput, id: \.self) { rowValues in

                    HStack(spacing: buttonSpacing) {

                        ForEach(rowValues) { value in

                            Button {

                                addDialNumber(value.dialNumber)

                            } label: {

                                VStack(spacing: 0) {

                                    Text(value.dialNumber)
                                        .font(.largeTitle)
                                        .foregroundStyle(.white)

                                    Text(value.dialValue)
                                        .font(.caption2)
                                        .foregroundStyle(.gray)

                                }
                                .frame(
                                    width: buttonSize,
                                    height: buttonSize
                                )
                                .background(
                                    Color.secondary.opacity(0.3),
                                    in: Circle()
                                )

                            }
                            .buttonStyle(.plain)

                        }

                    }

                }

                // MARK: - Bottom Controls

                HStack(spacing: buttonSpacing) {

                    // MARK: - Camera

                    if showsCameraButton {

                        Button {

                            showReviewYourself = true

                        } label: {

                            Image(systemName: "camera.fill")
                                .font(.system(size: 25))
                                .foregroundStyle(.white)
                                .frame(
                                    width: buttonSize,
                                    height: buttonSize
                                )
                                .background(
                                    Color.secondary.opacity(0.3),
                                    in: Circle()
                                )

                        }
                        .accessibilityLabel("Review Yourself")

                    } else {

                        Color.clear
                            .frame(
                                width: buttonSize,
                                height: buttonSize
                            )

                    }

                    // MARK: - Call

                    Button {

                        // Only allow valid phone numbers.
                        guard isValidPhoneNumber else {
                            return
                        }

                        // Open Call Mode.
                        showCallMode = true

                    } label: {

                        Image(systemName: "phone.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(.white)
                            .frame(
                                width: buttonSize,
                                height: buttonSize
                            )
                            .background(
                                isEmergencyNumber
                                    ? Color.red
                                    : Color.green,
                                in: Circle()
                            )
                            .opacity(
                                isValidPhoneNumber ? 1.0 : 0.5
                            )
                            .animation(
                                .easeInOut(duration: 0.25),
                                value: isEmergencyNumber
                            )
                            .animation(
                                .easeInOut(duration: 0.2),
                                value: isValidPhoneNumber
                            )

                    }
                    .disabled(!isValidPhoneNumber)
                    .accessibilityLabel(
                        isEmergencyNumber
                            ? "Emergency Call"
                            : "Call"
                    )

                    // MARK: - Delete

                    if !dialedNumber.isEmpty {

                        Button {

                            dialedNumber = String(
                                dialedNumber.dropLast()
                            )

                        } label: {

                            Image(
                                systemName: "delete.backward.fill"
                            )
                            .font(.system(size: 25))
                            .foregroundStyle(.gray)
                            .frame(
                                width: buttonSize,
                                height: buttonSize
                            )

                        }
                        .accessibilityLabel("Delete")

                    } else {

                        Color.clear
                            .frame(
                                width: buttonSize,
                                height: buttonSize
                            )

                    }

                }
                .buttonStyle(.plain)

            }
            .frame(maxWidth: .infinity)

        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .padding(.bottom, 20)
        .background(.black)

    }

    // MARK: - Unfolded Camera View

    private var unfoldedCameraView: some View {

        GeometryReader { geometry in

            Image("TestCall")
                .resizable()
                .scaledToFill()
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height
                )
                .clipped()
                .overlay(alignment: .bottom) {

                    Label(
                        "Review Yourself",
                        systemImage: "camera.fill"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        Color.black.opacity(0.45),
                        in: Capsule()
                    )
                    .padding(.bottom, 20)

                }

        }
        .ignoresSafeArea(edges: .vertical)

    }

    // MARK: - Add Dial Number

    private func addDialNumber(_ number: String) {

        guard dialedNumber.count < 10 else {
            return
        }

        dialedNumber += number

    }

}

// MARK: - Review Yourself View

struct ReviewYourselfView: View {

    // MARK: - Presentation

    @Binding var isPresented: Bool

    // MARK: - Animation

    @State private var imageOpacity = 0.0
    @State private var isClosing = false

    private let animationDuration = 0.25

    // MARK: - Body

    var body: some View {

        GeometryReader { geometry in

            ZStack {

                Color.black
                    .ignoresSafeArea()

                // MARK: - Full Screen Image

                Image("TestCall")
                    .resizable()
                    .scaledToFill()
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height
                    )
                    .clipped()
                    .opacity(imageOpacity)

            }
            .frame(
                width: geometry.size.width,
                height: geometry.size.height
            )
            .clipped()

        }
        .ignoresSafeArea()
        .background(.black)

        // MARK: - Native X Toolbar Button

        .toolbar {

            ToolbarItem(
                placement: .topBarTrailing
            ) {

                Button {

                    closeReviewYourself()

                } label: {

                    Image(systemName: "xmark")

                }
                .disabled(isClosing)
                .accessibilityLabel("Close Review Yourself")

            }

        }
        .toolbarBackground(
            .hidden,
            for: .navigationBar
        )

        // MARK: - Fade In

        .onAppear {

            imageOpacity = 0

            withAnimation(
                .easeInOut(duration: animationDuration)
            ) {

                imageOpacity = 1

            }

        }

    }

    // MARK: - Fade Out

    private func closeReviewYourself() {

        guard !isClosing else {
            return
        }

        isClosing = true

        withAnimation(
            .easeInOut(duration: animationDuration)
        ) {

            imageOpacity = 0

        }

        Task { @MainActor in

            try? await Task.sleep(
                for: .milliseconds(250)
            )

            isPresented = false

        }

    }

}

// MARK: - Preview

struct DialPadView_Previews: PreviewProvider {

    static var previews: some View {

        Group {

            DialView()
                .frame(width: 390, height: 800)
                .previewDisplayName("iPhone Duo - Folded")

            DialView()
                .frame(width: 900, height: 800)
                .previewDisplayName("iPhone Duo - Unfolded")

        }
        .preferredColorScheme(.dark)

    }

}
