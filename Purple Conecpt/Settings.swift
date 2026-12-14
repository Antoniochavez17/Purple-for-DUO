//
//  Settings.swift
//  Purple Conecpt
//
//  Created by Antonio Adrian Chavez on 11/7/24.
//
import SwiftUI


// MARK: - App Accent Color
import SwiftUI
import StoreKit

// MARK: - App Accent Color

enum AppAccentColor {

    static let options: [String] = [
        "Purple",
        "Blue",
        "Green",
        "Orange",
        "Pink",
        "Red",
        "Yellow",
        "Teal",
        "Indigo",
        "Mint",
        "Cyan",
        "Brown",
        "Gray"
    ]

    static func color(for name: String) -> Color {

        switch name {

        case "Blue":
            return Color(uiColor: .systemBlue)

        case "Green":
            return Color(uiColor: .systemGreen)

        case "Orange":
            return Color(uiColor: .systemOrange)

        case "Pink":
            return Color(uiColor: .systemPink)

        case "Red":
            return Color(uiColor: .systemRed)

        case "Yellow":
            return Color(uiColor: .systemYellow)

        case "Teal":
            return Color(uiColor: .systemTeal)

        case "Indigo":
            return Color(uiColor: .systemIndigo)

        case "Mint":
            return Color(uiColor: .systemMint)

        case "Cyan":
            return Color(uiColor: .systemCyan)

        case "Brown":
            return Color(uiColor: .systemBrown)

        case "Gray":
            return Color(uiColor: .systemGray)

        default:
            return Color(uiColor: .systemPurple)

        }

    }
}


// MARK: - Settings Destination

enum SettingsDestination: String, Hashable {

    case account
    case emergencySOS
    case devices
    case interpreterContacts
    case iconTheme
    case greeting
    case savedTexts
    case blockedContacts
    case terms
    case privacy
    case customerSupport
    case helpCenter

    var title: String {

        switch self {

        case .account:
            return "Account"

        case .emergencySOS:
            return "Emergency SOS"

        case .devices:
            return "Devices"

        case .interpreterContacts:
            return "Interpreter Spanish by Contact"

        case .iconTheme:
            return "Icon Theme"

        case .greeting:
            return "Greeting"

        case .savedTexts:
            return "Saved Texts"

        case .blockedContacts:
            return "Blocked Contacts & Numbers"

        case .terms:
            return "Terms & Conditions"

        case .privacy:
            return "Privacy Policy"

        case .customerSupport:
            return "Customer Support"

        case .helpCenter:
            return "Help Center"

        }

    }
}


// MARK: - Adaptive Settings View

struct SettingsView: View {

    // MARK: - Navigation

    @State private var selectedSetting: SettingsDestination?

    @State private var navigationPath: [SettingsDestination] = []

    // MARK: - Accent Color

    @AppStorage("accentColor")
    private var accentColor = "Purple"

    // MARK: - Appearance

    @AppStorage("appearance")
    private var appearance = "System"

    private var selectedColorScheme: ColorScheme? {

        switch appearance {

        case "Light":
            return .light

        case "Dark":
            return .dark

        default:
            return nil

        }

    }

    // MARK: - Body

    var body: some View {

        GeometryReader { geometry in

            if geometry.size.width >= 700 {

                // MARK: - iPhone Duo Unfolded

                NavigationSplitView {

                    SettingsListView(
                        selectedSetting: $selectedSetting,
                        navigationPath: $navigationPath,
                        usesSplitNavigation: true
                    )

                } detail: {

                    NavigationStack {

                        if let selectedSetting {

                            SettingsDestinationView(
                                destination: selectedSetting
                            )

                        } else {

                            ContentUnavailableView(
                                "Settings",
                                systemImage: "gear",
                                description: Text(
                                    "Select a setting to view its details."
                                )
                            )

                        }

                    }

                }
                .navigationSplitViewStyle(.balanced)

            } else {

                // MARK: - iPhone Duo Folded

                NavigationStack(path: $navigationPath) {

                    SettingsListView(
                        selectedSetting: $selectedSetting,
                        navigationPath: $navigationPath,
                        usesSplitNavigation: false
                    )
                    .navigationDestination(
                        for: SettingsDestination.self
                    ) { destination in

                        SettingsDestinationView(
                            destination: destination
                        )

                    }

                }

            }

        }
        .tint(
            AppAccentColor.color(for: accentColor)
        )
        .preferredColorScheme(selectedColorScheme)

    }
}


