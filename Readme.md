# 💜 Purple for DUO

### Reimagining Purple VRS for iPhone Duo

**A modern SwiftUI redesign concept featuring adaptive layouts, Liquid Glass, native Apple interfaces, and accessibility-focused features for Deaf and Hard of Hearing users.**

Purple for DUO is an independent concept project exploring how Purple Video Relay Service (VRS) could take advantage of modern Apple technologies and the unique possibilities of a foldable iPhone.

Designed and developed by a **Deaf iOS engineer** who enjoys creating accessible, intuitive, and beautiful Apple-platform experiences.

> **Disclaimer:** This is an unofficial redesign concept and is not affiliated with, endorsed by, or maintained by Purple Communications.

---

# 📱 Overview

Purple for DUO explores a redesigned VRS experience built with **SwiftUI**.

The project focuses on:

- Adaptive folded and unfolded iPhone Duo layouts.
- Native SwiftUI navigation and Liquid Glass.
- Modern video calling interfaces.
- Simplified navigation and account management.
- Accessibility improvements for Deaf users.
- Familiar Apple-style settings and controls.
- A consistent user experience across supported layouts.

**The goal is simple: Make Purple VRS feel like a natural part of iOS.**

---

# 📲 Folded & Unfolded Support
Purple for DUO is designed to adapt automatically to different screen configurations.

## 📱 Folded Mode
<img width="555" height="748" alt="Screenshot 2026-12-14 at 8 22 28 AM" src="https://github.com/user-attachments/assets/0ed78b19-c9cc-407b-83e6-0dd706d2a27c" />


When the device is folded, the application provides a familiar, compact iPhone experience.

**Features include:**

- Native tab navigation.
- Optimized single-screen layouts.
- Accessible controls.
- Compact video calling interfaces.
- Familiar iOS navigation patterns.

## 📖 Unfolded Mode
<img width="1042" height="748" alt="Screenshot 2026-12-14 at 8 21 50 AM" src="https://github.com/user-attachments/assets/7937eec2-0d65-4fb6-b78e-8b6d05ff406a" />
When the device is unfolded, the interface takes advantage of the additional display space.

**Features include:**

- Expanded layouts.
- Side-by-side content.
- Adaptive navigation.
- Larger viewing areas.
- Improved multitasking opportunities.

The interface responds to available screen space without requiring users to manually switch between layouts.

**One application. Two layouts. One consistent experience.**

---

# ✨ Features

## 📞 Dial

A redesigned dial pad built specifically for the iPhone Duo experience.

### 📱 Folded Mode
<img width="555" height="748" alt="Screenshot 2026-12-14 at 8 22 28 AM" src="https://github.com/user-attachments/assets/0ed78b19-c9cc-407b-83e6-0dd706d2a27c"/>

<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 00 55 AM" src="https://github.com/user-attachments/assets/121db744-fc82-41e3-a68d-0c3e3e6a85b3" />

Preview yourself


- Traditional numeric dial pad.
- Phone number formatting.
- Quick access to video calling.
- Emergency number recognition.
- Camera preview button.
- Clear and accessible call controls.

### 911 dial UI
<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 47 42 PM" src="https://github.com/user-attachments/assets/ce2be57b-e129-42ab-b9fa-4c2eb2488c16" />


### 📖 Unfolded Mode
<img width="1042" height="748" alt="Screenshot 2026-12-14 at 8 21 50 AM" src="https://github.com/user-attachments/assets/7937eec2-0d65-4fb6-b78e-8b6d05ff406a" />
- Dial pad displayed alongside a camera preview.
- Expanded video viewing area.
- Adaptive layout based on available screen width.
- Familiar calling controls.

### 📷 Review Yourself Before Calling

Before placing a call, users can select the **camera button** to preview themselves.

This allows users to check their appearance, camera position, and signing visibility before beginning a VRS conversation.

### 🛠️ Development Note

The current project uses placeholder images for camera previews because the UI is being developed and tested in the iOS Simulator.

The camera preview can be replaced with a real camera implementation using Apple's **AVFoundation** framework.

A physical device is recommended for testing real camera functionality and video calling behavior.

**The current Dial and Call Mode screens are UI prototypes, not a functional VRS calling service.**

---

## 🕘 Recents
<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 39 01 PM" src="https://github.com/user-attachments/assets/90460449-122d-4d42-90b0-f2f34140a440" />



A familiar call history interface inspired by native iOS calling experiences.

**Users can review:**

- Incoming calls.
- Outgoing calls.
- Missed calls.
- Contact names and phone numbers.
- Call dates and times.

The goal is to make reviewing previous calls simple and convenient.

