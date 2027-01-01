public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts5.Accounts.Dlp.Patterns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/patterns/validate"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var regex: String
        public var maxMatchBytes: Int32?

        public init(regex: String, maxMatchBytes: Int32? = nil) {
            self.regex = regex
            self.maxMatchBytes = maxMatchBytes
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create.Success
        public var result: Cloudflare.DlpRegexValidationResult?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpRegexValidationResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create.Success,
            result: Cloudflare.DlpRegexValidationResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Patterns: Patterns.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts5.Accounts.Dlp.Patterns.Validate { get }
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Patterns: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayloadLog: PayloadLog.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get
            func replace(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/payload_log"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/payload_log"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var maskingLevel: CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace.MaskingLevel?
        public var publicKey: String?

        public init(maskingLevel: CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace.MaskingLevel? = nil, publicKey: String? = nil) {
            self.maskingLevel = maskingLevel
            self.publicKey = publicKey
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get.Success
        public var result: Cloudflare.DlpPayloadLogSetting?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpPayloadLogSetting? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get.Success, result: Cloudflare.DlpPayloadLogSetting?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace.Success
        public var result: Cloudflare.DlpPayloadLogSetting?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpPayloadLogSetting? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace.Success,
            result: Cloudflare.DlpPayloadLogSetting?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace.MaskingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "clear": .clear
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .clear: "clear"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace {
    public enum MaskingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case clear
        case `default`
        case other(String)
    }
}

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
