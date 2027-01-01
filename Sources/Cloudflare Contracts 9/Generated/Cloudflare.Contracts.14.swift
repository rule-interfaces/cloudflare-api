public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Heartbeat: Heartbeat.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/telemetry/live-tail/heartbeat"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("scriptId")
        public var scriptId: String?

        public init(scriptId: String? = nil) {
            self.scriptId = scriptId
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: JSON
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: JSON,
            success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveTail: LiveTail.Interface, Sendable {
        public protocol Interface {
            var heartbeat: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/telemetry/live-tail"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("filterCombination")
        public var filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.FilterCombination?
        public var filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters]?
        @Named("scriptId")
        public var scriptId: String?

        public init(
            filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.FilterCombination? = nil,
            filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters]? = nil,
            scriptId: String? = nil
        ) {
            self.filterCombination = filterCombination
            self.filters = filters
            self.scriptId = scriptId
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.FilterCombination {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.FilterCombination {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.Kind {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.TypeValue {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.Value {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case filter
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("filterCombination")
        public var filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.FilterCombination?
        public var filters: [Cloudflare.WorkersObservabilityFilterNode]?
        public var kind: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.Kind?
        public var key: String?
        public var operation: String?
        public var type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.TypeValue?
        public var value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.Value?

        public init(
            filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.FilterCombination? = nil,
            filters: [Cloudflare.WorkersObservabilityFilterNode]? = nil,
            kind: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.Kind? = nil,
            key: String? = nil,
            operation: String? = nil,
            type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.TypeValue? = nil,
            value: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters.Value? = nil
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("wsUrl")
        public var wsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(wsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.wsUrl = wsUrl
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
