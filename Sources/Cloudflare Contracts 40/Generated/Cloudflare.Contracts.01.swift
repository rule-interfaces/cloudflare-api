public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, rulesetPhase: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List
            func get(zoneId: String, rulesetPhase: String, rulesetVersion: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions: HTTP.Interface {}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint/versions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint/versions"
        \.rulesetVersion
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: [CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result]
        public let success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success
        public var resultInfo: Cloudflare.RulesetsResultInfo?

        public init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: [CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result],
            resultInfo: Cloudflare.RulesetsResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: [CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result],
            success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success,
            resultInfo: Cloudflare.RulesetsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result
        public let success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result,
            success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "custom": .custom
            case "root": .root
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .custom: "custom"
        case .root: "root"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success {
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

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind
        public var phase: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind,
            phase: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase,
            description: String? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.version = version
            self.kind = kind
            self.phase = phase
            self.description = description
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result {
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

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success {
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

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entrypoint: Entrypoint.Interface, Sendable {
        public protocol Interface {
            var versions: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions { get }
            func get(zoneId: String, rulesetPhase: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get
            func replace(
                zoneId: String,
                rulesetPhase: String,
                _ query: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request.ReplaceQuery,
                _ request: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint: HTTP.Interface {}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint"
        HTTP.Query.form(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request.ReplaceQuery.self)
        HTTP.Body.json(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint {
    public enum Request {}
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var description: String?
        public var name: String?
        public var rules: [Cloudflare.RulesetsRequestRule]?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            description: String? = nil,
            name: String? = nil,
            rules: [Cloudflare.RulesetsRequestRule]? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.version = version
            self.description = description
            self.name = name
            self.rules = rules
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Result
        public let success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Result,
            success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result
        public let success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result,
            success: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Result {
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

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get.Success {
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

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "custom": .custom
            case "root": .root
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .custom: "custom"
        case .root: "root"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "version", "last_updated", "name", "kind", "phase", "rules"]) {
                    return .rulesetsRuleset(try CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsRuleset(let value): try CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.Kind
        public var phase: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.Phase
        public var rules: [Cloudflare.RulesetsResponseRule]
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.Kind,
            phase: CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset.Phase,
            rules: [Cloudflare.RulesetsResponseRule],
            description: String? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.version = version
            self.kind = kind
            self.phase = phase
            self.rules = rules
            self.description = description
        }
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Success {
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

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsRuleset(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace.Result.RulesetsRuleset)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
