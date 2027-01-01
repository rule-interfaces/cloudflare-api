public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_9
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

extension CloudflareContracts38.Zones.Firewall.Waf.Packages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                packageId: String,
                _ query: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleGroupResponseCollection
            func get(zoneId: String, packageId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleGroupResponseSingle
            func update(
                zoneId: String,
                packageId: String,
                groupId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleGroupResponseSingle
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        "groups"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WafManagedRulesRuleGroupResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WafManagedRulesRuleGroupResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        "groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WafManagedRulesRuleGroupResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WafManagedRulesRuleGroupResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        "groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WafManagedRulesRuleGroupResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WafManagedRulesRuleGroupResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Mode?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Order?
        public var direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Direction?
        public var match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Match?
        public var name: String?
        public var rulesCount: Int64?

        public init(
            mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Mode? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Direction? = nil,
            match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Match? = nil,
            name: String? = nil,
            rulesCount: Int64? = nil
        ) {
            self.mode = mode
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.match = match
            self.name = name
            self.rulesCount = rulesCount
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update.Mode?

        public init(mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mode
        case rulesCount = "rules_count"
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                packageId: String,
                _ query: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleResponseCollection
            func get(zoneId: String, packageId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleResponseSingle
            func update(
                zoneId: String,
                packageId: String,
                ruleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        "rules"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WafManagedRulesRuleResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WafManagedRulesRuleResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        "rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WafManagedRulesRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WafManagedRulesRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        "rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Mode?
        public var groupId: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Order?
        public var direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Direction?
        public var match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Match?
        public var description: String?
        public var priority: String?

        public init(
            mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Mode? = nil,
            groupId: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Direction? = nil,
            match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Match? = nil,
            description: String? = nil,
            priority: String? = nil
        ) {
            self.mode = mode
            self.groupId = groupId
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.match = match
            self.description = description
            self.priority = priority
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update.Mode?

        public init(mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules {
    public enum Reply {}
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Success
        public var result: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Success,
            result: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dis = "DIS"
        case chl = "CHL"
        case blk = "BLK"
        case sim = "SIM"
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case priority
        case groupId = "group_id"
        case description
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "disable": .disable
            case "simulate": .simulate
            case "block": .block
            case "challenge": .challenge
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .disable: "disable"
        case .simulate: "simulate"
        case .block: "block"
        case .challenge: "challenge"
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case disable
        case simulate
        case block
        case challenge
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Success {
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

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "description", "priority", "allowed_modes", "default_mode", "mode", "group", "package_id"]) {
                    do throws(JSON.Error) {
                        return .wafManagedRulesTraditionalDenyRule(try Cloudflare.WafManagedRulesTraditionalDenyRule.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["id", "description", "priority", "allowed_modes", "default_mode", "mode", "group", "package_id"]) {
                    return .wafManagedRulesTraditionalAllowRule(try Cloudflare.WafManagedRulesTraditionalAllowRule.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id", "description", "priority", "allowed_modes", "mode", "group", "package_id"]) {
                    return .wafManagedRulesAnomalyRule(try Cloudflare.WafManagedRulesAnomalyRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .wafManagedRulesAnomalyRule(let value): try Cloudflare.WafManagedRulesAnomalyRule.coder.json(value)
                case .wafManagedRulesTraditionalDenyRule(let value): try Cloudflare.WafManagedRulesTraditionalDenyRule.coder.json(value)
                case .wafManagedRulesTraditionalAllowRule(let value): try Cloudflare.WafManagedRulesTraditionalAllowRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case wafManagedRulesAnomalyRule(Cloudflare.WafManagedRulesAnomalyRule)
        indirect case wafManagedRulesTraditionalDenyRule(Cloudflare.WafManagedRulesTraditionalDenyRule)
        indirect case wafManagedRulesTraditionalAllowRule(Cloudflare.WafManagedRulesTraditionalAllowRule)
        case other(JSON)
    }
}
