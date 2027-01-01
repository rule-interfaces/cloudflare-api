public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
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

extension CloudflareContracts24.Accounts.Pipelines.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sinks: Sinks.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create
            func get(accountId: String, sinkId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply
            func update(
                accountId: String,
                sinkId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply
            func delete(accountId: String, sinkId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/sinks"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/sinks"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/sinks"
        \.sinkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/sinks"
        \.sinkId
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/sinks"
        \.sinkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pipelineId: String?
        public var name: String?
        public var orderBy: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            pipelineId: String? = nil,
            name: String? = nil,
            orderBy: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.Direction? = nil,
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

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.TypeValue
        public var config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.Config?
        public var format: Cloudflare.CloudflarePipelinesSinkFormat?
        public var schema: Cloudflare.CloudflarePipelinesConnectionSchema?

        public init(
            name: String,
            type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.TypeValue,
            config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.Config? = nil,
            format: Cloudflare.CloudflarePipelinesSinkFormat? = nil,
            schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil
        ) {
            self.name = name
            self.type = type
            self.config = config
            self.format = format
            self.schema = schema
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update.Config

        public init(config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update.Config) {
            self.config = config
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result
        public var success: Bool

        public init(result: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket", "table_name"]) {
                    return .cloudflarePipelinesR2DataCatalogTablePublic(try Cloudflare.CloudflarePipelinesR2DataCatalogTablePublic.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket"]) {
                    return .cloudflarePipelinesR2TablePublic(try Cloudflare.CloudflarePipelinesR2TablePublic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesR2TablePublic(let value): try Cloudflare.CloudflarePipelinesR2TablePublic.coder.json(value)
                case .cloudflarePipelinesR2DataCatalogTablePublic(let value): try Cloudflare.CloudflarePipelinesR2DataCatalogTablePublic.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "r2": .r2
            case "r2_data_catalog": .r2DataCatalog
            case "basin_catalog": .basinCatalog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r2: "r2"
        case .r2DataCatalog: "r2_data_catalog"
        case .basinCatalog: "basin_catalog"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesR2TablePublic(Cloudflare.CloudflarePipelinesR2TablePublic)
        indirect case cloudflarePipelinesR2DataCatalogTablePublic(Cloudflare.CloudflarePipelinesR2DataCatalogTablePublic)
        case other(JSON)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case r2DataCatalog
        case basinCatalog
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result.TypeValue
        public var config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result.Config?
        public var format: Cloudflare.CloudflarePipelinesSinkFormat?
        public var schema: Cloudflare.CloudflarePipelinesConnectionSchema?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result.TypeValue,
            config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List.Result.Config? = nil,
            format: Cloudflare.CloudflarePipelinesSinkFormat? = nil,
            schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.type = type
            self.config = config
            self.format = format
            self.schema = schema
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket", "token", "table_name"]) {
                    return .cloudflarePipelinesR2DataCatalogTable(try Cloudflare.CloudflarePipelinesR2DataCatalogTable.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket", "credentials"]) {
                    return .cloudflarePipelinesR2Table(try Cloudflare.CloudflarePipelinesR2Table.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesR2Table(let value): try Cloudflare.CloudflarePipelinesR2Table.coder.json(value)
                case .cloudflarePipelinesR2DataCatalogTable(let value): try Cloudflare.CloudflarePipelinesR2DataCatalogTable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "r2": .r2
            case "r2_data_catalog": .r2DataCatalog
            case "basin_catalog": .basinCatalog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r2: "r2"
        case .r2DataCatalog: "r2_data_catalog"
        case .basinCatalog: "basin_catalog"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesR2Table(Cloudflare.CloudflarePipelinesR2Table)
        indirect case cloudflarePipelinesR2DataCatalogTable(Cloudflare.CloudflarePipelinesR2DataCatalogTable)
        case other(JSON)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case r2DataCatalog
        case basinCatalog
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket", "token", "table_name"]) {
                    return .cloudflarePipelinesR2DataCatalogTable(try Cloudflare.CloudflarePipelinesR2DataCatalogTable.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket", "credentials"]) {
                    return .cloudflarePipelinesR2Table(try Cloudflare.CloudflarePipelinesR2Table.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesR2Table(let value): try Cloudflare.CloudflarePipelinesR2Table.coder.json(value)
                case .cloudflarePipelinesR2DataCatalogTable(let value): try Cloudflare.CloudflarePipelinesR2DataCatalogTable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "r2": .r2
            case "r2_data_catalog": .r2DataCatalog
            case "basin_catalog": .basinCatalog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r2: "r2"
        case .r2DataCatalog: "r2_data_catalog"
        case .basinCatalog: "basin_catalog"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesR2Table(Cloudflare.CloudflarePipelinesR2Table)
        indirect case cloudflarePipelinesR2DataCatalogTable(Cloudflare.CloudflarePipelinesR2DataCatalogTable)
        case other(JSON)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case r2DataCatalog
        case basinCatalog
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result.TypeValue
        public var config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result.Config?
        public var format: Cloudflare.CloudflarePipelinesSinkFormat?
        public var schema: Cloudflare.CloudflarePipelinesConnectionSchema?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result.TypeValue,
            config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create.Result.Config? = nil,
            format: Cloudflare.CloudflarePipelinesSinkFormat? = nil,
            schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.type = type
            self.config = config
            self.format = format
            self.schema = schema
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cloudflarePipelinesR2TableUpdate(try Cloudflare.CloudflarePipelinesR2TableUpdate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .cloudflarePipelinesBasinCatalogTableUpdate(try Cloudflare.CloudflarePipelinesBasinCatalogTableUpdate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesR2TableUpdate(let value): try Cloudflare.CloudflarePipelinesR2TableUpdate.coder.json(value)
                case .cloudflarePipelinesBasinCatalogTableUpdate(let value): try Cloudflare.CloudflarePipelinesBasinCatalogTableUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesR2TableUpdate(Cloudflare.CloudflarePipelinesR2TableUpdate)
        indirect case cloudflarePipelinesBasinCatalogTableUpdate(Cloudflare.CloudflarePipelinesBasinCatalogTableUpdate)
        case other(JSON)
    }
}
