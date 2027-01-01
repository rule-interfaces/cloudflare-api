public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var catchAll: CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll { get }
            func list(zoneId: String, _ query: CloudflareContracts37.Zones.Email.Routing.Rules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.EmailRulesResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle
            func get(zoneId: String, ruleIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle
            func replace(
                zoneId: String,
                ruleIdentifier: String,
                _ request: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle
            func delete(zoneId: String, ruleIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/routing/rules"
        HTTP.Query.form(CloudflareContracts37.Zones.Email.Routing.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/routing/rules"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/email/routing/rules/catch_all")
        "client/v4/zones"
        \.zoneId
        "email/routing/rules"
        \.ruleIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/zones/{}/email/routing/rules/catch_all")
        "client/v4/zones"
        \.zoneId
        "email/routing/rules"
        \.ruleIdentifier
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "email/routing/rules"
        \.ruleIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var enabled: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, enabled: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleAction]
        public var matchers: [Cloudflare.EmailRuleMatcher]
        public var enabled: Bool?
        public var name: String?
        public var ownerWorkerTag: String?
        public var priority: Int64?
        public var source: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create.Source?

        public init(
            actions: [Cloudflare.EmailRuleAction],
            matchers: [Cloudflare.EmailRuleMatcher],
            enabled: Bool? = nil,
            name: String? = nil,
            ownerWorkerTag: String? = nil,
            priority: Int64? = nil,
            source: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create.Source? = nil
        ) {
            self.actions = actions
            self.matchers = matchers
            self.enabled = enabled
            self.name = name
            self.ownerWorkerTag = ownerWorkerTag
            self.priority = priority
            self.source = source
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleAction]
        public var matchers: [Cloudflare.EmailRuleMatcher]
        public var enabled: Bool?
        public var name: String?
        public var ownerWorkerTag: String?
        public var priority: Int64?
        public var source: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace.Source?

        public init(
            actions: [Cloudflare.EmailRuleAction],
            matchers: [Cloudflare.EmailRuleMatcher],
            enabled: Bool? = nil,
            name: String? = nil,
            ownerWorkerTag: String? = nil,
            priority: Int64? = nil,
            source: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace.Source? = nil
        ) {
            self.actions = actions
            self.matchers = matchers
            self.enabled = enabled
            self.name = name
            self.ownerWorkerTag = ownerWorkerTag
            self.priority = priority
            self.source = source
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}

extension CloudflareContracts37.Zones.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unlock: Unlock.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Unlock.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Unlock: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Unlock.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/routing/unlock"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Unlock.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Unlock {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Routing.Unlock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts37.Zones.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routing: Routing.Interface, Sendable {
        public protocol Interface {
            var disable: CloudflareContracts37.Zones.Email.Routing.Disable { get }
            var dns: CloudflareContracts37.Zones.Email.Routing.Dns { get }
            var enable: CloudflareContracts37.Zones.Email.Routing.Enable { get }
            var rules: CloudflareContracts37.Zones.Email.Routing.Rules { get }
            var unlock: CloudflareContracts37.Zones.Email.Routing.Unlock { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
            func replace(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
            func update(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/routing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "email/routing"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "email/routing"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Routing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var skipWizard: Bool?
        public var supportSubaddress: Bool?

        public init(enabled: Bool? = nil, skipWizard: Bool? = nil, supportSubaddress: Bool? = nil) {
            self.enabled = enabled
            self.skipWizard = skipWizard
            self.supportSubaddress = supportSubaddress
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var skipWizard: Bool?
        public var supportSubaddress: Bool?

        public init(enabled: Bool? = nil, skipWizard: Bool? = nil, supportSubaddress: Bool? = nil) {
            self.enabled = enabled
            self.skipWizard = skipWizard
            self.supportSubaddress = supportSubaddress
        }
    }
}
