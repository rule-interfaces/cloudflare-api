public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            var v1: CloudflareContracts24.Accounts.Pipelines.V1 { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.Pipelines.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.Reply.GetAccountIdQuery
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply
            func get(accountId: String, pipelineName: String) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply
            func replace(
                accountId: String,
                pipelineName: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply
            func delete(accountId: String, pipelineName: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pipelines.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pipelines.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pipelines"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.GetAccountIdPipelineName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines"
        \.pipelineName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "pipelines"
        \.pipelineName
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pipelines"
        \.pipelineName
    }
}

extension CloudflareContracts24.Accounts.Pipelines {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pipelines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var page: String?
        public var perPage: Int64?

        public init(search: String? = nil, page: String? = nil, perPage: Int64? = nil) {
            self.search = search
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destination: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination
        public var name: String
        public var source: [CloudflareContracts24.Accounts.Pipelines.Request.Create.Source]

        public init(destination: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination, name: String, source: [CloudflareContracts24.Accounts.Pipelines.Request.Create.Source]) {
            self.destination = destination
            self.name = name
            self.source = source
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var destination: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination
        public var name: String
        public var source: [CloudflareContracts24.Accounts.Pipelines.Request.Replace.Source]

        public init(destination: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination, name: String, source: [CloudflareContracts24.Accounts.Pipelines.Request.Replace.Source]) {
            self.destination = destination
            self.name = name
            self.source = source
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pipelines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.ResultInfo5
        public var results: [Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline]
        public var success: Bool

        public init(resultInfo: Cloudflare.ResultInfo5, results: [Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline], success: Bool) {
            self.resultInfo = resultInfo
            self.results = results
            self.success = success
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("http") && json["format"] == .string("json") {
                    return .cloudflarePipelinesWorkersPipelinesHttpSource(try Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("binding") && json["format"] == .string("json") {
                    return .cloudflarePipelinesWorkersPipelinesBindingSource(try Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesWorkersPipelinesHttpSource(let value): try Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.coder.json(value)
                case .cloudflarePipelinesWorkersPipelinesBindingSource(let value): try Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var batch: Cloudflare.Batch
        public var compression: Cloudflare.Compression
        public var credentials: Cloudflare.Credentials
        public let format: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination.Format
        public var path: Cloudflare.PathValue
        public let type: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination.TypeValue

        public init(batch: Cloudflare.Batch, compression: Cloudflare.Compression, credentials: Cloudflare.Credentials, path: Cloudflare.PathValue) {
            self.batch = batch
            self.compression = compression
            self.credentials = credentials
            self.path = path
            self.format = .json
            self.type = .r2
        }

        private init(
            batch: Cloudflare.Batch,
            compression: Cloudflare.Compression,
            credentials: Cloudflare.Credentials,
            format: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination.Format,
            path: Cloudflare.PathValue,
            type: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination.TypeValue
        ) {
            self.batch = batch
            self.compression = compression
            self.credentials = credentials
            self.format = format
            self.path = path
            self.type = type
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesWorkersPipelinesHttpSource(Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource)
        indirect case cloudflarePipelinesWorkersPipelinesBindingSource(Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource)
        case other(JSON)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("http") && json["format"] == .string("json") {
                    return .cloudflarePipelinesWorkersPipelinesHttpSource(try Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("binding") && json["format"] == .string("json") {
                    return .cloudflarePipelinesWorkersPipelinesBindingSource(try Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesWorkersPipelinesHttpSource(let value): try Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.coder.json(value)
                case .cloudflarePipelinesWorkersPipelinesBindingSource(let value): try Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var batch: Cloudflare.Batch
        public var compression: Cloudflare.Compression
        public let format: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination.Format
        public var path: Cloudflare.PathValue
        public let type: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination.TypeValue
        public var credentials: Cloudflare.Credentials?

        public init(batch: Cloudflare.Batch, compression: Cloudflare.Compression, path: Cloudflare.PathValue, credentials: Cloudflare.Credentials? = nil) {
            self.batch = batch
            self.compression = compression
            self.path = path
            self.credentials = credentials
            self.format = .json
            self.type = .r2
        }

        private init(
            batch: Cloudflare.Batch,
            compression: Cloudflare.Compression,
            format: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination.Format,
            path: Cloudflare.PathValue,
            type: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination.TypeValue,
            credentials: Cloudflare.Credentials?
        ) {
            self.batch = batch
            self.compression = compression
            self.format = format
            self.path = path
            self.type = type
            self.credentials = credentials
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.Request.Replace {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesWorkersPipelinesHttpSource(Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource)
        indirect case cloudflarePipelinesWorkersPipelinesBindingSource(Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource)
        case other(JSON)
    }
}
