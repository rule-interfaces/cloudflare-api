public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.SharedQueryGetReply
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/telemetry/query"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SharedQueryGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SharedQueryGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String
        public var timeframe: Cloudflare.Timeframe
        public var chart: Bool?
        @Named("chartType")
        public var chartType: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.ChartType?
        public var compare: Bool?
        @Named("distributionScale")
        public var distributionScale: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.DistributionScale?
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
        public var view: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.View?

        public init(
            queryId: String,
            timeframe: Cloudflare.Timeframe,
            chart: Bool? = nil,
            chartType: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.ChartType? = nil,
            compare: Bool? = nil,
            distributionScale: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.DistributionScale? = nil,
            dry: Bool? = nil,
            granularity: Int64? = nil,
            ignoreSeries: Bool? = nil,
            limit: Int64? = nil,
            offset: String? = nil,
            offsetBy: Double? = nil,
            offsetDirection: String? = nil,
            parameters: Cloudflare.Parameters4? = nil,
            view: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.View? = nil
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.ChartType {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.DistributionScale {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.View {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseriesAndAggregate
        case timeseries
        case aggregate
        case distribution
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create {
    public enum DistributionScale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case linear
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/telemetry/values"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var datasets: [String]
        public var key: String
        public var timeframe: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Timeframe
        public var type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.TypeValue
        public var filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters]?
        public var limit: Int64?
        public var needle: Cloudflare.Needle?

        public init(
            datasets: [String],
            key: String,
            timeframe: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Timeframe,
            type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.TypeValue,
            filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters]? = nil,
            limit: Int64? = nil,
            needle: Cloudflare.Needle? = nil
        ) {
            self.datasets = datasets
            self.key = key
            self.timeframe = timeframe
            self.type = type
            self.filters = filters
            self.limit = limit
            self.needle = needle
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result],
            success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.FilterCombination {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.Kind {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.TypeValue {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.Value {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case filter
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.TypeValue {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("filterCombination")
        public var filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.FilterCombination?
        public var filters: [Cloudflare.WorkersObservabilityFilterNode]?
        public var kind: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.Kind?
        public var key: String?
        public var operation: String?
        public var type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.TypeValue?
        public var value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.Value?

        public init(
            filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.FilterCombination? = nil,
            filters: [Cloudflare.WorkersObservabilityFilterNode]? = nil,
            kind: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.Kind? = nil,
            key: String? = nil,
            operation: String? = nil,
            type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.TypeValue? = nil,
            value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters.Value? = nil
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeframe: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var to: Int64

        public init(from: Int64, to: Int64) {
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case number
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result.TypeValue {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result.Value {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case number
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var dataset: String
        public var key: String
        public var type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result.TypeValue
        public var value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result.Value

        public init(
            dataset: String,
            key: String,
            type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result.TypeValue,
            value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create.Result.Value
        ) {
            self.dataset = dataset
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
