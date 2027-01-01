public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                queueId: String,
                _ headers: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get
            func replace(
                accountId: String,
                bucketName: String,
                queueId: String,
                _ headers: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders,
                _ request: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace
            func delete(
                accountId: String,
                bucketName: String,
                queueId: String,
                _ headers: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders,
                _ request: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.Delete
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues: HTTP.Interface {}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "event_notifications/r2"
        \.bucketName
        "configuration/queues"
        \.queueId
        HTTP.Header.record(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "event_notifications/r2"
        \.bucketName
        "configuration/queues"
        \.queueId
        HTTP.Header.record(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "event_notifications/r2"
        \.bucketName
        "configuration/queues"
        \.queueId
        HTTP.Header.record(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.self)
        HTTP.Body.json(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.R2Rule]

        public init(rules: [Cloudflare.R2Rule]) {
            self.rules = rules
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("ruleIds")
        public var ruleIds: [String]?

        public init(ruleIds: [String]? = nil) {
            self.ruleIds = ruleIds
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2QueuesConfig
        public let success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2QueuesConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2QueuesConfig,
            success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: JSON
        public let success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON, success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: JSON
        public let success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON, success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get.Success {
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

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace.Success {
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

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete.Success {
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

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
