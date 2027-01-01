public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts25.Accounts.R2.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get
            func replace(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "lifecycle"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "lifecycle"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.R2LifecycleRule]?

        public init(rules: [Cloudflare.R2LifecycleRule]? = nil) {
            self.rules = rules
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2LifecycleConfig
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2LifecycleConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2LifecycleConfig, success: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: JSON
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON, success: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LocalUploads: LocalUploads.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, bucketName: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get
            func replace(
                accountId: String,
                bucketName: String,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "local-uploads"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "local-uploads"
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2LocalUploadsConfiguration
        public let success: CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2LocalUploadsConfiguration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2LocalUploadsConfiguration,
            success: CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: JSON
        public let success: CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON, success: CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
