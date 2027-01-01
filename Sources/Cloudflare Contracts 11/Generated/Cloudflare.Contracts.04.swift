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

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespaceName: String,
                profileName: String,
                _ query: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List
            func get(accountId: String, namespaceName: String, profileName: String, memoryId: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryMemoryGetReply
            func delete(accountId: String, namespaceName: String, profileName: String, memoryId: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryMemoryGetReply
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "memories"
        HTTP.Query.form(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "memories"
        \.memoryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryMemoryGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryMemoryGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "memories"
        \.memoryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryMemoryGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryMemoryGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var sessionId: String?
        public var type: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery.TypeValue?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            sessionId: String? = nil,
            type: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery.TypeValue? = nil
        ) {
            self.perPage = perPage
            self.cursor = cursor
            self.sessionId = sessionId
            self.type = type
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result]
        public let success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo8?

        public init(
            errors: [Cloudflare.Errors7],
            messages: [Cloudflare.Errors7],
            result: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result],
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
            result: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result],
            success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Success,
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

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fact
        case event
        case instruction
        case task
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fact": .fact
            case "event": .event
            case "instruction": .instruction
            case "task": .task
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fact: "fact"
        case .event: "event"
        case .instruction: "instruction"
        case .task: "task"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fact
        case event
        case instruction
        case task
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Success {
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

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var summary: String
        public var type: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result.TypeValue
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sessionId")
        public var sessionId: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            summary: String,
            type: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List.Result.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sessionId: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.summary = summary
            self.type = type
            self.updatedAt = updatedAt
            self.sessionId = sessionId
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func delete(accountId: String, namespaceName: String, profileName: String, sessionId: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Sessions: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Sessions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
        "profiles"
        \.profileName
        "sessions"
        \.sessionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryNamespaceDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryNamespaceDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
