public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones.Logs.Control.Retention {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flag: Flag.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolRetentionFlagResponseSingle
            func create(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolRetentionFlagResponseSingle
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Control.Retention.Flag: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/control/retention/flag"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogcontrolRetentionFlagResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogcontrolRetentionFlagResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logs/control/retention/flag"
        HTTP.Body.json(CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogcontrolRetentionFlagResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogcontrolRetentionFlagResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Control.Retention.Flag {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var flag: Bool?

        public init(flag: Bool? = nil) {
            self.flag = flag
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Control {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retention: Retention.Interface, Sendable {
        public protocol Interface {
            var flag: CloudflareContracts39.Zones.Logs.Control.Retention.Flag { get }
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Control.Retention: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Control: Control.Interface, Sendable {
        public protocol Interface {
            var retention: CloudflareContracts39.Zones.Logs.Control.Retention { get }
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Control: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Available: Available.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexAvailableDestinationListResponse
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Available: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Available.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/explorer/datasets/available"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexAvailableDestinationListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexAvailableDestinationListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var available: CloudflareContracts39.Zones.Logs.Explorer.Datasets.Available { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetSummaryListResponse
            func create(zoneId: String, _ request: CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func get(zoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func replace(
                zoneId: String,
                datasetId: String,
                _ request: CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func delete(zoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/explorer/datasets"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetSummaryListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetSummaryListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logs/explorer/datasets"
        HTTP.Body.json(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/logs/explorer/datasets/available")
        "client/v4/zones"
        \.zoneId
        "logs/explorer/datasets"
        \.datasetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "logs/explorer/datasets"
        \.datasetId
        HTTP.Body.json(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "logs/explorer/datasets"
        \.datasetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dataset: String
        public var fields: [Cloudflare.LexLogField]?
        public var filter: String?
        public var filterAttackTraffic: Bool?

        public init(dataset: String, fields: [Cloudflare.LexLogField]? = nil, filter: String? = nil, filterAttackTraffic: Bool? = nil) {
            self.dataset = dataset
            self.fields = fields
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var deletionProtection: Bool?
        public var fields: [Cloudflare.LexLogField]?
        public var filter: String?
        public var filterAttackTraffic: Bool?

        public init(enabled: Bool, deletionProtection: Bool? = nil, fields: [Cloudflare.LexLogField]? = nil, filter: String? = nil, filterAttackTraffic: Bool? = nil) {
            self.enabled = enabled
            self.deletionProtection = deletionProtection
            self.fields = fields
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse
            func create(zoneId: String, _ request: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Query.Sql: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/explorer/query/sql"
        HTTP.Query.form(CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexQueryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexQueryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logs/explorer/query/sql"
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexQueryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexQueryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Query.Sql {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var sql: CloudflareContracts39.Zones.Logs.Explorer.Query.Sql { get }
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer.Query: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explorer: Explorer.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts39.Zones.Logs.Explorer.Datasets { get }
            var query: CloudflareContracts39.Zones.Logs.Explorer.Query { get }
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Explorer: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rayids: Rayids.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, rayId: String, _ query: CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.LogshareLogsResponseJsonLines
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Rayids: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Rayids.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/rayids"
        \.rayId
        HTTP.Query.form(CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery.self)
    }
}

extension CloudflareContracts39.Zones.Logs.Rayids {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Logs.Rayids.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var timestamps: CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery.Timestamps?

        public init(fields: String? = nil, timestamps: CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery.Timestamps? = nil) {
            self.fields = fields
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery.Timestamps {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery {
    public enum Timestamps: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unix
        case unixnano
        case rfc3339
    }
}