// MARK: - Settings List View

struct SettingsListView: View {

    // MARK: - Adaptive Navigation

    @Binding var selectedSetting: SettingsDestination?

    @Binding var navigationPath: [SettingsDestination]

    let usesSplitNavigation: Bool

    // MARK: - Account

    @State private var accountName = "Himari Yamamoto"

    @State private var phoneNumber = "(202) 555-0148"

    @State private var showAddAccount = false

    @State private var showSignOutAlert = false

    // MARK: - App Review

    @Environment(\.requestReview)
    private var requestReview

    // MARK: - Languages & Interpretation

    @AppStorage("applicationLanguage")
    private var applicationLanguage = "English"

    @AppStorage("interpreterLanguage")
    private var interpreterLanguage = "English"

    @AppStorage("interpreterSpeak")
    private var interpreterSpeak = "English"

    @AppStorage("announceRelay")
    private var announceRelay = true

    // MARK: - VCO & HCO

    @AppStorage("vcoHcoMode")
    private var vcoHcoMode = "Off"

    // MARK: - Special Instructions

    @AppStorage("specialInstructions")
    private var specialInstructions = ""

    @State private var showSpecialInstructionsAlert = false

    @State private var instructionsDraft = ""

    private var specialInstructionsEnabled: Bool {

        !specialInstructions
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty

    }

    // MARK: - Outgoing Calls

    @AppStorage("voiceCalling")
    private var voiceCalling = false

    @AppStorage("voiceForVRSCalls")
    private var voiceForVRSCalls = false

    // MARK: - Incoming Calls

    @AppStorage("incomingAudio")
    private var incomingAudio = false

    @AppStorage("incomingVideo")
    private var incomingVideo = true

    @AppStorage("portraitVideo")
    private var portraitVideo = false

    // MARK: - Call Management

    @AppStorage("callWaiting")
    private var callWaiting = false

    @AppStorage("muteReceivingCalls")
    private var muteReceivingCalls = false

    @AppStorage("doNotDisturb")
    private var doNotDisturb = false

    // MARK: - Microphone

    @AppStorage("microphoneDefault")
    private var microphoneDefault = "Mute"

    // MARK: - Video & Network

    @AppStorage("cellularVideoQuality")
    private var cellularVideoQuality = "Data Saver"

    @AppStorage("tunneling")
    private var tunneling = false

    // MARK: - Contacts

    @AppStorage("contactsList")
    private var contactsList = "Purple"

    @AppStorage("sortContacts")
    private var sortContacts = "First Name"

    // MARK: - Appearance & Display

    @AppStorage("appearance")
    private var appearance = "System"

    @AppStorage("accentColor")
    private var accentColor = "Purple"

    @AppStorage("iconTheme")
    private var iconTheme = "Default"

    // MARK: - Messages & Greetings

    @AppStorage("chatPreviewLines")
    private var chatPreviewLines = 2

    @AppStorage("greeting")
    private var greeting = "Default"

    @AppStorage("greetingDelay")
    private var greetingDelay = 5

    // MARK: - Privacy & Security

    @AppStorage("encryptCalls")
    private var encryptCalls = false

    @AppStorage("hideCallerID")
    private var hideCallerID = false

    @AppStorage("blockAnonymousCallers")
    private var blockAnonymousCallers = false

    // MARK: - Navigation Function

    private func openSetting(
        _ destination: SettingsDestination
    ) {

        if usesSplitNavigation {

            selectedSetting = destination

        } else {

            navigationPath.append(destination)

        }

    }

    // MARK: - Body

