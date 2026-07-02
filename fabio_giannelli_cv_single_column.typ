#set page(paper: "a4", margin: (x: 0.75cm, y: 0.62cm))
#set text(font: "Liberation Sans", size: 6.35pt, lang: "en")
#set par(justify: false, leading: 0.34em)

#let header-title-size = 15.5pt
#let header-subtitle-size = 8.4pt
#let body-size = 6.35pt
#let section-title-size = 7.2pt
#let role-title-size = 6.75pt
#let role-date-size = 5.85pt

#let accent = rgb("24536a")
#let muted = rgb("666666")

#let section(title) = {
  v(0.28em)
  text(size: section-title-size, weight: "bold", fill: accent)[#upper(title)]
  line(length: 100%, stroke: 0.4pt + accent)
  v(0.08em)
}

#let role(title, date, body) = {
  text(size: role-title-size, weight: "bold")[#title]
  h(1fr)
  text(size: role-date-size, fill: muted)[#date]
  v(-0.12em)
  body
  v(0.12em)
}

#set text(size: body-size)

#text(size: header-title-size, weight: "bold")[Fabio Giannelli]\
#text(size: header-subtitle-size, fill: accent, weight: "bold")[Mobile Native & Flutter Developer]\
Bari (BA), 70122, Italy · (+39) 3663397167 · (+34) 644294690 · giannellifabio93\@gmail.com · https://fabiogiannelli.dev · https://linkedin.com/in/fabiogiannelli

#section("Experience")

#role("Lottomatica — Freelance Flutter Mobile Developer", "03/2026 – Today")[
  Cross-platform Flutter development for multi-flavor Android/iOS casino apps (Goldbet, Lottomatica, Planetwin365), covering game launch flows, WebView integrations, search, responsible-gaming alerts and customer-oriented journeys. Recently implemented advanced InAppWebView handling with injected JavaScript bridges, window.postMessage listeners and window.flutter_inappwebview.callHandler callbacks for provider close CTAs, modal dismissal, forced PDF opening and game lifecycle edge cases. Worked on GAD/Responsible Gaming compliance dialogs, Capecod game-switch flows, search results API/header integration, analytics reset and Jira-driven delivery. Stack: Flutter, Dart, BLoC/Cubit, InAppWebView, JavaScript injection, WebView postMessage, REST/Dio, Firebase Remote Config, SharedPreferences, platform channels, multi-flavor Android/iOS builds, responsive UI, navigation and lifecycle management.
]

#role("Datamars / PetLink — Flutter Mobile Developer", "05/2026 – Today")[
  Cross-platform Flutter development for PetLink mobile app, focused on owner and pet profile flows, lost-and-found reporting, push notifications, release management and store/test distribution support. Stack: Flutter, Dart, Riverpod, Clean Architecture, REST APIs, Dio, Firebase, GoRouter, native Android/iOS integrations, platform channels, Figma, Jira and GitHub Actions.
]

#role("Intimissimi / Calzedonia / Tezenis — Senior Android/iOS, Deloitte", "09/2025 – 03/2026")[
  Native Android mostly and iOS development for Oniverse ecommerce apps: purchases, returns, fidelity plans and customer features. UAT/task filtering on Jira and YouTrack, requirements alignment. Stack: Kotlin, Compose, MVVM with Jetpack, Ktor Client, Koin, Clean Architecture; SwiftUI with HStack, VStack, ZStack, ForEach, DatePicker and Custom Context Menu.
]

#role("Casavo — Virtual Tools, Android/iOS/Flutter", "06/2025 – 09/2025")[
  Maintenance and migration of Casavo mobile ecosystem to Realisti.co, including rebranding, SDK/library updates and UI refinement. iOS with SwiftUI/UIKit, Android UI migration and deprecated build configuration fixes. Flutter business tools with Navigator 2.0, custom views, custom network adapter, Riverpod and Dio.
]

#role("Amplifon — OtoKiosk, iPadOS/iOS", "06/2024 – 04/2025")[
  SwiftUI iPad application for hearing tests and PTA-based clinical flows. CI/CD with Jenkins and Xcode Cloud. Used \@Environment, PreferenceKeys, Bindings, HStack/VStack/ZStack, ForEach, DatePicker, custom menus/pickers, Menu Configuration, geometry proxies, Anchor<T>, OverlayPreferenceValue, custom popup/tooltip, deep-linking, NotificationCenter, Firebase App Distribution, schemes and provisioning profiles.
]

#role("DentalPro — Flutter Mobile Developer", "02/2024 – 11/2024")[
  Flutter Android/iOS assistant app for doctors. Custom Navigator 2.0, custom views, 100% BLoC architecture, sqflite internal storage, Dio with interceptors, Isolates for CPU-heavy operations. Managed Jira tasks, stakeholder costs and backend integration with AWS Lambda, DynamoDB and WebSocket API.
]

