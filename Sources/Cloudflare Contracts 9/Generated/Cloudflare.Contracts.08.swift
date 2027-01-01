public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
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

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create
            func get(accountId: String, slug: String) async throws(Cloudflare.Failure) -> Cloudflare.DestinationGetReply
            func update(
                accountId: String,
                slug: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DestinationGetReply
            func delete(accountId: String, slug: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/destinations"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/destinations"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/destinations"
        \.slug
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DestinationGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DestinationGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/observability/destinations"
        \.slug
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DestinationGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DestinationGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/observability/destinations"
        \.slug
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("perPage")
        public var perPage: Int64?
        public var order: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.Order?
        @Named("orderBy")
        public var orderBy: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.OrderBy?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.Order? = nil,
            orderBy: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.OrderBy? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.orderBy = orderBy
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration
        public var enabled: Bool
        public var name: String
        @Named("skipPreflightCheck")
        public var skipPreflightCheck: Bool?

        public init(configuration: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration, enabled: Bool, name: String, skipPreflightCheck: Bool? = nil) {
            self.configuration = configuration
            self.enabled = enabled
            self.name = name
            self.skipPreflightCheck = skipPreflightCheck
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var configuration: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration?

        public init(enabled: Bool, configuration: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration? = nil) {
            self.enabled = enabled
            self.configuration = configuration
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.Result44]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [Cloudflare.Result44]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.Result44],
            success: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages5]
        public var result: Cloudflare.Result44
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages5], result: Cloudflare.Result44) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages5],
            result: Cloudflare.Result44,
            success: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete.Success
        public var result: Cloudflare.Result44?

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.Result44? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            success: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete.Success,
            result: Cloudflare.Result44?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.LogpushDataset {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("opentelemetry-traces")].contains(json) { return .opentelemetryTraces(try String.coder.parse(json: json)) }
                if json.isString && [.string("opentelemetry-logs")].contains(json) { return .opentelemetryLogs(try String.coder.parse(json: json)) }
                if json.isString && [.string("opentelemetry-metrics")].contains(json) { return .opentelemetryMetrics(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .opentelemetryTraces(let value): try String.coder.json(value)
                case .opentelemetryLogs(let value): try String.coder.json(value)
                case .opentelemetryMetrics(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration {
    public enum LogpushDataset: Hashable, Sendable, JSON.Coded {
        indirect case opentelemetryTraces(String)
        indirect case opentelemetryLogs(String)
        indirect case opentelemetryMetrics(String)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logpush
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]
        @Named("logpushDataset")
        public var logpushDataset: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.LogpushDataset
        public let type: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.TypeValue
        public var url: String

        public init(headers: [String: String], logpushDataset: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.LogpushDataset, url: String) {
            self.headers = headers
            self.logpushDataset = logpushDataset
            self.url = url
            self.type = .logpush
        }

        private init(
            headers: [String: String],
            logpushDataset: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.LogpushDataset,
            type: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration.TypeValue,
            url: String
        ) {
            self.headers = headers
            self.logpushDataset = logpushDataset
            self.type = type
            self.url = url
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logpush
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String?]
        public let type: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration.TypeValue
        public var url: String
        @Named("replaceHeaders")
        public var replaceHeaders: Bool?

        public init(headers: [String: String?], url: String, replaceHeaders: Bool? = nil) {
            self.headers = headers
            self.url = url
            self.replaceHeaders = replaceHeaders
            self.type = .logpush
        }

        private init(headers: [String: String?], type: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration.TypeValue, url: String, replaceHeaders: Bool?) {
            self.headers = headers
            self.type = type
            self.url = url
            self.replaceHeaders = replaceHeaders
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
