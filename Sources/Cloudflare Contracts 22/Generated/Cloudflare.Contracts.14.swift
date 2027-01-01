public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts22.Accounts.Logs.Explorer.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse
            func create(accountId: String, _ request: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/explorer/query/sql"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexQueryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexQueryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logs/explorer/query/sql"
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexQueryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexQueryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var sql: CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Query: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explorer: Explorer.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts22.Accounts.Logs.Explorer.Datasets { get }
            var query: CloudflareContracts22.Accounts.Logs.Explorer.Query { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.Logs.List.Request.GetQuery,
                _ headers: CloudflareContracts22.Accounts.Logs.List.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.Logs.List.Reply.Get
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.List: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/list"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logs.List.Request.GetQuery.self)
        HTTP.Header.record(CloudflareContracts22.Accounts.Logs.List.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts22.Accounts.Logs.List.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts22.Accounts.Logs.List.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.List {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var bucket: String
        public var prefix: String?
        public var limit: Int64?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, bucket: String, prefix: String? = nil, limit: Int64? = nil) {
            self.start = start
            self.end = end
            self.bucket = bucket
            self.prefix = prefix
            self.limit = limit
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.List.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var r2AccessKeyId: String
        public var r2SecretAccessKey: String

        public init(r2AccessKeyId: String, r2SecretAccessKey: String) {
            self.r2AccessKeyId = r2AccessKeyId
            self.r2SecretAccessKey = r2SecretAccessKey
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.List {
    public enum Reply {}
}

extension CloudflareContracts22.Accounts.Logs.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?
        public var messages: [String]?
        public var result: CloudflareContracts22.Accounts.Logs.List.Reply.Get.Result?
        public var success: Bool?

        public init(errors: [String]? = nil, messages: [String]? = nil, result: CloudflareContracts22.Accounts.Logs.List.Reply.Get.Result? = nil, success: Bool? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.List.Request.GetHeaders {
    public static var names: [String] { ["R2-Access-Key-Id", "R2-Secret-Access-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(r2AccessKeyId: values.r2AccessKeyId, r2SecretAccessKey: values.r2SecretAccessKey)
    }

    public var values: Values { .init(r2AccessKeyId: r2AccessKeyId, r2SecretAccessKey: r2SecretAccessKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts22.Accounts.Logs.List.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("R2-Access-Key-Id")
        public var r2AccessKeyId: String
        @Named("R2-Secret-Access-Key")
        public var r2SecretAccessKey: String

        public init(r2AccessKeyId: String, r2SecretAccessKey: String) {
            self.r2AccessKeyId = r2AccessKeyId
            self.r2SecretAccessKey = r2SecretAccessKey
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.List.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var keys: [String]?

        public init(keys: [String]? = nil) {
            self.keys = keys
        }
    }
}

extension CloudflareContracts22.Accounts.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retrieve: Retrieve.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetQuery,
                _ headers: CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> JSON
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Retrieve: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Retrieve.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/retrieve"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetQuery.self)
        HTTP.Header.record(CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetHeaders.self)
    }
}

extension CloudflareContracts22.Accounts.Logs.Retrieve {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.Retrieve.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var bucket: String
        public var prefix: String?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, bucket: String, prefix: String? = nil) {
            self.start = start
            self.end = end
            self.bucket = bucket
            self.prefix = prefix
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Retrieve.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var r2AccessKeyId: String
        public var r2SecretAccessKey: String

        public init(r2AccessKeyId: String, r2SecretAccessKey: String) {
            self.r2AccessKeyId = r2AccessKeyId
            self.r2SecretAccessKey = r2SecretAccessKey
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetHeaders {
    public static var names: [String] { ["R2-Access-Key-Id", "R2-Secret-Access-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(r2AccessKeyId: values.r2AccessKeyId, r2SecretAccessKey: values.r2SecretAccessKey)
    }

    public var values: Values { .init(r2AccessKeyId: r2AccessKeyId, r2SecretAccessKey: r2SecretAccessKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("R2-Access-Key-Id")
        public var r2AccessKeyId: String
        @Named("R2-Secret-Access-Key")
        public var r2SecretAccessKey: String

        public init(r2AccessKeyId: String, r2SecretAccessKey: String) {
            self.r2AccessKeyId = r2AccessKeyId
            self.r2SecretAccessKey = r2SecretAccessKey
        }
    }
}