#role("Engie — General App, Flutter", "01/2024 – 01/2025")[
  Cross-platform Flutter app focused on scalability and maintainability. Clean Architecture, Provider/BLoC, Futures/Streams/Isolates, modular widgets, performance optimization with const/state usage and DevTools, Firebase Auth/Firestore/Storage/FCM, Dio networking, WorkManager/offline sync, theming, dark mode, localization, flutter_secure_storage, CI/CD with GitHub Actions and tests.
]

#role("BPER Banca — iOS Developer", "10/2023 – 01/2024")[
  Built a consent/privacy external iOS module integrated via CocoaPods into the main Home Banking app. Programmatic UIKit, proprietary SDKs, Development Pods, Figma, GitLab PR approvals and documentation.
]

#role("Stellantis — Android & iOS Tech Lead", "07/2023 – 10/2023")[
  Led native iOS/Android international teams for a global connected-vehicle app. SCRUM/SAFe adoption, value streams, estimations, DoD, refinements and user-story support.
]

#role("Engineering Ingegneria Informatica — Flutter, Android, iOS", "03/2021 – 05/2023")[
  Mobile development, customer relationships, custom libraries and teaching. Flutter widgets/rendering, responsive/adaptive layouts, Provider/Riverpod/BLoC, DI, Clean Architecture, Dio/HTTP, JSON/freezed, Navigator 1.0/2.0, route guards, deep linking, SharedPreferences/Hive/SQLite. Android: Lifecycle, Room, Retrofit, MVVM, XML/Compose, Koin, certificate pinning, ZXing, Matomo. iOS: Swift 5, SwiftUI, UIKit, OpenCombine, Keychain, UserDefaults, Core Data, Realm, URLSession.
]

#role("Muni S.r.l — Android & iOS Mobile Developer", "2021 – 2023")[
  Music-industry Android/iOS app with SwiftUI, Jetpack Compose, Combine, Retrofit, Room, CoreData and experimental Realm. Backend evolved from PHP/relational DB to AWS DynamoDB and WebSocket API serverless architecture.
]

#role("Italiaonline — Android Developer & Advertising Tester", "06/2020 – 12/2021")[
  Header-bidding management, Libero.it TDD/BDD with Selenium and Android development on Libero Servizi.
]

#role("Università degli Studi di Bari Aldo Moro — Intern", "12/2019 – 05/2020")[
  Chatbot built with Google Dialogflow to support people with dementia disease.
]

#section("About")
Tech enthusiast with 4+ years of experience. Lived in Italy and Spain until 2024, improving English and learning Spanish. Currently based in Italy.

#section("Core Skills")
Flutter 5/5 · Android Studio 5/5 · GitLab 5/5 · Jira 5/5 · Scrum 5/5 · Figma 4/5 · NDK 4/5 · C++ 3/5 · Dexguard 4/5 · Bluetooth 4/5 · Compose 5/5 · KeyStore 4/5 · Bitrise/CI-CD 3/5

#section("Tech Stack")
Java · Java EE · Kotlin · Android · XML · Compose · MVVM · Clean Architecture · Flutter · Dart · InAppWebView · JavaScript injection · WebView postMessage · Swift · UIKit · SwiftUI · AWS Lambda · Kinesis · DynamoDB · Spring · Spring Boot · Fastlane · Jenkins · Docker · React · Angular · Vue · Dio · Firebase · Hive · SQLite · Room · Core Data · Realm

#section("Patterns")
MVVM · MVC · MVI · MVVM with Coordinator · Martin Clean Architecture · BLoC · Cubit · Provider · Riverpod

#section("Soft Skills")
Team management, team building, Scrum adoption, MR/PR review, fluent English through foreign experience and international team leadership.

#section("Languages")
Italian: Native\
English: C1\
Spanish: B1

#section("Certifications")
#text(weight: "bold")[Scrum PSD I Certified] — Scrum.org, score 90%. Credly: https://www.credly.com/badges/6aa10dfd-0c48-4c64-89d2-b6be856e36ce/public_url

#text(weight: "bold")[MasterZ — Blockchain & Digital Assets] — Digital assets, consensus algorithms, Solidity, NFT collections. Final PW: https://meteora-space.web.app/ · OpenSea certificate: https://opensea.io/assets/matic/0x2953399124f0cbb46d2cbacd8a89cf0599974963/37912846989437473799933213870497165215501391704981195481847522891606114959361

#section("Education")
#text(weight: "bold")[Università degli Studi di Bari Aldo Moro]\
Bachelor, Informatica e Tecnologie per la Produzione del Software, 2016–2019. Degree: 99/110. Thesis: Progettazione e sviluppo di un’applicazione innovativa di supporto agli anziani con problemi di declino cognitivo lieve.

#section("Projects")
AuthJWTExample — Spring/Kotlin\
https://github.com/foccoland/AuthJWTExample\
Flawlessly — Flutter/Dart\
https://github.com/foccoland/Flawlessly\
MixKit — UIKit/SwiftUI/Swift\
https://github.com/foccoland/MixKit

#section("Teaching")
Istituto Fermi — Android & Flutter Development Teacher, 2022. Android/mobile course with RecyclerViews, layouts, patterns, project structure and persistence.
