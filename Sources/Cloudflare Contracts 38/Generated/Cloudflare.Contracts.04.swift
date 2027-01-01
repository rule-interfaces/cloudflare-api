public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_7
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

extension CloudflareContracts38.Zones.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UaRules: UaRules.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts38.Zones.Firewall.UaRules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Firewall.UaRules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseSingle
            func get(zoneId: String, uaRuleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseSingle
            func replace(
                zoneId: String,
                uaRuleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseSingle
            func delete(zoneId: String, uaRuleId: String) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.UaRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/ua_rules"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.UaRules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFirewalluablockResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFirewalluablockResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "firewall/ua_rules"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.UaRules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFirewalluablockResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFirewalluablockResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/ua_rules"
        \.uaRuleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFirewalluablockResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFirewalluablockResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "firewall/ua_rules"
        \.uaRuleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFirewalluablockResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFirewalluablockResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/ua_rules"
        \.uaRuleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var description: String?
        public var perPage: Int64?
        public var userAgent: String?
        public var paused: Bool?

        public init(page: Int64? = nil, description: String? = nil, perPage: Int64? = nil, userAgent: String? = nil, paused: Bool? = nil) {
            self.page = page
            self.description = description
            self.perPage = perPage
            self.userAgent = userAgent
            self.paused = paused
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallUaConfiguration
        public var mode: CloudflareContracts38.Zones.Firewall.UaRules.Request.Create.Mode
        public var description: String?
        public var paused: Bool?

        public init(configuration: Cloudflare.FirewallUaConfiguration, mode: CloudflareContracts38.Zones.Firewall.UaRules.Request.Create.Mode, description: String? = nil, paused: Bool? = nil) {
            self.configuration = configuration
            self.mode = mode
            self.description = description
            self.paused = paused
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallConfiguration
        public var id: String
        public var mode: CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace.Mode
        public var description: String?
        public var paused: Bool?

        public init(
            configuration: Cloudflare.FirewallConfiguration,
            id: String,
            mode: CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace.Mode,
            description: String? = nil,
            paused: Bool? = nil
        ) {
            self.configuration = configuration
            self.id = id
            self.mode = mode
            self.description = description
            self.paused = paused
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules {
    public enum Reply {}
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Result
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Success

        public init(result: CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Result, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Result,
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Success
        ) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "whitelist": .whitelist
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .whitelist: "whitelist"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "whitelist": .whitelist
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .whitelist: "whitelist"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete.Success {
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

extension CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overrides: Overrides.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.GetZoneIdQuery) async throws(Cloudflare.Failure)
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Create) async throws(Cloudflare.Failure)
            func get(zoneId: String, overridesId: String) async throws(Cloudflare.Failure)
            func replace(zoneId: String, overridesId: String, _ request: CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace) async throws(Cloudflare.Failure)
            func delete(zoneId: String, overridesId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.GetZoneIdQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/overrides"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.GetZoneIdQuery.self)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "firewall/waf/overrides"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Create.self)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.GetZoneIdOverridesId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/overrides"
        \.overridesId
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "firewall/waf/overrides"
        \.overridesId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace.self)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/waf/overrides"
        \.overridesId
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var urls: [String]

        public init(urls: [String]) {
            self.urls = urls
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rewriteAction: Cloudflare.FirewallRewriteAction
        public var rules: [String: CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace.Rules]
        public var urls: [String]

        public init(id: String, rewriteAction: Cloudflare.FirewallRewriteAction, rules: [String: CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace.Rules], urls: [String]) {
            self.id = id
            self.rewriteAction = rewriteAction
            self.rules = rules
            self.urls = urls
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace.Rules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "block": .block
            case "simulate": .simulate
            case "disable": .disable
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .block: "block"
        case .simulate: "simulate"
        case .disable: "disable"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace {
    public enum Rules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case block
        case simulate
        case disable
        case `default`
        case other(String)
    }
}