---

## 👥 Contacts
<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 44 54 PM" src="https://github.com/user-attachments/assets/f9f81dfd-be87-4c2a-8055-6e21b422c100" />

A redesigned contact experience organized into three categories.

### ⭐ Favorites

Quickly access frequently contacted people without searching through the entire contact list.

Favorites are designed to make repeated calls faster and easier.

### 🍎 Apple Contacts

Integrates with Apple's **Contacts framework** to access contacts stored on the user's device, subject to contact permissions.

This allows users to work with their existing contact information.

### 💜 Purple Contacts

A dedicated section for contacts associated with the Purple VRS experience.

The interface separates these categories while keeping navigation familiar and easy to understand.

**Additional contact features include:**

- Contact profile pictures.
- Contact information.
- Favorite management.
- Quick calling options.
- Contact details.

---

## 🎥 Call Mode
<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 45 53 PM" src="https://github.com/user-attachments/assets/dd135f15-09dd-4e82-860d-2fa643366ed5" />

A redesigned video calling interface inspired by the familiar Purple VRS calling experience.

**The interface includes:**

- Interpreter video displayed at the top.
- User camera preview displayed below.
- Dialed phone number in the navigation title.
- Call type displayed as a subtitle.
- Interpreter identification.
- Quick access to messaging controls.
- A dedicated **Hang Up** button.

The design prioritizes video visibility because clear visual communication is essential during sign language conversations.

> **Development Note:** The current implementation uses sample images to demonstrate the interface. Live video calling requires additional camera, networking, and VRS service integration.

---

## 📬 SignMail
<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 48 24 PM" src="https://github.com/user-attachments/assets/8e44893d-42f6-4f5e-a873-dba951fe0646" />

A modernized interface for viewing video messages.

SignMail allows users to browse video messages from their contacts.

**The redesigned experience focuses on:**

- Video thumbnails.
- Contact identification.
- Message information.
- Familiar playback controls.
- Clear organization.
- Native iOS styling.

The goal is to make video messages easier to find, recognize, and view.

---

# ⚙️ Settings

### 📱 Folded Mode
<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 48 39 PM" src="https://github.com/user-attachments/assets/37112aa4-08b3-4775-b438-e01ac7cebf53" />

### 📱 Unfolded Mode

<img width="1043" height="748" alt="Screenshot 2026-12-14 at 10 49 43 PM" src="https://github.com/user-attachments/assets/a6c077e7-68fe-4457-9b0d-5172cdf17d9b" />

### 15 Degree Unfolded Mode
<img width="1043" height="748" alt="Screenshot 2026-12-14 at 10 49 58 PM" src="https://github.com/user-attachments/assets/df24e3cb-e94b-437b-9be3-e1f15684514b" />


Purple for DUO includes an extensive redesign of the Settings interface.

Inspired by Apple's native Settings application, the interface uses **grouped sections, familiar controls, and clear descriptions**.

The Settings screen automatically adapts between folded and unfolded layouts.

In unfolded mode, the interface can use `NavigationSplitView` to display settings categories and their details side by side.

---

<img width="555" height="748" alt="Screenshot 2026-12-14 at 10 48 39 PM" src="https://github.com/user-attachments/assets/37112aa4-08b3-4775-b438-e01ac7cebf53" />

## 👤 Account

Manage Purple VRS account information.

- View account details.
- Manage phone numbers.
- Add another account.
- Access **Sign Out** from the navigation toolbar.

---

## 🆘 Emergency SOS

Access emergency calling information and settings.

- E911 address management.
- Emergency calling information.

**Note:** Emergency calling functionality would require proper integration and verification before production use.

---

## 📱 Devices

Manage devices associated with a Purple VRS account.

- View registered devices.
- Identify device availability.
- Configure incoming call preferences for individual devices.

---
<img width="567" height="748" alt="Screenshot 2026-12-14 at 10 51 27 PM" src="https://github.com/user-attachments/assets/b95f686d-16c7-41d8-be72-85065a2d9a68" />

## 🌐 Languages & Interpretation

Customize language and interpretation preferences.

- Application Language.
- Interpreter Speak.
- Interpreter Spanish by Contact.
- Announce Relay.
- VCO & HCO.
- Special Instructions.

These settings help users customize their preferred communication experience.

---

## 📤 Outgoing Calls

Configure outgoing calling preferences.

- Voice Calling.
- Voice for VRS Calls.

---
<img width="567" height="748" alt="Screenshot 2026-12-14 at 10 52 03 PM" src="https://github.com/user-attachments/assets/4daad0a8-54b2-41b5-a559-9297a83a559e" />

## 📥 Incoming Calls

