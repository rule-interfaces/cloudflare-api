public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_9
import Coder_Macros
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

extension CloudflareContracts9.Accounts.Workers.Observability.Shared {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create
            func get(
                accountId: String,
                id: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SharedQueryGetReply
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/shared/query"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/shared/query"
        \.id
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SharedQueryGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SharedQueryGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String
        public var timeframe: Cloudflare.Timeframe
        public var chart: Bool?
        @Named("chartType")
        public var chartType: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.ChartType?
        public var compare: Bool?
        @Named("distributionScale")
        public var distributionScale: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.DistributionScale?
        public var dry: Bool?
        public var granularity: Int64?
        @Named("ignoreSeries")
        public var ignoreSeries: Bool?
        public var limit: Int64?
        public var offset: String?
        @Named("offsetBy")
        public var offsetBy: Double?
        @Named("offsetDirection")
        public var offsetDirection: String?
        public var parameters: Cloudflare.Parameters4?
        public var view: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.View?

        public init(
            queryId: String,
            timeframe: Cloudflare.Timeframe,
            chart: Bool? = nil,
            chartType: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.ChartType? = nil,
            compare: Bool? = nil,
            distributionScale: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.DistributionScale? = nil,
            dry: Bool? = nil,
            granularity: Int64? = nil,
            ignoreSeries: Bool? = nil,
            limit: Int64? = nil,
            offset: String? = nil,
            offsetBy: Double? = nil,
            offsetDirection: String? = nil,
            parameters: Cloudflare.Parameters4? = nil,
            view: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.View? = nil
        ) {
            self.queryId = queryId
            self.timeframe = timeframe
            self.chart = chart
            self.chartType = chartType
            self.compare = compare
            self.distributionScale = distributionScale
            self.dry = dry
            self.granularity = granularity
            self.ignoreSeries = ignoreSeries
            self.limit = limit
            self.offset = offset
            self.offsetBy = offsetBy
            self.offsetDirection = offsetDirection
            self.parameters = parameters
            self.view = view
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var view: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery.View?

        public init(view: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery.View? = nil) {
            self.view = view
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.Result18
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.Result18) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: Cloudflare.Result18,
            success: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeseries_and_aggregate": .timeseriesAndAggregate
            case "timeseries": .timeseries
            case "aggregate": .aggregate
            case "distribution": .distribution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeseriesAndAggregate: "timeseries_and_aggregate"
        case .timeseries: "timeseries"
        case .aggregate: "aggregate"
        case .distribution: "distribution"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.DistributionScale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "linear": .linear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .linear: "linear"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.View {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "traces": .traces
            case "trace-summaries": .traceSummaries
            case "events": .events
            case "calculations": .calculations
            case "invocations": .invocations
            case "requests": .requests
            case "agents": .agents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .traces: "traces"
        case .traceSummaries: "trace-summaries"
        case .events: "events"
        case .calculations: "calculations"
        case .invocations: "invocations"
        case .requests: "requests"
        case .agents: "agents"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseriesAndAggregate
        case timeseries
        case aggregate
        case distribution
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create {
    public enum DistributionScale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case linear
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create {
    public enum View: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traces
        case traceSummaries
        case events
        case calculations
        case invocations
        case requests
        case agents
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case events
        case invocations
        case calculations
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shared: Shared.Interface, Sendable {
        public protocol Interface {
            var query: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Shared: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/telemetry/keys"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var datasets: [String]?
        public var filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters]?
        public var from: Int64?
        @Named("keyNeedle")
        public var keyNeedle: Cloudflare.Needle?
        public var limit: Int64?
        public var needle: Cloudflare.Needle?
        public var to: Int64?

        public init(
            datasets: [String]? = nil,
            filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters]? = nil,
            from: Int64? = nil,
            keyNeedle: Cloudflare.Needle? = nil,
            limit: Int64? = nil,
            needle: Cloudflare.Needle? = nil,
            to: Int64? = nil
        ) {
            self.datasets = datasets
            self.filters = filters
            self.from = from
            self.keyNeedle = keyNeedle
            self.limit = limit
            self.needle = needle
            self.to = to
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result],
            success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.FilterCombination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            case "AND": .and2
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .and2: "AND"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "filter": .filter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .filter: "filter"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.Value {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case filter
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("filterCombination")
        public var filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.FilterCombination?
        public var filters: [Cloudflare.WorkersObservabilityFilterNode]?
        public var kind: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.Kind?
        public var key: String?
        public var operation: String?
        public var type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.TypeValue?
        public var value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.Value?

        public init(
            filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.FilterCombination? = nil,
            filters: [Cloudflare.WorkersObservabilityFilterNode]? = nil,
            kind: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.Kind? = nil,
            key: String? = nil,
            operation: String? = nil,
            type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.TypeValue? = nil,
            value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters.Value? = nil
        ) {
            self.filterCombination = filterCombination
            self.filters = filters
            self.kind = kind
            self.key = key
            self.operation = operation
            self.type = type
            self.value = value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case number
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("lastSeenAt")
        public var lastSeenAt: Double
        public var type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result.TypeValue

        public init(key: String, lastSeenAt: Double, type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create.Result.TypeValue) {
            self.key = key
            self.lastSeenAt = lastSeenAt
            self.type = type
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
