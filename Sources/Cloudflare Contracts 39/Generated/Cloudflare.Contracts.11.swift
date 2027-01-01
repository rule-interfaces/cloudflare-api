public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CanBeEnabled: CanBeEnabled.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetZoneCanBeEnabledResponse
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.CanBeEnabled: HTTP.Interface {}

extension CloudflareContracts39.Zones.PayPerCrawl.CanBeEnabled.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "pay-per-crawl/can_be_enabled"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetZoneCanBeEnabledResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetZoneCanBeEnabledResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetConfigResponse
            func create(zoneId: String, _ request: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetConfigResponse
            func update(zoneId: String, _ request: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetConfigResponse
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration: HTTP.Interface {}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "pay-per-crawl/configuration"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "pay-per-crawl/configuration"
        HTTP.Body.json(CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "pay-per-crawl/configuration"
        HTTP.Body.json(CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var botOverrides: [String: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create.BotOverrides]
        public var enabled: Bool
        public var priceUsdMicrocents: Int64

        public init(botOverrides: [String: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create.BotOverrides], enabled: Bool, priceUsdMicrocents: Int64) {
            self.botOverrides = botOverrides
            self.enabled = enabled
            self.priceUsdMicrocents = priceUsdMicrocents
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var botOverrides: [String: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update.BotOverrides]?
        public var enabled: Bool?
        public var priceUsdMicrocents: Int64?

        public init(botOverrides: [String: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update.BotOverrides]? = nil, enabled: Bool? = nil, priceUsdMicrocents: Int64? = nil) {
            self.botOverrides = botOverrides
            self.enabled = enabled
            self.priceUsdMicrocents = priceUsdMicrocents
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create.BotOverrides {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge": .charge
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charge: "charge"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create {
    public enum BotOverrides: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charge
        case bypass
        case other(String)
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update.BotOverrides {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge": .charge
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charge: "charge"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update {
    public enum BotOverrides: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charge
        case bypass
        case other(String)
    }
}