Customize incoming call behavior.

- Audio.
- Video.
- Send Portrait Video.

---

## 📞 Call Management

Manage call-related preferences.

- Call Waiting.
- Mute Receiving Calls.
- Do Not Disturb.

---

## ⌚ Apple Watch — Call Attention

**One of my favorite accessibility concepts in this project.**

Waiting on hold during a VRS call can be frustrating.

Imagine calling a business and being placed on hold for an extended period.

Instead of sitting in front of the iPhone and continuously watching the interpreter, the Deaf caller could step away.

**They could:**

- Prepare food.
- Play a game.
- Complete household tasks.
- Move around their home.
- Continue other activities while waiting.

### 🔔 How Call Attention Works

When the hold ends and the interpreter needs the caller's attention, the interpreter could press a dedicated **Notify Caller** button.

The system would then send an attention notification to the caller's Apple Watch.

The watch could provide a **haptic alert**, helping the caller recognize that the interpreter is ready to continue.

### ⚙️ Call Attention Setting

**Apple Watch**

- **Call Attention:** On / Off

*Receive a haptic notification on your Apple Watch when your interpreter needs your attention during a call.*

### ♿ Why This Matters

Deaf callers should not have to continuously watch their phones during long hold periods simply because they cannot hear when someone returns.

Call Attention explores a more flexible and accessible waiting experience.

> **Technical Note:** This is a proposed feature, not an implemented Apple Watch integration. It would require interpreter-side support, secure notification delivery, and appropriate iPhone/watchOS integration. Haptic delivery depends on Apple Watch notification settings and device state.

---
<img width="567" height="748" alt="Screenshot 2026-12-14 at 10 52 25 PM" src="https://github.com/user-attachments/assets/4bb26ead-d61e-4710-a544-32a954310102" />

## 🎤 Microphone

Configure the default microphone state when beginning a call.

- Mute.
- Unmute.

---

## 📶 Video & Network

Customize video quality and network preferences.

- Data Saver.
- Standard.
- High Quality.
- Tunneling.

---

## 📇 Contacts

Choose how contacts are displayed.

- Purple Contacts.
- Device Contacts. (Apple Contacts)
- Sort by First Name.
- Sort by Last Name.

---
<img width="567" height="748" alt="Screenshot 2026-12-14 at 10 53 32 PM" src="https://github.com/user-attachments/assets/7c4110aa-0f57-4307-b680-2edef8555d77" />

## 🎨 Appearance & Display

Personalize the application's appearance.

### Appearance

- System.
- Light.
- Dark.

### 🌈 Accent Color

Purple for DUO includes customizable accent colors throughout the interface.

**Available colors:**

- Purple
- Blue
- Green
- Orange
- Pink
- Red
- Yellow
- Teal
- Indigo
- Mint
- Cyan
- Brown
- Gray

The selected color is used throughout supported interface elements, allowing users to personalize their experience.

### 📱 Icon Theme

The Settings interface also includes an option for selecting an application icon theme.

The goal is to provide a more personal experience while maintaining a consistent native design.

---

## 💬 Messages & Greetings

Customize messaging and greeting preferences.

- Chat Preview Lines.
- Greeting.
- Greeting Delay.
- Saved Texts.

---
<img width="567" height="748" alt="Screenshot 2026-12-14 at 10 54 20 PM" src="https://github.com/user-attachments/assets/d663d44c-1578-45c5-af09-3238cb3a475b" />

## 🔒 Privacy & Security

Manage privacy and calling preferences.

- Encrypt Calls.
- Hide Caller ID.
- Block Anonymous Callers.
- Blocked Contacts & Numbers.

**Note:** These are UI settings concepts; production security features would require corresponding backend and service implementations.

---

## 💜 Support

Access useful information and support resources.

- Terms & Conditions.
- Privacy Policy.
- Customer Support.
- Help Center.
- Rate Purple.

---

# 🧩 Native SwiftUI Navigation

One of the primary goals of Purple for DUO is to reduce reliance on custom navigation systems when native SwiftUI components can provide a better adaptive experience.

**The project explores:**

- `TabView`
- `NavigationStack`
- `NavigationSplitView`
- Native toolbars.
- Native lists and sections.
- SwiftUI sheets.
- Adaptive layouts.
- Liquid Glass styling.

Using native components helps the interface respond more naturally to different screen sizes and configurations.

It can also reduce the amount of custom layout code required to support new Apple devices.

---

# 🛠️ Technologies

