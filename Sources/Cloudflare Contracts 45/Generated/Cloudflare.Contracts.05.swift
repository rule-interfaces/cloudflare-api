public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts45.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ownership: Ownership.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts45.Logpush.Ownership.Validate { get }
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logpush.Ownership.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushGetOwnershipResponse
        }
    }
}

extension CloudflareContracts45.Logpush.Ownership: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Ownership.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/ownership", "client/v4/zones/{}/logpush/ownership")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/ownership"
        HTTP.Body.json(CloudflareContracts45.Logpush.Ownership.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushGetOwnershipResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushGetOwnershipResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Ownership {
    public enum Request {}
}

extension CloudflareContracts45.Logpush.Ownership.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts45.Logpush.Ownership.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exists: Exists.Interface, Sendable {
        public protocol Interface {
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logpush.Validate.Destination.Exists.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushDestinationExistsResponse
        }
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination.Exists: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Validate.Destination.Exists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/validate/destination/exists", "client/v4/zones/{}/logpush/validate/destination/exists")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/validate/destination/exists"
        HTTP.Body.json(CloudflareContracts45.Logpush.Validate.Destination.Exists.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushDestinationExistsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushDestinationExistsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination.Exists {
    public enum Request {}
}

extension CloudflareContracts45.Logpush.Validate.Destination.Exists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination.Exists.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts45.Logpush.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            var exists: CloudflareContracts45.Logpush.Validate.Destination.Exists { get }
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logpush.Validate.Destination.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse
        }
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Validate.Destination.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/validate/destination", "client/v4/zones/{}/logpush/validate/destination")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/validate/destination"
        HTTP.Body.json(CloudflareContracts45.Logpush.Validate.Destination.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination {
    public enum Request {}
}

extension CloudflareContracts45.Logpush.Validate.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts45.Logpush.Validate.Destination.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts45.Logpush.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logpush.Validate.Origin.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse
        }
    }
}

extension CloudflareContracts45.Logpush.Validate.Origin: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Validate.Origin.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/validate/origin", "client/v4/zones/{}/logpush/validate/origin")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/validate/origin"
        HTTP.Body.json(CloudflareContracts45.Logpush.Validate.Origin.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Validate.Origin {
    public enum Request {}
}

extension CloudflareContracts45.Logpush.Validate.Origin.Request {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var logpullOptions: String?

        public init(logpullOptions: String? = nil) {
            self.logpullOptions = logpullOptions
        }
    }
}

extension CloudflareContracts45.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            var destination: CloudflareContracts45.Logpush.Validate.Destination { get }
            var origin: CloudflareContracts45.Logpush.Validate.Origin { get }
        }
    }
}

extension CloudflareContracts45.Logpush.Validate: HTTP.Interface {}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logpush: Logpush.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts45.Logpush.Datasets { get }
            var jobs: CloudflareContracts45.Logpush.Jobs { get }
            var ownership: CloudflareContracts45.Logpush.Ownership { get }
            var validate: CloudflareContracts45.Logpush.Validate { get }
        }
    }
}

extension CloudflareContracts45.Logpush: HTTP.Interface {}

