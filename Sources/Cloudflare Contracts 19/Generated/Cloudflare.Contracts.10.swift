public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_8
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

extension CloudflareContracts19.Accounts.EventNotifications.R2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var queues: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues { get }
            func get(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration: HTTP.Interface {}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "event_notifications/r2"
        \.bucketName
        "configuration"
        HTTP.Header.record(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2BucketConfig
        public let success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2BucketConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2BucketConfig,
            success: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get.Success {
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

extension CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts19.Accounts.EventNotifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct R2: R2.Interface, Sendable {
        public protocol Interface {
            var configuration: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration { get }
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications.R2: HTTP.Interface {}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventNotifications: EventNotifications.Interface, Sendable {
        public protocol Interface {
            var r2: CloudflareContracts19.Accounts.EventNotifications.R2 { get }
        }
    }
}

extension CloudflareContracts19.Accounts.EventNotifications: HTTP.Interface {}
