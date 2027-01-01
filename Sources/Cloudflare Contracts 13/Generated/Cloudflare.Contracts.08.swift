public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespace: String,
                name: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "tokens"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery.State?
        public var page: Int64?
        public var perPage: Int64?

        public init(state: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery.State? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.state = state
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result]
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result],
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
            result: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result],
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case revoked
        case all
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result.Scope {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case revoked
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result.Scope
        public var state: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result.State

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result.Scope,
            state: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List.Result.State
        ) {
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.scope = scope
            self.state = state
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
