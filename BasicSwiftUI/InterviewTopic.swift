//
//  InterviewTopic.swift
//  BasicSwiftUI
//
//  Created by Sudheshna on 17/8/2026.
//

import Foundation
/*
 - title → the row label ("View Modifiers")
 - summary → the "What it solves" paragraph
 - codeExample → the grey monospaced code block
 - practiceTask → the "Custom modifier" instruction
 - isCompleted → the checkmark, the toggle, and the Pending/Completed filter
 - id → invisible to the user; it's how SwiftUI tells rows apart

 Identifiable is a promise to SwiftUI: "every one of these has a unique id." Lists need that to track which row is which when things change.
 */

struct InterviewTopic: Identifiable {
    let id = UUID()
    var title: String
    var summary: String
    var codeExample: String
    var practiceTask: String
    var isCompleted: Bool
}

extension InterviewTopic {
    static let samples: [InterviewTopic] = [
            InterviewTopic(
                title: "Swift + Git",
                summary: "Swift fundamentals, language behaviour, collections, protocols, error handling and essential Git workflows.",
                codeExample: """
                struct User {
                    let id: UUID
                    var name: String
                }

                git checkout -b feature/login
                """,
                practiceTask: "Explain value semantics, optionals, closures and protocols. Then create a branch, commit a change and merge it.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "UIKit + SwiftUI",
                summary: "Build interfaces using UIKit and SwiftUI, understand their lifecycles, state management and interoperability.",
                codeExample: """
                struct ProfileView: View {
                    @State private var name = ""

                    var body: some View {
                        TextField("Name", text: $name)
                    }
                }
                """,
                practiceTask: "Build a login screen in SwiftUI and explain how its state and lifecycle differ from UIKit.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Architecture Patterns",
                summary: "Organise an iOS application using MVC, MVVM, Coordinator and Clean Architecture.",
                codeExample: """
                protocol GetUserUseCase {
                    func execute() async throws -> User
                }

                @MainActor
                final class UserViewModel: ObservableObject { }
                """,
                practiceTask: "Draw the flow from View to ViewModel, UseCase, Repository and API client for one feature.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Networking + Security",
                summary: "Call REST APIs safely using URLSession, Codable, authentication, Keychain and secure network practices.",
                codeExample: """
                let (data, response) = try await URLSession.shared.data(from: url)
                let user = try JSONDecoder().decode(User.self, from: data)
                """,
                practiceTask: "Implement a login API call and securely store the returned access token in Keychain.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Swift Concurrency",
                summary: "Use async/await, Task, async let, task groups, actors, cancellation and MainActor correctly.",
                codeExample: """
                async let profile = fetchProfile()
                async let messages = fetchMessages()

                let result = try await (profile, messages)
                """,
                practiceTask: "Fetch two independent API responses concurrently and update the UI through a MainActor ViewModel.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Combine / RxSwift",
                summary: "Handle asynchronous streams, transformations, subscriptions and cancellation using reactive programming.",
                codeExample: """
                searchText
                    .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
                    .removeDuplicates()
                    .sink { query in
                        print(query)
                    }
                """,
                practiceTask: "Create a debounced search flow and explain publisher, subscriber, operator and cancellation.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Dependency Injection",
                summary: "Supply dependencies from outside a type to improve separation, flexibility and testability.",
                codeExample: """
                final class LoginViewModel {
                    private let loginService: LoginService

                    init(loginService: LoginService) {
                        self.loginService = loginService
                    }
                }
                """,
                practiceTask: "Inject a protocol-based service into a ViewModel and replace it with a mock in a unit test.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Persistence",
                summary: "Store data using UserDefaults, Keychain, files, Core Data or SwiftData based on its purpose.",
                codeExample: """
                @Model
                final class SavedArticle {
                    var title: String

                    init(title: String) {
                        self.title = title
                    }
                }
                """,
                practiceTask: "Save favourite articles locally and explain why authentication tokens should use Keychain instead.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Testing",
                summary: "Verify application behaviour using XCTest, mocks, dependency injection and UI tests.",
                codeExample: """
                func testLoginSucceeds() async throws {
                    let result = try await sut.login()
                    XCTAssertTrue(result.isAuthenticated)
                }
                """,
                practiceTask: "Write ViewModel tests for successful login, invalid credentials and network failure.",
                isCompleted: false
            ),

            InterviewTopic(
                title: "Performance + Memory Management",
                summary: "Understand ARC, strong and weak references, retain cycles, profiling and efficient UI rendering.",
                codeExample: """
                service.loadData { [weak self] result in
                    self?.handle(result)
                }
                """,
                practiceTask: "Create and fix a retain cycle, then explain how Instruments helps detect memory and performance problems.",
                isCompleted: false
            )
        ]
}
