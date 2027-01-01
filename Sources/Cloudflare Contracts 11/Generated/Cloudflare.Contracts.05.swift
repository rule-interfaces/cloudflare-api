public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var memories: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories { get }
            var sessions: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Sessions { get }
            func list(
                accountId: String,
                namespaceName: String,
                _ query: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List
            func delete(accountId: String, namespaceName: String, profileName: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply
            func ingest(
                accountId: String,
                namespaceName: String,
                profileName: String,
                _ request: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest
            ) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply
            func recall(
                accountId: String,
                namespaceName: String,
                profileName: String,
                _ request: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall
            func remember(
                accountId: String,
                namespaceName: String,
                profileName: String,
                _ request: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Remember
            ) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryMemoryGetReply
            func summary(
                accountId: String,
                namespaceName: String,
                profileName: String,
                _ request: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Summary
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        HTTP.Query.form(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryNamespaceDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryNamespaceDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Ingest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "ingest"
        HTTP.Body.json(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryNamespaceDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryNamespaceDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Recall: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "recall"
        HTTP.Body.json(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Remember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "remember"
        HTTP.Body.json(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Remember.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryMemoryGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryMemoryGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Summary: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "summary"
        HTTP.Body.json(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Summary.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?

        public init(perPage: Int64? = nil, cursor: String? = nil) {
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ingest: Hashable, Sendable, JSON.Coded {
        public var messages: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages]
        @Named("sessionId")
        public var sessionId: String?

        public init(messages: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages], sessionId: String? = nil) {
            self.messages = messages
            self.sessionId = sessionId
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recall: Hashable, Sendable, JSON.Coded {
        public var query: String
        @Named("referenceDate")
        public var referenceDate: String?
        @Named("responseLength")
        public var responseLength: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ResponseLength?
        @Named("thinkingLevel")
        public var thinkingLevel: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ThinkingLevel?

        public init(
            query: String,
            referenceDate: String? = nil,
            responseLength: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ResponseLength? = nil,
            thinkingLevel: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ThinkingLevel? = nil
        ) {
            self.query = query
            self.referenceDate = referenceDate
            self.responseLength = responseLength
            self.thinkingLevel = thinkingLevel
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remember: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Named("sessionId")
        public var sessionId: String?

        public init(content: String, sessionId: String? = nil) {
            self.content = content
            self.sessionId = sessionId
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Result]
        public let success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo8?

        public init(
            errors: [Cloudflare.Errors7],
            messages: [Cloudflare.Errors7],
            result: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Result],
            resultInfo: Cloudflare.ResultInfo8? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors7],
            messages: [Cloudflare.Errors7],
            result: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Result],
            success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo8?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recall: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Result
        public let success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Success

        public init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors7],
            messages: [Cloudflare.Errors7],
            result: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Result,
            success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Result
        public let success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Success

        public init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors7],
            messages: [Cloudflare.Errors7],
            result: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Result,
            success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String) {
            self.createdAt = createdAt
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case assistant
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var role: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages.Role
        public var timestamp: String?

        public init(content: String, role: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages.Role, timestamp: String? = nil) {
            self.content = content
            self.role = role
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ResponseLength {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "short": .short
            case "medium": .medium
            case "long": .long
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .short: "short"
        case .medium: "medium"
        case .long: "long"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ThinkingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall {
    public enum ResponseLength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case short
        case medium
        case long
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall {
    public enum ThinkingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Result {
    @Coded(keys: .snake)
    public struct Candidates: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var score: Double
        public var summary: String
        @Named("sessionId")
        public var sessionId: String?

        public init(id: String, score: Double, summary: String, sessionId: String? = nil) {
            self.id = id
            self.score = score
            self.summary = summary
            self.sessionId = sessionId
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var candidates: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Result.Candidates]
        public var count: Int64
        public var answer: String?

        public init(candidates: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall.Result.Candidates], count: Int64, answer: String? = nil) {
            self.candidates = candidates
            self.count = count
            self.answer = answer
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var summary: String

        public init(summary: String) {
            self.summary = summary
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
