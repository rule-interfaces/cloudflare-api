public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_8
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts45.Rulesets.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByTag: ByTag.Interface, Sendable {
        public protocol Interface {
            func get(
                accountOrZone: String,
                accountOrZoneId: String,
                rulesetId: String,
                rulesetVersion: String,
                ruleTag: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get
        }
    }
}

extension CloudflareContracts45.Rulesets.Versions.ByTag: HTTP.Interface {}

extension CloudflareContracts45.Rulesets.Versions.ByTag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/rulesets/{}/versions/{}/by_tag/{}", "client/v4/zones/{}/rulesets/{}/versions/{}/by_tag/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "rulesets"
        \.rulesetId
        "versions"
        \.rulesetVersion
        "by_tag"
        \.ruleTag
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Rulesets.Versions.ByTag {
    public enum Reply {}
}

extension CloudflareContracts45.Rulesets.Versions.ByTag.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Result
        public let success: CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Result,
            success: CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get.Success {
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

extension CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts45.Rulesets.Versions.ByTag.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