    var body: some View {

        List {

            // MARK: - Account Profile

            Section {

                // MARK: - Current Account

                Button {

                    openSetting(.account)

                } label: {

                    HStack(spacing: 15) {

                        Image("mycard_placeholder")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .overlay(alignment: .topTrailing) {

                                Circle()
                                    .fill(.green)
                                    .frame(width: 17, height: 17)
                                    .overlay {

                                        Circle()
                                            .strokeBorder(
                                                Color(
                                                    uiColor: .secondarySystemGroupedBackground
                                                ),
                                                lineWidth: 3
                                            )

                                    }
                                    .offset(x: 2, y: -2)

                            }

                        VStack(
                            alignment: .leading,
                            spacing: 4
                        ) {

                            Text(accountName)
                                .font(.headline)
                                .foregroundStyle(.primary)

                            Text(phoneNumber)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                        }

                        Spacer(minLength: 4)

                        if usesSplitNavigation,
                           selectedSetting == .account {

                            Image(systemName: "checkmark")
                                .foregroundStyle(.tint)

                        } else {

                            Image(systemName: "chevron.right")
                                .font(
                                    .system(
                                        size: 12,
                                        weight: .semibold
                                    )
                                )
                                .foregroundStyle(.tertiary)

                        }

                    }
                    .padding(.vertical, 5)
                    .contentShape(Rectangle())

                }
                .buttonStyle(.plain)

                // MARK: - Add Account

                Button {

                    showAddAccount = true

                } label: {

                    HStack(spacing: 12) {

                        // MARK: - Custom PNG Icon

                        SettingsIcon(
                            name: "AddAccountIcon"
                        )

                        Text("Add Account")
                            .font(.system(size: 17))
                            .foregroundStyle(.primary)

                        Spacer(minLength: 4)

                        // MARK: - Navigation Chevron

                        Image(systemName: "chevron.right")
                            .font(
                                .system(
                                    size: 12,
                                    weight: .semibold
                                )
                            )
                            .foregroundStyle(.tertiary)

                    }
                    .frame(height: 54)
                    .contentShape(Rectangle())

                }
                .buttonStyle(.plain)
                .modifier(AppleSettingsRowStyle())

            } footer: {

                Text(
                    "Manage your Purple VRS accounts and phone numbers."
                )

            }
            // MARK: - Emergency SOS

            Section {

                SettingsNavigationRow(
                    title: "Emergency SOS",
                    icon: "SOS",
                    destination: .emergencySOS,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

            } header: {

                Text("Emergency SOS")

            } footer: {

                Text(
                    "Manage your E911 address and view emergency calling information for Purple VRS."
                )

            }

            // MARK: - Devices

            Section {

                SettingsNavigationRow(
                    title: "Devices",
                    icon: "Device",
                    destination: .devices,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

            } header: {

                Text("Devices")

            } footer: {

                Text(
                    "Manage devices signed in to your Purple VRS account and their incoming call preferences."
                )

            }

            // MARK: - Languages & Interpretation

            Section {

                SettingsPickerRow(
                    title: "Application Language",
                    icon: "AIcon",
                    selection: $applicationLanguage,
                    options: [
                        "English",
                        "Spanish"
                    ]
                )

                SettingsPickerRow(
                    title: "Interpreter Speak",
                    icon: "ASLicon",
                    selection: $interpreterSpeak,
                    options: [
                        "English",
                        "Spanish"
                    ]
                )

                // MARK: - Interpreter Spanish by Contact

                SettingsNavigationRow(
                    title: "Interpreter Spanish by Contact",
                    icon: "Contacts",
                    destination: .interpreterContacts,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

                // MARK: - Announce Relay

                SettingsToggleRow(
                    title: "Announce Relay",
                    icon: "PrivacyReplyicon",
                    isOn: $announceRelay
                )

                // MARK: - VCO & HCO

                SettingsPickerRow(
                    title: "VCO & HCO",
                    icon: "call Delay",
                    selection: $vcoHcoMode,
                    options: [
                        "Off",
                        "One-line",
                        "Two-line",
                        "Hearing Carry Over (HCO)"
                    ]
                )

                // MARK: - Special Instructions

                HStack(spacing: 12) {

                    SettingsIcon(name: "InstructionsIcon")

                    Text("Special Instructions")
                        .font(.system(size: 17))

                    Spacer(minLength: 4)

                    Menu {

                        // MARK: - Enabled

                        Button {

                            instructionsDraft = specialInstructions

                            showSpecialInstructionsAlert = true

                        } label: {

                            if specialInstructionsEnabled {

                                Label(
                                    "Enabled",
                                    systemImage: "checkmark"
                                )

                            } else {

                                Text("Enabled")

                            }

                        }

                        // MARK: - Disabled

                        Button {

                            specialInstructions = ""

                            instructionsDraft = ""

                        } label: {

                            if !specialInstructionsEnabled {

                                Label(
                                    "Disabled",
                                    systemImage: "checkmark"
                                )

                            } else {

                                Text("Disabled")

                            }

                        }

                    } label: {

                        HStack(spacing: 5) {

                            Text(
                                specialInstructionsEnabled
                                    ? "Enabled"
                                    : "Disabled"
                            )
                            .foregroundStyle(.secondary)

                            Image(
                                systemName: "chevron.up.chevron.down"
                            )
                            .font(
                                .system(
                                    size: 11,
                                    weight: .semibold
                                )
                            )
                            .foregroundStyle(.secondary)

                        }

                    }
                    .tint(.secondary)

                }
                .modifier(AppleSettingsRowStyle())

            } header: {

                Text("Languages & Interpretation")

            } footer: {

                Text(
                    "Choose your preferred languages and customize how interpreters assist with relay calls."
                )

            }

            // MARK: - Outgoing Calls

            Section {

                SettingsToggleRow(
                    title: "Voice Calling",
                    icon: "call Delay",
                    isOn: $voiceCalling
                )

                SettingsToggleRow(
                    title: "Voice for VRS Calls",
                    icon: "call Delay",
                    isOn: $voiceForVRSCalls
                )

            } header: {

                Text("Outgoing Calls")

            } footer: {

                Text(
                    "Configure voice calling preferences for outgoing calls."
                )

            }

            // MARK: - Incoming Calls

            Section {

                SettingsToggleRow(
                    title: "Audio",
                    icon: "call Delay",
                    isOn: $incomingAudio
                )

                SettingsToggleRow(
                    title: "Video",
                    icon: "call video",
                    isOn: $incomingVideo
                )

                SettingsToggleRow(
                    title: "Send Portrait Video",
                    icon: "Greeting video",
                    isOn: $portraitVideo
                )

            } header: {

                Text("Incoming Calls")

            } footer: {

                Text(
                    "Choose your preferred audio and video settings for incoming calls."
                )

            }

            // MARK: - Call Management

            Section {

                SettingsToggleRow(
                    title: "Call Waiting",
                    icon: "CallWaitingIcon",
                    isOn: $callWaiting
                )

                SettingsToggleRow(
                    title: "Mute Receiving Calls",
                    icon: "Call me",
                    isOn: $muteReceivingCalls
                )

                SettingsToggleRow(
                    title: "Do Not Disturb",
                    icon: "Disturb",
                    isOn: $doNotDisturb
                )

            } header: {

                Text("Call Management")

            } footer: {

                Text(
                    "Manage call waiting, incoming call alerts, and interruptions."
                )

            }

            Section {

                
                SettingsToggleRow(
                    title: "Call Attention",
                    icon: "WatchIcon",
                    isOn: $doNotDisturb
                )

            } header: {

                Text("Apple Watch")

            } footer: {

                Text(
                    "Receive a haptic notification on your Apple Watch when your interpreter needs your attention during a call."
                )

            }
            
            
            // MARK: - Microphone

            Section {

                SettingsPickerRow(
                    title: "Mic Default on Call",
                    icon: "call Delay",
                    selection: $microphoneDefault,
                    options: [
                        "Mute",
                        "Unmute"
                    ]
                )

            } header: {

                Text("Microphone")

            } footer: {

                Text(
                    "Choose whether your microphone starts muted or unmuted when a call begins."
                )

            }

            // MARK: - Video & Network

            Section {

                SettingsPickerRow(
                    title: "Video Quality",
                    icon: "VideoQualityIcon",
                    selection: $cellularVideoQuality,
                    options: [
                        "Data Saver",
                        "Standard",
                        "High Quality"
                    ]
                )

                SettingsToggleRow(
                    title: "Tunneling",
                    icon: "PrivacyReplyicon",
                    isOn: $tunneling
                )

            } header: {

                Text("Video & Network")

            } footer: {

                Text(
                    "Adjust cellular video quality and network connection preferences."
                )

            }

            // MARK: - Contacts

            Section {

                SettingsPickerRow(
                    title: "Contacts List",
                    icon: "Contacts",
                    selection: $contactsList,
                    options: [
                        "Purple",
                        "Device"
                    ]
                )

                SettingsPickerRow(
                    title: "Sort Contacts",
                    icon: "Contacts",
                    selection: $sortContacts,
                    options: [
                        "First Name",
                        "Last Name"
                    ]
                )

            } header: {

                Text("Contacts")

            } footer: {

                Text(
                    "Choose which contacts appear and how they are sorted."
                )

            }

            // MARK: - Appearance & Display

            Section {

                // MARK: - Appearance

                SettingsPickerRow(
                    title: "Appearance",
                    icon: "AppearanceIcon",
                    selection: $appearance,
                    options: [
                        "System",
                        "Light",
                        "Dark"
                    ]
                )

                // MARK: - Accent Color

                HStack(spacing: 12) {

                    SettingsIcon(name: "AccentColorIcon")

                    Text("Accent Color")
                        .font(.system(size: 17))

                    Spacer(minLength: 4)

                    Menu {

                        ForEach(
                            AppAccentColor.options,
                            id: \.self
                        ) { option in

                            Button {

                                accentColor = option

                            } label: {

                                HStack {

                                    Label(
                                        option,
                                        systemImage: "circle.fill"
                                    )

                                    if accentColor == option {

                                        Image(
                                            systemName: "checkmark"
                                        )

                                    }

                                }

                            }

                        }

                    } label: {

                        HStack(spacing: 8) {

                            Circle()
                                .fill(
                                    AppAccentColor.color(
                                        for: accentColor
                                    )
                                )
                                .frame(
                                    width: 18,
                                    height: 18
                                )

                            Text(accentColor)
                                .foregroundStyle(.secondary)

                            Image(
                                systemName: "chevron.up.chevron.down"
                            )
                            .font(
                                .system(
                                    size: 11,
                                    weight: .semibold
                                )
                            )
                            .foregroundStyle(.secondary)

                        }

                    }
                    .tint(.secondary)

                }
                .modifier(AppleSettingsRowStyle())

                // MARK: - Icon Theme

                SettingsNavigationRow(
                    title: "Icon Theme",
                    icon: "ThemeIcon",
                    destination: .iconTheme,
                    value: iconTheme,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

            } header: {

                Text("Appearance & Display")

            } footer: {

                Text(
                    "Customize the appearance, accent color, and app icon."
                )

            }

            // MARK: - Messages & Greetings

            Section {

                SettingsPickerRow(
                    title: "Chat Preview Lines",
                    icon: "ChatIcon",
                    selection: $chatPreviewLines,
                    options: [
                        1, 2, 3, 4, 5
                    ]
                )

                // MARK: - Greeting

                SettingsNavigationRow(
                    title: "Greeting",
                    icon: "Greeting video",
                    destination: .greeting,
                    value: greeting,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

                SettingsPickerRow(
                    title: "Greeting Delay",
                    icon: "call Delay",
                    selection: $greetingDelay,
                    options: Array(1...10)
                )

                // MARK: - Saved Texts

                SettingsNavigationRow(
                    title: "Saved Texts",
                    icon: "Saved Texts",
                    destination: .savedTexts,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

            } header: {

                Text("Messages & Greetings")

            } footer: {

                Text(
                    "Manage message previews, video greetings, greeting delay, and saved texts."
                )

            }

            // MARK: - Privacy & Security

            Section {

                SettingsToggleRow(
                    title: "Encrypt Calls",
                    icon: "call video",
                    isOn: $encryptCalls
                )

                SettingsToggleRow(
                    title: "Hide Caller ID",
                    icon: "Numbericon",
                    isOn: $hideCallerID
                )

                SettingsToggleRow(
                    title: "Block Anonymous Callers",
                    icon: "Call me",
                    isOn: $blockAnonymousCallers
                )

                // MARK: - Blocked Contacts

                SettingsNavigationRow(
                    title: "Blocked Contacts & Numbers",
                    icon: "Blocked",
                    destination: .blockedContacts,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

            } header: {

                Text("Privacy & Security")

            } footer: {

                Text(
                    "Manage caller identification, blocked callers, and call encryption."
                )

            }

            // MARK: - Support

            Section {

                // MARK: - Terms & Conditions

                SettingsNavigationRow(
                    title: "Terms & Conditions",
                    icon: "TermsIcon",
                    destination: .terms,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

                // MARK: - Privacy Policy

                SettingsNavigationRow(
                    title: "Privacy Policy",
                    icon: "PrivacyIcon",
                    destination: .privacy,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

                // MARK: - Customer Support

                SettingsNavigationRow(
                    title: "Customer Support",
                    icon: "FeedbackIcon",
                    destination: .customerSupport,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

                // MARK: - Help Center

                SettingsNavigationRow(
                    title: "Help Center",
                    icon: "help",
                    destination: .helpCenter,
                    selectedSetting: $selectedSetting,
                    navigationPath: $navigationPath,
                    usesSplitNavigation: usesSplitNavigation
                )

                // MARK: - Rate Purple

                Button {

                    requestReview()

                } label: {

                    SettingsRow(
                        title: "Rate Purple",
                        icon: "SupportIcon"
                    )

                }
                .buttonStyle(.plain)
                .modifier(AppleSettingsRowStyle())

            } header: {

                Text("Support")

            } footer: {

                Text(
                    "Access legal information, get customer support, find helpful resources, and rate Purple VRS."
                )

            }

            // MARK: - Footer

            Section {

            } footer: {

                Text("Purple V2.39")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    .padding(.vertical, 15)

            }
            .listRowBackground(Color.clear)

        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(
            Color(uiColor: .systemGroupedBackground)
        )
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.large)

        // MARK: - Navigation Toolbar

        .toolbar {

            // MARK: - Add Account

          
            // MARK: - Sign Out

            ToolbarItem(
                placement: .topBarTrailing
            ) {

                Button {

                    showSignOutAlert = true

                } label: {

                    Text("Sign Out")

                }

            }

        }

        // MARK: - Add Account Sheet

        .sheet(
            isPresented: $showAddAccount
        ) {

            NavigationStack {

                SettingsDetailView(
                    title: "Add Account"
                )
                .toolbar {

                    ToolbarItem(
                        placement: .confirmationAction
                    ) {

                        Button("Done") {

                            showAddAccount = false

                        }

                    }

                }

            }

        }

        // MARK: - Sign Out Alert

        .alert(
            "Sign Out?",
            isPresented: $showSignOutAlert
        ) {

            Button(
                "Cancel",
                role: .cancel
            ) {}

            Button(
                "Sign Out",
                role: .destructive
            ) {

                // Connect sign-out logic here.

            }

        } message: {

            Text(
                "Are you sure you want to sign out of Purple VRS?"
            )

        }

        // MARK: - Special Instructions Alert

        .alert(
            "Special Instructions",
            isPresented: $showSpecialInstructionsAlert
        ) {

            TextField(
                "Enter instructions...",
                text: $instructionsDraft
            )

            Button("Cancel", role: .cancel) {

                instructionsDraft = specialInstructions

            }

            Button("Save") {

                specialInstructions = instructionsDraft
                    .trimmingCharacters(in: .whitespacesAndNewlines)

            }
            .disabled(
                instructionsDraft
                    .trimmingCharacters(in: .whitespacesAndNewlines)
                    .isEmpty
            )

        } message: {

            Text(
                "Enter instructions that your interpreter should see at the beginning of each VRS call."
            )

        }

    }
}


// MARK: - Adaptive Settings Navigation Row

private struct SettingsNavigationRow: View {

    let title: String

    let icon: String

    let destination: SettingsDestination

    var value: String? = nil

    @Binding var selectedSetting: SettingsDestination?

    @Binding var navigationPath: [SettingsDestination]

    let usesSplitNavigation: Bool

    private var isSelected: Bool {

        usesSplitNavigation &&
        selectedSetting == destination

    }

    var body: some View {

        Button {

            if usesSplitNavigation {

                selectedSetting = destination

            } else {

                navigationPath.append(destination)

            }

        } label: {

            HStack(spacing: 12) {

                SettingsIcon(name: icon)

                Text(title)
                    .font(.system(size: 17))
                    .foregroundStyle(.primary)

                Spacer(minLength: 4)

                if let value {

                    Text(value)
                        .font(.system(size: 16))
                        .foregroundStyle(.secondary)

                }

                if isSelected {

                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.tint)

                } else {

                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.tertiary)

                }

            }
            .contentShape(Rectangle())

        }
        .buttonStyle(.plain)
        .modifier(AppleSettingsRowStyle())

    }
}


// MARK: - Settings Destination View

struct SettingsDestinationView: View {

    let destination: SettingsDestination

    var body: some View {

        Group {

            switch destination {

            case .devices:

                DevicesView()

            default:

                SettingsDetailView(
                    title: destination.title
                )

            }

        }

    }
}


// MARK: - Devices View

struct DevicesView: View {

    @AppStorage("callsOnIPhone")
    private var callsOnIPhone = true

    @AppStorage("callsOnIPad")
    private var callsOnIPad = true

    @AppStorage("callsOnMac")
    private var callsOnMac = false

    var body: some View {

        List {

            Section {

                DeviceRow(
                    name: "iPhone 18 Pro",
                    subtitle: "This Device",
                    image: "iPhoneIcon",
                    isOnline: true,
                    allowCalls: $callsOnIPhone
                )

                DeviceRow(
                    name: "iPad Pro",
                    subtitle: "iPadOS",
                    image: "iPadIcon",
                    isOnline: true,
                    allowCalls: $callsOnIPad
                )

                DeviceRow(
                    name: "MacBook Pro",
                    subtitle: "macOS",
                    image: "MacBookIcon",
                    isOnline: false,
                    allowCalls: $callsOnMac
                )

            } header: {

                Text("Your Devices")

            } footer: {

                Text(
                    "Choose which registered devices can receive incoming Purple VRS calls."
                )

            }

        }
        .listStyle(.insetGrouped)
        .navigationTitle("Devices")
        .navigationBarTitleDisplayMode(.inline)

    }
}


// MARK: - Device Row

private struct DeviceRow: View {

    let name: String

    let subtitle: String

    let image: String

    let isOnline: Bool

    @Binding var allowCalls: Bool

    var body: some View {

        HStack(spacing: 15) {

            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 45, height: 45)

            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                Text(name)
                    .font(.headline)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                HStack(spacing: 6) {

                    Circle()
                        .fill(
                            isOnline ? .green : .gray
                        )
                        .frame(width: 8, height: 8)

                    Text(
                        isOnline ? "Online" : "Offline"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)

                }

            }

            Spacer()

            Toggle(
                "Allow Incoming Calls",
                isOn: $allowCalls
            )
            .labelsHidden()

        }
        .padding(.vertical, 6)

    }
}


// MARK: - Settings PNG Icon

private struct SettingsIcon: View {

    let name: String

    var body: some View {

        Image(name)
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 7,
                    style: .continuous
                )
            )

    }
}


// MARK: - Settings Row

private struct SettingsRow: View {

    let title: String

    let icon: String

    var value: String? = nil

    var body: some View {

        HStack(spacing: 12) {

            SettingsIcon(name: icon)

            Text(title)
                .font(.system(size: 17))
                .foregroundStyle(.primary)

            Spacer(minLength: 4)

            if let value {

                Text(value)
                    .font(.system(size: 16))
                    .foregroundStyle(.secondary)

            }

        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )

    }
}


// MARK: - Settings Toggle Row

private struct SettingsToggleRow: View {

    let title: String

    let icon: String

    @Binding var isOn: Bool

    var body: some View {

        HStack(spacing: 12) {

            SettingsIcon(name: icon)

            Toggle(
                title,
                isOn: $isOn
            )
            .font(.system(size: 17))

        }
        .modifier(AppleSettingsRowStyle())

    }
}


// MARK: - Settings Picker Row

private struct SettingsPickerRow<Value: Hashable>: View {

    let title: String

    let icon: String

    @Binding var selection: Value

    let options: [Value]

    var body: some View {

        HStack(spacing: 12) {

            SettingsIcon(name: icon)

            Text(title)
                .font(.system(size: 17))

            Spacer(minLength: 4)

            Picker(
                title,
                selection: $selection
            ) {

                ForEach(
                    options,
                    id: \.self
                ) { option in

                    Text(
                        String(describing: option)
                    )
                    .tag(option)

                }

            }
            .labelsHidden()
            .pickerStyle(.menu)
            .tint(.secondary)

        }
        .modifier(AppleSettingsRowStyle())

    }
}


// MARK: - Apple Settings Row Style

private struct AppleSettingsRowStyle: ViewModifier {

    func body(content: Content) -> some View {

        content
            .frame(minHeight: 54)
            .listRowInsets(
                EdgeInsets(
                    top: 0,
                    leading: 20,
                    bottom: 0,
                    trailing: 20
                )
            )

    }
}


// MARK: - Settings Detail View

struct SettingsDetailView: View {

    let title: String

    var body: some View {

        ContentUnavailableView(
            title,
            systemImage: "gear",
            description: Text(
                "Settings for \(title) will appear here."
            )
        )
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)

    }
}


// MARK: - Preview

#Preview("Folded") {

    SettingsView()
        .frame(width: 390, height: 844)

}

#Preview("Unfolded") {

    SettingsView()
        .frame(width: 1000, height: 800)

}