extension CloudflareContracts45.Logs.Explorer.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Available: Available.Interface, Sendable {
        public protocol Interface {
            func list(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexAvailableDestinationListResponse
        }
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Available: HTTP.Interface {}

extension CloudflareContracts45.Logs.Explorer.Datasets.Available.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/logs/explorer/datasets/available",
            "client/v4/accounts/{}/logs/explorer/datasets/{}",
            "client/v4/zones/{}/logs/explorer/datasets/available",
            "client/v4/zones/{}/logs/explorer/datasets/{}"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/datasets/available"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexAvailableDestinationListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexAvailableDestinationListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var available: CloudflareContracts45.Logs.Explorer.Datasets.Available { get }
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.Logs.Explorer.Datasets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetSummaryListResponse
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logs.Explorer.Datasets.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func get(accountOrZone: String, accountOrZoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                datasetId: String,
                _ request: CloudflareContracts45.Logs.Explorer.Datasets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func delete(accountOrZone: String, accountOrZoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
        }
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets: HTTP.Interface {}

extension CloudflareContracts45.Logs.Explorer.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/datasets", "client/v4/zones/{}/logs/explorer/datasets")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/datasets"
        HTTP.Query.form(CloudflareContracts45.Logs.Explorer.Datasets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetSummaryListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetSummaryListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/datasets", "client/v4/zones/{}/logs/explorer/datasets")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/datasets"
        HTTP.Body.json(CloudflareContracts45.Logs.Explorer.Datasets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/logs/explorer/datasets/available",
            "client/v4/accounts/{}/logs/explorer/datasets/{}",
            "client/v4/zones/{}/logs/explorer/datasets/available",
            "client/v4/zones/{}/logs/explorer/datasets/{}",
            "client/v4/{}/{}/logs/explorer/datasets/available"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/datasets"
        \.datasetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/datasets/{}", "client/v4/zones/{}/logs/explorer/datasets/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/datasets"
        \.datasetId
        HTTP.Body.json(CloudflareContracts45.Logs.Explorer.Datasets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/datasets/{}", "client/v4/zones/{}/logs/explorer/datasets/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/datasets"
        \.datasetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets {
    public enum Request {}
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeZones: Bool?

        public init(includeZones: Bool? = nil) {
            self.includeZones = includeZones
        }
    }
}

extension CloudflareContracts45.Logs.Explorer.Datasets.Request {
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

extension CloudflareContracts45.Logs.Explorer.Datasets.Request {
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

extension CloudflareContracts45.Logs.Explorer.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.Logs.Explorer.Query.Sql.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse
            func create(accountOrZone: String, accountOrZoneId: String, _ request: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse
        }
    }
}

extension CloudflareContracts45.Logs.Explorer.Query.Sql: HTTP.Interface {}

extension CloudflareContracts45.Logs.Explorer.Query.Sql.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/query/sql", "client/v4/zones/{}/logs/explorer/query/sql")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/query/sql"
        HTTP.Query.form(CloudflareContracts45.Logs.Explorer.Query.Sql.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexQueryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexQueryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Query.Sql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/query/sql", "client/v4/zones/{}/logs/explorer/query/sql")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logs/explorer/query/sql"
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexQueryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexQueryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logs.Explorer.Query.Sql {
    public enum Request {}
}

extension CloudflareContracts45.Logs.Explorer.Query.Sql.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension CloudflareContracts45.Logs.Explorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var sql: CloudflareContracts45.Logs.Explorer.Query.Sql { get }
        }
    }
}

extension CloudflareContracts45.Logs.Explorer.Query: HTTP.Interface {}

extension CloudflareContracts45.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explorer: Explorer.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts45.Logs.Explorer.Datasets { get }
            var query: CloudflareContracts45.Logs.Explorer.Query { get }
        }
    }
}

extension CloudflareContracts45.Logs.Explorer: HTTP.Interface {}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var explorer: CloudflareContracts45.Logs.Explorer { get }
        }
    }
}

extension CloudflareContracts45.Logs: HTTP.Interface {}

extension CloudflareContracts45.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.Media.Usage.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse
        }
    }
}

extension CloudflareContracts45.Media.Usage: HTTP.Interface {}

extension CloudflareContracts45.Media.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/media/usage", "client/v4/accounts/{}/media/{}", "client/v4/zones/{}/media/usage")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "media/usage"
        HTTP.Query.form(CloudflareContracts45.Media.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.UsageAnalyticsStreamUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.UsageAnalyticsStreamUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Media.Usage {
    public enum Request {}
}

extension CloudflareContracts45.Media.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeDelta: CloudflareContracts45.Media.Usage.Request.ListQuery.TimeDelta?
        public var limit: Int64?
        public var filters: String?

        public init(
            metrics: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDelta: CloudflareContracts45.Media.Usage.Request.ListQuery.TimeDelta? = nil,
            limit: Int64? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
            self.limit = limit
            self.filters = filters
        }
    }
}

extension CloudflareContracts45.Media.Usage.Request.ListQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts45.Media.Usage.Request.ListQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case quarter
        case year
    }
}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts45.Media.Usage { get }
        }
    }
}

extension CloudflareContracts45.Media: HTTP.Interface {}
