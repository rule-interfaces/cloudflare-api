public import Async_Sequence
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts13.Accounts.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var dataSecurity: CloudflareContracts13.Accounts.Analytics.Query.DataSecurity { get }
            func summary(
                accountId: String,
                dataset: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Query.Request.Summary
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtSummaryResponse
            func timeseries(
                accountId: String,
                dataset: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Query.Request.Timeseries
            ) async throws(Cloudflare.Failure) -> Cloudflare.ArtTimeseriesResponse
            func topN(accountId: String, dataset: String, _ request: CloudflareContracts13.Accounts.Analytics.Query.Request.TopN) async throws(Cloudflare.Failure) -> Cloudflare.ArtTopNResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Query.Summary: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/query"
        \.dataset
        "summary"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Query.Request.Summary.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtSummaryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtSummaryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.Timeseries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/query"
        \.dataset
        "timeseries"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Query.Request.Timeseries.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtTimeseriesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtTimeseriesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.TopN: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/query"
        \.dataset
        "top-n"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Query.Request.TopN.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArtTopNResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArtTopNResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Analytics.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.ArtFilter]
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("groupBy")
        public var groupBy: [String]
        public var stats: [String]
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(filters: [Cloudflare.ArtFilter], from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, groupBy: [String], stats: [String], to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.filters = filters
            self.from = from
            self.groupBy = groupBy
            self.stats = stats
            self.to = to
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeseries: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.ArtFilter]
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("groupBy")
        public var groupBy: [String]
        public var stats: [String]
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resolution: String

        public init(
            filters: [Cloudflare.ArtFilter],
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            groupBy: [String],
            stats: [String],
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resolution: String
        ) {
            self.filters = filters
            self.from = from
            self.groupBy = groupBy
            self.stats = stats
            self.to = to
            self.resolution = resolution
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopN: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.ArtFilter]
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("groupBy")
        public var groupBy: [String]
        public var stats: [String]
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var n: Int64
        @Named("orderBy")
        public var orderBy: String

        public init(
            filters: [Cloudflare.ArtFilter],
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            groupBy: [String],
            stats: [String],
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            n: Int64,
            orderBy: String
        ) {
            self.filters = filters
            self.from = from
            self.groupBy = groupBy
            self.stats = stats
            self.to = to
            self.n = n
            self.orderBy = orderBy
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Introspection: Introspection.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AnalyticsSqlIntrospectionResponse
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Introspection: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "analytics/sql/introspection"
        HTTP.Query.form(CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Request.GetQuery.self)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Introspection {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeColumns: Bool?
        public var includeCustomAttributes: Bool?
        public var includeAttributes: Bool?
        public var includeWae: Bool?
        public var includeLex: Bool?
        public var datasetName: String?

        public init(includeColumns: Bool? = nil, includeCustomAttributes: Bool? = nil, includeAttributes: Bool? = nil, includeWae: Bool? = nil, includeLex: Bool? = nil, datasetName: String? = nil) {
            self.includeColumns = includeColumns
            self.includeCustomAttributes = includeCustomAttributes
            self.includeAttributes = includeAttributes
            self.includeWae = includeWae
            self.includeLex = includeLex
            self.datasetName = datasetName
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            var introspection: CloudflareContracts13.Accounts.Analytics.Sql.Introspection { get }
            func getStream(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.Analytics.Sql.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func get(
                accountId: String,
                _ query: CloudflareContracts13.Accounts.Analytics.Sql.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Analytics.Sql.Reply.Get
            func createStream(
                accountId: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func create(
                accountId: String,
                _ request: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Analytics.Sql.Reply.Create
            func createTextStream(accountId: String, _ request: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func createText(accountId: String, _ request: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Analytics.Sql.Reply.CreateText
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Analytics.Sql.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "analytics/sql"
        HTTP.Query.form(CloudflareContracts13.Accounts.Analytics.Sql.Request.GetQuery.self)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.GetStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "analytics/sql"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(CloudflareContracts13.Accounts.Analytics.Sql.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/sql"
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.self)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.CreateStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/sql"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.json(CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.CreateText: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/sql"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/plain"))
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.CreateTextStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "analytics/sql"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/plain"))
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension CloudflareContracts13.Accounts.Analytics.Sql {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var params: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params?
        public var scope: Cloudflare.AnalyticsSqlSqlQueryScope?
        public var timeRange: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.TimeRange?

        public init(
            query: String,
            params: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params? = nil,
            scope: Cloudflare.AnalyticsSqlSqlQueryScope? = nil,
            timeRange: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.TimeRange? = nil
        ) {
            self.query = query
            self.params = params
            self.scope = scope
            self.timeRange = timeRange
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case analyticsSqlSqlQueryResponse(Cloudflare.AnalyticsSqlSqlQueryResponse)
        indirect case analyticsSqlClickHouseJsonQueryResponse(Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse)
        indirect case analyticsSqlLogExplorerQueryResponse(Cloudflare.AnalyticsSqlLogExplorerQueryResponse)
        case other(JSON)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case analyticsSqlSqlQueryResponse(Cloudflare.AnalyticsSqlSqlQueryResponse)
        indirect case analyticsSqlClickHouseJsonQueryResponse(Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse)
        indirect case analyticsSqlLogExplorerQueryResponse(Cloudflare.AnalyticsSqlLogExplorerQueryResponse)
        case other(JSON)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Reply {
    public enum CreateText: Hashable, Sendable, JSON.Coded {
        indirect case analyticsSqlSqlQueryResponse(Cloudflare.AnalyticsSqlSqlQueryResponse)
        indirect case analyticsSqlClickHouseJsonQueryResponse(Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse)
        indirect case analyticsSqlLogExplorerQueryResponse(Cloudflare.AnalyticsSqlLogExplorerQueryResponse)
        case other(JSON)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Reply.Get {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["meta", "data", "rows", "rows_before_limit_at_least", "statistics"]) {
                    return .analyticsSqlClickHouseJsonQueryResponse(try Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["data", "rows", "statistics"]) { return .analyticsSqlSqlQueryResponse(try Cloudflare.AnalyticsSqlSqlQueryResponse.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["data", "rows"]) {
                    return .analyticsSqlLogExplorerQueryResponse(try Cloudflare.AnalyticsSqlLogExplorerQueryResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analyticsSqlSqlQueryResponse(let value): try Cloudflare.AnalyticsSqlSqlQueryResponse.coder.json(value)
                case .analyticsSqlClickHouseJsonQueryResponse(let value): try Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.coder.json(value)
                case .analyticsSqlLogExplorerQueryResponse(let value): try Cloudflare.AnalyticsSqlLogExplorerQueryResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params.List.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request.Create {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case list([CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params.List])
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var start: String
        public var end: String?

        public init(start: String, end: String? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Reply.Create {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["meta", "data", "rows", "rows_before_limit_at_least", "statistics"]) {
                    return .analyticsSqlClickHouseJsonQueryResponse(try Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["data", "rows", "statistics"]) { return .analyticsSqlSqlQueryResponse(try Cloudflare.AnalyticsSqlSqlQueryResponse.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["data", "rows"]) {
                    return .analyticsSqlLogExplorerQueryResponse(try Cloudflare.AnalyticsSqlLogExplorerQueryResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analyticsSqlSqlQueryResponse(let value): try Cloudflare.AnalyticsSqlSqlQueryResponse.coder.json(value)
                case .analyticsSqlClickHouseJsonQueryResponse(let value): try Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.coder.json(value)
                case .analyticsSqlLogExplorerQueryResponse(let value): try Cloudflare.AnalyticsSqlLogExplorerQueryResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts13.Accounts.Analytics.Sql.Reply.CreateText {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["meta", "data", "rows", "rows_before_limit_at_least", "statistics"]) {
                    return .analyticsSqlClickHouseJsonQueryResponse(try Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["data", "rows", "statistics"]) { return .analyticsSqlSqlQueryResponse(try Cloudflare.AnalyticsSqlSqlQueryResponse.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["data", "rows"]) {
                    return .analyticsSqlLogExplorerQueryResponse(try Cloudflare.AnalyticsSqlLogExplorerQueryResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analyticsSqlSqlQueryResponse(let value): try Cloudflare.AnalyticsSqlSqlQueryResponse.coder.json(value)
                case .analyticsSqlClickHouseJsonQueryResponse(let value): try Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.coder.json(value)
                case .analyticsSqlLogExplorerQueryResponse(let value): try Cloudflare.AnalyticsSqlLogExplorerQueryResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
