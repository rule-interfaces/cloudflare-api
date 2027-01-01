public import Async_Sequence
public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_6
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
public import HTTP_Router_Stream
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var query: CloudflareContracts13.Accounts.Analytics.Query { get }
            var sql: CloudflareContracts13.Accounts.Analytics.Sql { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics: HTTP.Interface {}

extension CloudflareContracts13.Accounts.AnalyticsEngine {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            func getStream(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func get(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.GetHeaders, Cloudflare.AnalyticsEngineJsonFormatResponse>
            func createStream(accountId: String, _ request: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func create(
                accountId: String,
                _ request: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.CreateHeaders, Cloudflare.AnalyticsEngineJsonFormatResponse>
        }
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql: HTTP.Interface {}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "analytics_engine/sql"
        HTTP.Query.form(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.AnalyticsEngineJsonFormatResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.AnalyticsEngineJsonFormatResponse.coder)),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.GetStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "analytics_engine/sql"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics_engine/sql"
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.AnalyticsEngineJsonFormatResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.CreateHeaders.self), HTTP.Reply.JSON(Cloudflare.AnalyticsEngineJsonFormatResponse.coder)),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.CreateStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics_engine/sql"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xQueryId: String?

        public init(xQueryId: String? = nil) {
            self.xQueryId = xQueryId
        }
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xQueryId: String?

        public init(xQueryId: String? = nil) {
            self.xQueryId = xQueryId
        }
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.GetHeaders {
    public static var names: [String] { ["X-Query-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xQueryId: values.xQueryId)
    }

    public var values: Values { .init(xQueryId: xQueryId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Query-Id")
        public var xQueryId: String?

        public init(xQueryId: String? = nil) {
            self.xQueryId = xQueryId
        }
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.CreateHeaders {
    public static var names: [String] { ["X-Query-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xQueryId: values.xQueryId)
    }

    public var values: Values { .init(xQueryId: xQueryId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Query-Id")
        public var xQueryId: String?

        public init(xQueryId: String? = nil) {
            self.xQueryId = xQueryId
        }
    }
}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnalyticsEngine: AnalyticsEngine.Interface, Sendable {
        public protocol Interface {
            var sql: CloudflareContracts13.Accounts.AnalyticsEngine.Sql { get }
        }
    }
}

extension CloudflareContracts13.Accounts.AnalyticsEngine: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Argo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CountZonesEnabled: CountZonesEnabled.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigCountZonesResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Argo.CountZonesEnabled: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Argo.CountZonesEnabled.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "argo/count_zones_enabled"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArgoConfigCountZonesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArgoConfigCountZonesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Argo: Argo.Interface, Sendable {
        public protocol Interface {
            var countZonesEnabled: CloudflareContracts13.Accounts.Argo.CountZonesEnabled { get }
        }
    }
}

extension CloudflareContracts13.Accounts.Argo: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blob: Blob.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                namespace: String,
                name: String,
                hash: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply.GetHeaders, [Byte]>
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "blob"
        \.hash
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply.GetHeaders>, HTTP.Reply.Octets>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?
        public var contentLength: Int64?

        public init(cacheControl: String? = nil, contentLength: Int64? = nil) {
            self.cacheControl = cacheControl
            self.contentLength = contentLength
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply.GetHeaders {
    public static var names: [String] { ["cache-control", "content-length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl, contentLength: values.contentLength)
    }

    public var values: Values { .init(cacheControl: cacheControl, contentLength: contentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cache-control")
        public var cacheControl: String?
        @Named("content-length")
        public var contentLength: Int64?

        public init(cacheControl: String? = nil, contentLength: Int64? = nil) {
            self.cacheControl = cacheControl
            self.contentLength = contentLength
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commit: Commit.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                namespace: String,
                name: String,
                hash: String
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.GetHeaders, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get>
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "artifacts/namespaces"
        \.namespace
        "repos"
        \.name
        "commit"
        \.hash
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.GetHeaders>,
                HTTP.Reply.JSON<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.GetHeaders.self),
                HTTP.Reply.JSON(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: Cloudflare.Result28
        public let success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: Cloudflare.Result28, resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: Cloudflare.Result28,
            success: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get.Success,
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.GetHeaders {
    public static var names: [String] { ["cache-control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cache-control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get.Success {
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

extension CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
