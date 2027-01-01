public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct File: File.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                namespace: String,
                name: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply.GetHeaders, [Byte]>
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "file"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply.GetHeaders>, HTTP.Reply.Octets>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: String
        public var path: String

        public init(ref: String, path: String) {
            self.ref = ref
            self.path = path
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var contentLength: Int64?

        public init(contentLength: Int64? = nil) {
            self.contentLength = contentLength
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply.GetHeaders {
    public static var names: [String] { ["content-length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLength: values.contentLength)
    }

    public var values: Values { .init(contentLength: contentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("content-length")
        public var contentLength: Int64?

        public init(contentLength: Int64? = nil) {
            self.contentLength = contentLength
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Log: Log.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespace: String,
                name: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "log"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ref: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(ref: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.ref = ref
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: [Cloudflare.Result28]
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: [Cloudflare.Result28], resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: [Cloudflare.Result28],
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                namespace: String,
                name: String,
                ref: String,
                path: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply.GetHeaders, String>
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "raw"
        \.ref
        HTTP.Segments.Reserved<String>()
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply.GetHeaders>, HTTP.Reply.JSON<String.Codec>>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply.GetHeaders.self), HTTP.Reply.JSON(String.coder)), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var contentLength: Int64?
        public var contentSecurityPolicy: String?

        public init(contentLength: Int64? = nil, contentSecurityPolicy: String? = nil) {
            self.contentLength = contentLength
            self.contentSecurityPolicy = contentSecurityPolicy
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply.GetHeaders {
    public static var names: [String] { ["content-length", "content-security-policy"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLength: values.contentLength, contentSecurityPolicy: values.contentSecurityPolicy)
    }

    public var values: Values { .init(contentLength: contentLength, contentSecurityPolicy: contentSecurityPolicy) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("content-length")
        public var contentLength: Int64?
        @Named("content-security-policy")
        public var contentSecurityPolicy: String?

        public init(contentLength: Int64? = nil, contentSecurityPolicy: String? = nil) {
            self.contentLength = contentLength
            self.contentSecurityPolicy = contentSecurityPolicy
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refs: Refs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                namespace: String,
                name: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "refs"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var limit: Int64?
        public var cursor: String?

        public init(prefix: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.prefix = prefix
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo11?

        public init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result,
            resultInfo: Cloudflare.ResultInfo11? = nil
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
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result,
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo11?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Refs.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Refs {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case other
        case otherValue(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Head: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var hash: String?

        public init(target: String, hash: String? = nil) {
            self.target = target
            self.hash = hash
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refs: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var kind: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Refs.Kind
        public var name: String
        public var shortName: String
        public var peeledHash: String?

        public init(hash: String, kind: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Refs.Kind, name: String, shortName: String, peeledHash: String? = nil) {
            self.hash = hash
            self.kind = kind
            self.name = name
            self.shortName = shortName
            self.peeledHash = peeledHash
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var head: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Head
        public var refs: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Refs]

        public init(
            head: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Head,
            refs: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get.Result.Refs]
        ) {
            self.head = head
            self.refs = refs
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
