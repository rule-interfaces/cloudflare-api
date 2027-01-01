public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts39.Zones.Media.Usage { get }
        }
    }
}

extension CloudflareContracts39.Zones.Media: HTTP.Interface {}

extension CloudflareContracts39.Zones.Monetization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse
            func replace(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.Monetization.Rules.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse
            func get(zoneId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleResponse
            func update(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts39.Zones.Monetization.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse
            func delete(zoneId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse
        }
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules: HTTP.Interface {}

extension CloudflareContracts39.Zones.Monetization.Rules.GetZoneId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "monetization/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "monetization/rules"
        HTTP.Body.json(CloudflareContracts39.Zones.Monetization.Rules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.DeleteZoneId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "monetization/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.GetZoneIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "monetization/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "monetization/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts39.Zones.Monetization.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.DeleteZoneIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "monetization/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Monetization.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.MonetizationMonetizationRuleInput]

        public init(rules: [Cloudflare.MonetizationMonetizationRuleInput]) {
            self.rules = rules
        }
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var description: String?
        public var enabled: Bool?
        public var expression: String?
        public var price: String?
        public var scheme: CloudflareContracts39.Zones.Monetization.Rules.Request.Update.Scheme?

        public init(
            address: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            price: String? = nil,
            scheme: CloudflareContracts39.Zones.Monetization.Rules.Request.Update.Scheme? = nil
        ) {
            self.address = address
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.price = price
            self.scheme = scheme
        }
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.Request.Update.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "upto": .upto
            case "origin_controlled": .originControlled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .upto: "upto"
        case .originControlled: "origin_controlled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.Monetization.Rules.Request.Update {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case upto
        case originControlled
        case other(String)
    }
}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monetization: Monetization.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts39.Zones.Monetization.Rules { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationEligibilityResponse
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse
        }
    }
}

extension CloudflareContracts39.Zones.Monetization: HTTP.Interface {}

extension CloudflareContracts39.Zones.Monetization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "monetization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationEligibilityResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationEligibilityResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Monetization.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "monetization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingRulesGetReply
            func replace(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.Observability.Tracing.Rules.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingRulesGetReply
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingRulesGetReply
        }
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Rules: HTTP.Interface {}

extension CloudflareContracts39.Zones.Observability.Tracing.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "observability/tracing/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneObservabilityTracingRulesGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneObservabilityTracingRulesGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "observability/tracing/rules"
        HTTP.Body.json(CloudflareContracts39.Zones.Observability.Tracing.Rules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneObservabilityTracingRulesGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneObservabilityTracingRulesGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "observability/tracing/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneObservabilityTracingRulesGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneObservabilityTracingRulesGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Observability.Tracing.Rules {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Observability.Tracing.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.Rules]

        public init(rules: [Cloudflare.Rules]) {
            self.rules = rules
        }
    }
}