| Technology | Purpose |
|---|---|
| **Swift** | Primary programming language |
| **SwiftUI** | User interface development |
| **Contacts** | Accessing device contacts |
| **AppStorage** | Saving local preferences |
| **StoreKit** | Native App Store review requests |
| **AVFoundation** | Proposed camera integration |
| **watchOS** | Proposed Apple Watch companion experience |
| **Xcode** | Development environment |
| **iOS Simulator** | UI development and testing |

---

# 🚧 Project Status

**Independent UI Concept / Prototype**

Purple for DUO is an experimental redesign project.

Some interfaces are implemented as working SwiftUI prototypes, while others contain placeholders or planned functionality.

The project does not currently provide a production VRS service.

**Features requiring additional integration include:**

- Live interpreter connections.
- Real video calling.
- Emergency call routing.
- Account authentication.
- Secure messaging.
- Apple Watch attention notifications.

---

# 💌 A Note to Purple's Engineering Team

**Hello Purple Engineering Team! 👋💜**

I'm a **Deaf iOS engineer** who enjoys building applications with Swift and SwiftUI.

I created **Purple for DUO** as a personal redesign concept to explore how Purple VRS could evolve with Apple's modern interface technologies and future adaptive devices.

As someone who understands the importance of accessible video communication, I wanted to explore improvements that could make the application feel more intuitive, flexible, and native to iOS.

### 📱 Preparing for the Future of iPhone Duo

I also want to share an important consideration for Purple's engineering team regarding Apple's evolving design guidelines and potential future iPhone Duo support.

As Apple introduces new devices, developers may need to update their applications to support new screen configurations, adaptive layouts, and platform-specific interface requirements.

**Applications that rely heavily on fixed layouts, custom navigation systems, or web-based interfaces may require additional adjustments to provide an optimal experience on new devices.**

This does not mean web-based interfaces are automatically prohibited. However, developers should review Apple's latest requirements to ensure their applications remain compatible and deliver a consistent user experience.

I encourage the Purple engineering team to stay informed about Apple's announcements, particularly during **WWDC and future developer updates**, including any announcements made toward the end of the year.

### 🧩 Why I Chose Native SwiftUI

One of my main goals was to demonstrate how SwiftUI's native navigation components can simplify support for different device layouts.

Rather than relying entirely on custom navigation systems, features such as `TabView`, `NavigationStack`, and `NavigationSplitView` can help applications adapt to available screen space.

**Native SwiftUI navigation can make it easier to adopt future Apple interface designs while reducing the need for extensive custom layout adjustments.**

I believe this approach is worth exploring as Apple continues developing its platforms and adaptive interface technologies.

### ⌚ My Apple Watch Accessibility Idea

I also wanted to share my **Apple Watch Call Attention** concept.

This idea comes from a simple accessibility concern: Deaf users may spend long periods waiting on hold while watching an interpreter.

Instead of continuously watching their iPhone, users could step away and continue other activities.

When the interpreter needs the caller's attention, they could press a **Notify Caller** button to send a haptic notification to the caller's Apple Watch.

This could make long hold periods much more convenient for Deaf users.

**Accessibility should help people communicate without unnecessarily limiting their freedom or daily activities.**

### 💜 My Message to Purple

I created this project because I enjoy SwiftUI development and genuinely want to see Purple VRS continue improving.

My intention is not to criticize Purple's existing application, but to share ideas, demonstrate possibilities, and encourage future innovation.

I hope this project provides useful design inspiration for future Purple VRS experiences.

**Please continue following Apple's Human Interface Guidelines, WWDC announcements, and developer documentation as new devices and interface technologies become available.**

I am rooting for your engineering team and hope Purple continues creating better, more accessible communication experiences for the Deaf community.

Please feel free to explore the SwiftUI implementation and consider ideas that may be helpful, subject to the repository's license and applicable rights.

Thank you for supporting accessible communication.

**Built with creativity, SwiftUI, and a passion for accessibility. 💜**

**I'm rooting for you, Purple Engineering Team! 🚀💜**

---

# ⚠️ Disclaimer

Purple for DUO is an independent, unofficial design and development concept.

This repository is not an official Purple VRS application and is not affiliated with Purple Communications.

All references to Purple VRS are used to identify the service that inspired this redesign.

Any third-party trademarks, branding, and service names remain the property of their respective owners.

The project is intended for:

- Educational purposes.
- UI experimentation.
- Accessibility-focused design exploration.

---

# 💜 Final Thoughts

> **Technology should adapt to people — not the other way around.**

Purple for DUO is my exploration of what happens when modern Apple interface design meets the communication needs of Deaf users.

**Designed by a Deaf iOS engineer.**

**Built with SwiftUI.**

**Inspired by accessibility.**

**Made for the future of adaptive iPhone experiences. 💜**
