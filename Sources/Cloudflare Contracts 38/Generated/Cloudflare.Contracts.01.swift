public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
import Coder_Macros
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

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts38.Zones.Filters.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseCollection
            func create(zoneId: String, _ request: [Cloudflare.FirewallFilter]) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseCollection
            func replace(zoneId: String, _ request: [Cloudflare.FirewallFilterRuleUpdateRequest]) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseCollection
            func delete(zoneId: String, _ query: CloudflareContracts38.Zones.Filters.Request.DeleteZoneIdQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterDeleteResponseCollection
            func get(zoneId: String, filterId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseSingle
            func replace(
                zoneId: String,
                filterId: String,
                _ request: CloudflareContracts38.Zones.Filters.Request.ReplaceZoneIdFilterId
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseSingle
            func delete(zoneId: String, filterId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterDeleteResponseSingle
        }
    }
}

extension CloudflareContracts38.Zones.Filters: HTTP.Interface {}

extension CloudflareContracts38.Zones.Filters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "filters"
        HTTP.Query.form(CloudflareContracts38.Zones.Filters.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "filters"
        HTTP.Body.json([Cloudflare.FirewallFilter].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters.ReplaceZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "filters"
        HTTP.Body.json([Cloudflare.FirewallFilterRuleUpdateRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters.DeleteZoneIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "filters"
        HTTP.Query.form(CloudflareContracts38.Zones.Filters.Request.DeleteZoneIdQuery.self).minimum(1, "id") { $0.id.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterDeleteResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterDeleteResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "filters"
        \.filterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters.ReplaceZoneIdFilterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "filters"
        \.filterId
        HTTP.Body.json(CloudflareContracts38.Zones.Filters.Request.ReplaceZoneIdFilterId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters.DeleteZoneIdFilterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "filters"
        \.filterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterDeleteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterDeleteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Filters {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paused: Bool?
        public var expression: String?
        public var description: String?
        public var ref: String?
        public var page: Int64?
        public var perPage: Int64?
        public var id: String?

        public init(paused: Bool? = nil, expression: String? = nil, description: String? = nil, ref: String? = nil, page: Int64? = nil, perPage: Int64? = nil, id: String? = nil) {
            self.paused = paused
            self.expression = expression
            self.description = description
            self.ref = ref
            self.page = page
            self.perPage = perPage
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Filters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdFilterId: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expression: String?
        public var id: String?
        public var paused: Bool?
        public var ref: String?

        public init(description: String? = nil, expression: String? = nil, id: String? = nil, paused: Bool? = nil, ref: String? = nil) {
            self.description = description
            self.expression = expression
            self.id = id
            self.paused = paused
            self.ref = ref
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleCollectionResponse
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse
            func update(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse
            func delete(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleIdResponse
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/access_rules/rules"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "firewall/access_rules/rules"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "firewall/access_rules/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/access_rules/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Mode?
        @Named("configuration.target")
        public var configurationTarget: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget?
        @Named("configuration.value")
        public var configurationValue: String?
        public var notes: String?
        public var match: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Match?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Order?
        public var direction: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Direction?

        public init(
            mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
            configurationTarget: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
            configurationValue: String? = nil,
            notes: String? = nil,
            match: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
        ) {
            self.mode = mode
            self.configurationTarget = configurationTarget
            self.configurationValue = configurationValue
            self.notes = notes
            self.match = match
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallConfiguration
        public var mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create.Mode
        public var notes: String?

        public init(configuration: Cloudflare.FirewallConfiguration, mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create.Mode, notes: String? = nil) {
            self.configuration = configuration
            self.mode = mode
            self.notes = notes
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update.Mode?
        public var notes: String?

        public init(mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update.Mode? = nil, notes: String? = nil) {
            self.mode = mode
            self.notes = notes
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var cascade: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete.Cascade?

        public init(cascade: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete.Cascade? = nil) {
            self.cascade = cascade
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge = "js_challenge"
        case managedChallenge = "managed_challenge"
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum ConfigurationTarget: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ip
        case ipRange = "ip_range"
        case asn
        case country
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case configurationTarget = "configuration.target"
        case configurationValue = "configuration.value"
        case mode
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create.Mode {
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

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update.Mode {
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

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete.Cascade {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "basic": .basic
            case "aggressive": .aggressive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .basic: "basic"
        case .aggressive: "aggressive"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete {
    public enum Cascade: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case basic
        case aggressive
        case other(String)
    }
}
