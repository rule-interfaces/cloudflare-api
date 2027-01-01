public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts24.Accounts.Pipelines.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateSql: ValidateSql.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/validate_sql"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sql: String

        public init(sql: String) {
            self.sql = sql
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.Result
        public var success: Bool

        public init(result: CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tables: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: String
        public var version: Double

        public init(id: String, name: String, type: String, version: Double) {
            self.id = id
            self.name = name
            self.type = type
            self.version = version
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var tables: [String: CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.Result.Tables]
        public var graph: Cloudflare.CloudflarePipelinesPipelineGraph?

        public init(tables: [String: CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create.Result.Tables], graph: Cloudflare.CloudflarePipelinesPipelineGraph? = nil) {
            self.tables = tables
            self.graph = graph
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var pipelines: CloudflareContracts24.Accounts.Pipelines.V1.Pipelines { get }
            var sinks: CloudflareContracts24.Accounts.Pipelines.V1.Sinks { get }
            var streams: CloudflareContracts24.Accounts.Pipelines.V1.Streams { get }
            var validateSql: CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql { get }
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1: HTTP.Interface {}
