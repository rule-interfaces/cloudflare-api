public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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

extension CloudflareContracts24.Accounts.Pipelines.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Streams: Streams.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Streams.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply
            func get(accountId: String, streamId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply
            func update(
                accountId: String,
                streamId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply
            func delete(accountId: String, streamId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/streams"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.V1.Streams.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/streams"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/streams"
        \.streamId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/streams"
        \.streamId
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/streams"
        \.streamId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pipelineId: String?
        public var name: String?
        public var orderBy: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            pipelineId: String? = nil,
            name: String? = nil,
            orderBy: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.pipelineId = pipelineId
            self.name = name
            self.orderBy = orderBy
            self.direction = direction
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var format: Cloudflare.CloudflarePipelinesFormat?
        public var http: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.Http?
        public var schema: Cloudflare.CloudflarePipelinesConnectionSchema?
        public var workerBinding: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.WorkerBinding?

        public init(
            name: String,
            format: Cloudflare.CloudflarePipelinesFormat? = nil,
            http: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.Http? = nil,
            schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil,
            workerBinding: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.WorkerBinding? = nil
        ) {
            self.name = name
            self.format = format
            self.http = http
            self.schema = schema
            self.workerBinding = workerBinding
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var http: Cloudflare.Http?
        public var workerBinding: Cloudflare.WorkerBinding?

        public init(http: Cloudflare.Http? = nil, workerBinding: Cloudflare.WorkerBinding? = nil) {
            self.http = http
            self.workerBinding = workerBinding
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result41]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [Cloudflare.Result41], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var authentication: Bool
        public var enabled: Bool
        public var cors: Cloudflare.Cors?

        public init(authentication: Bool, enabled: Bool, cors: Cloudflare.Cors? = nil) {
            self.authentication = authentication
            self.enabled = enabled
            self.cors = cors
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerBinding: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
