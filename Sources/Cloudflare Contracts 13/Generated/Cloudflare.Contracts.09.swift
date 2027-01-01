public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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
    public struct Tree: Tree.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                namespace: String,
                name: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.GetHeaders, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get>
            func list(
                accountId: String,
                namespace: String,
                name: String,
                hash: String
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.ListHeaders, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List>
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "tree"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.GetHeaders>,
                HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.GetHeaders.self),
                HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "tree"
        \.hash
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.ListHeaders>,
                HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.ListHeaders.self),
                HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: String?
        public var path: String?
        public var recursive: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery.Recursive?
        public var limit: Int64?
        public var maxDepth: Int64?
        public var cursor: String?

        public init(
            ref: String? = nil,
            path: String? = nil,
            recursive: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery.Recursive? = nil,
            limit: Int64? = nil,
            maxDepth: Int64? = nil,
            cursor: String? = nil
        ) {
            self.ref = ref
            self.path = path
            self.recursive = recursive
            self.limit = limit
            self.maxDepth = maxDepth
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo11?

        public init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result,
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
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result,
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result]
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result],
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
            result: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result],
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery.Recursive {
    public var description: String { rawValue }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery {
    public enum Recursive: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case _1 = "1"
        case _0 = "0"
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.GetHeaders {
    public static var names: [String] { ["cache-control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cache-control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result.Entries.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tree": .tree
            case "blob": .blob
            case "symlink": .symlink
            case "gitlink": .gitlink
            case "exec": .exec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tree: "tree"
        case .blob: "blob"
        case .symlink: "symlink"
        case .gitlink: "gitlink"
        case .exec: "exec"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result.Entries {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tree
        case blob
        case symlink
        case gitlink
        case exec
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var mode: String
        public var name: String
        public var path: String
        public var type: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result.Entries.TypeValue
        public var size: Int64?

        public init(
            hash: String,
            mode: String,
            name: String,
            path: String,
            type: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result.Entries.TypeValue,
            size: Int64? = nil
        ) {
            self.hash = hash
            self.mode = mode
            self.name = name
            self.path = path
            self.type = type
            self.size = size
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var entries: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result.Entries]
        public var path: String
        public var treeHash: String
        public var truncated: Bool
        public var incomplete: Bool?

        public init(entries: [CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get.Result.Entries], path: String, treeHash: String, truncated: Bool, incomplete: Bool? = nil) {
            self.entries = entries
            self.path = path
            self.treeHash = treeHash
            self.truncated = truncated
            self.incomplete = incomplete
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.ListHeaders {
    public static var names: [String] { ["cache-control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cache-control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tree": .tree
            case "blob": .blob
            case "symlink": .symlink
            case "gitlink": .gitlink
            case "exec": .exec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tree: "tree"
        case .blob: "blob"
        case .symlink: "symlink"
        case .gitlink: "gitlink"
        case .exec: "exec"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tree
        case blob
        case symlink
        case gitlink
        case exec
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var mode: String
        public var name: String
        public var type: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result.TypeValue
        public var size: Int64?

        public init(hash: String, mode: String, name: String, type: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List.Result.TypeValue, size: Int64? = nil) {
            self.hash = hash
            self.mode = mode
            self.name = name
            self.type = type
            self.size = size
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
