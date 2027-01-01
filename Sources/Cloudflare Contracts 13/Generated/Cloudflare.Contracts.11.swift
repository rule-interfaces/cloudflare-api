public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                namespace: String,
                _ request: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create
            func delete(accountId: String, namespace: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposDeleteReply
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "tokens"
        HTTP.Body.json(CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "tokens"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtifactsReposDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtifactsReposDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create.Scope?
        public var ttl: Int64?

        public init(repo: String, scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create.Scope? = nil, ttl: Int64? = nil) {
            self.repo = repo
            self.scope = scope
            self.ttl = ttl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result,
            resultInfo: Cloudflare.ResultInfo10? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result,
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Success,
            resultInfo: Cloudflare.ResultInfo10?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var plaintext: String
        public var scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result.Scope

        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            plaintext: String,
            scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create.Result.Scope
        ) {
            self.expiresAt = expiresAt
            self.id = id
            self.plaintext = plaintext
            self.scope = scope
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var repos: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos { get }
            var tokens: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List
            func create(accountId: String, _ request: CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsNamespacesCreateReply
            func get(accountId: String, namespace: String) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsNamespacesCreateReply
            func delete(accountId: String, namespace: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        HTTP.Body.json(CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtifactsNamespacesCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtifactsNamespacesCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtifactsNamespacesCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtifactsNamespacesCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public var jurisdiction: CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create.Jurisdiction?

        public init(namespace: String, jurisdiction: CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create.Jurisdiction? = nil) {
            self.namespace = namespace
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: [Cloudflare.Result26]
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: [Cloudflare.Result26], resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: [Cloudflare.Result26],
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo10?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unrestricted": .unrestricted
            case "us": .us
            case "eu": .eu
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrestricted: "unrestricted"
        case .us: "us"
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrestricted
        case us
        case eu
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var namespaces: CloudflareContracts13.Accounts.Artifacts.Namespaces { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts: HTTP.Interface {}
