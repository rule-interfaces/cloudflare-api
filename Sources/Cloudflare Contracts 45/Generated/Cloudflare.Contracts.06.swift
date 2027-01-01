public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monetization: Monetization.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationEligibilityResponse
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Monetization.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse
        }
    }
}

extension CloudflareContracts45.Monetization: HTTP.Interface {}

extension CloudflareContracts45.Monetization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/monetization",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}",
            "client/v4/zones/{}/monetization"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "monetization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationEligibilityResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationEligibilityResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Monetization.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/monetization", "client/v4/zones/{}/monetization")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "monetization"
        HTTP.Body.json(CloudflareContracts45.Monetization.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Monetization {
    public enum Request {}
}

extension CloudflareContracts45.Monetization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("acceptedTermsOfService")
        public let acceptedTermsOfService: CloudflareContracts45.Monetization.Request.Create.AcceptedTermsOfService

        public init() {
            self.acceptedTermsOfService = .`true`
        }

        private init(acceptedTermsOfService: CloudflareContracts45.Monetization.Request.Create.AcceptedTermsOfService) {
            self.acceptedTermsOfService = acceptedTermsOfService
        }
    }
}

extension CloudflareContracts45.Monetization.Request.Create.AcceptedTermsOfService {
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

extension CloudflareContracts45.Monetization.Request.Create {
    public enum AcceptedTermsOfService: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(accountOrZone: String, accountOrZoneId: String, rulesetPhase: String) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List
            func get(
                accountOrZone: String,
                accountOrZoneId: String,
                rulesetPhase: String,
                rulesetVersion: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get
        }
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions: HTTP.Interface {}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/rulesets/phases/{}/entrypoint/versions", "client/v4/zones/{}/rulesets/phases/{}/entrypoint/versions")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint/versions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/rulesets/phases/{}/entrypoint/versions/{}", "client/v4/zones/{}/rulesets/phases/{}/entrypoint/versions/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint/versions"
        \.rulesetVersion
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions {
    public enum Reply {}
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: [CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result]
        public let success: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success
        public var resultInfo: Cloudflare.RulesetsResultInfo?

        public init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: [CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result],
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
            result: [CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result],
            success: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success,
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result
        public let success: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result,
            success: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind {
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase {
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result {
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success {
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind
        public var phase: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind,
            phase: CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase,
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result {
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success {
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

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
