public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts13.Accounts.Artifacts.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var blob: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob { get }
            var commit: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit { get }
            var file: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File { get }
            var log: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log { get }
            var raw: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw { get }
            var refs: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs { get }
            var tokens: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens { get }
            var tree: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree { get }
            func list(
                accountId: String,
                namespace: String,
                _ query: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List
            func create(
                accountId: String,
                namespace: String,
                _ request: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposCreateReply
            func get(accountId: String, namespace: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get
            func delete(accountId: String, namespace: String, name: String) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposDeleteReply
            func fork(
                accountId: String,
                namespace: String,
                name: String,
                _ request: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Fork
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork
            func `import`(
                accountId: String,
                namespace: String,
                name: String,
                _ request: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Import
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposCreateReply
            func shallowFork(
                accountId: String,
                namespace: String,
                name: String,
                _ request: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.ArtifactsReposShallowForkReply>
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        HTTP.Query.form(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        HTTP.Body.json(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtifactsReposCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtifactsReposCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtifactsReposDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtifactsReposDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "fork"
        HTTP.Body.json(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Fork.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "import"
        HTTP.Body.json(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Import.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtifactsReposCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtifactsReposCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.ShallowFork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "shallow-fork"
        HTTP.Body.json(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Cloudflare.ArtifactsReposShallowForkReply.Codec>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Cloudflare.ArtifactsReposShallowForkReply.coder)), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var search: String?
        public var sort: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Sort?
        public var direction: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Direction?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            search: String? = nil,
            sort: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Sort? = nil,
            direction: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Direction? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.search = search
            self.sort = sort
            self.direction = direction
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var defaultBranch: String?
        public var description: String?
        public var readOnly: Bool?

        public init(name: String, defaultBranch: String? = nil, description: String? = nil, readOnly: Bool? = nil) {
            self.name = name
            self.defaultBranch = defaultBranch
            self.description = description
            self.readOnly = readOnly
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var defaultBranchOnly: Bool?
        public var description: String?
        public var readOnly: Bool?

        public init(name: String, defaultBranchOnly: Bool? = nil, description: String? = nil, readOnly: Bool? = nil) {
            self.name = name
            self.defaultBranchOnly = defaultBranchOnly
            self.description = description
            self.readOnly = readOnly
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var branch: String?
        public var depth: Int64?
        public var readOnly: Bool?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, branch: String? = nil, depth: Int64? = nil, readOnly: Bool? = nil) {
            self.url = url
            self.branch = branch
            self.depth = depth
            self.readOnly = readOnly
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShallowFork: Hashable, Sendable, JSON.Coded {
        public var commit: String
        public var source: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork.Source
        public var message: String?

        public init(commit: String, source: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork.Source, message: String? = nil) {
            self.commit = commit
            self.source = source
            self.message = message
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: [Cloudflare.Result27]
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: [Cloudflare.Result27], resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: [Cloudflare.Result27],
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: Cloudflare.Result27
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: Cloudflare.Result27, resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: Cloudflare.Result27,
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Result
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Result,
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
            result: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Result,
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case lastPushAt = "last_push_at"
        case name
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var defaultBranch: String
        public var id: String
        public var name: String
        public var objects: Int64
        public var remote: String
        public var token: String
        public var description: String?

        public init(defaultBranch: String, id: String, name: String, objects: Int64, remote: String, token: String, description: String? = nil) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.objects = objects
            self.remote = remote
            self.token = token
            self.description = description
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: String

        public init(name: String, namespace: String) {
            self.name = name
            self.namespace = namespace
        }
    }
}
