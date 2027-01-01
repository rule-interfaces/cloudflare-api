public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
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

extension CloudflareContracts37.Zones.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts37.Zones.Email.Routing.Dns.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.EmailDnsSettingsResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Dns.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
            func update(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Dns.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
            func delete(zoneId: String, _ request: CloudflareContracts37.Zones.Email.Routing.Dns.Request.Delete) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Dns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/routing/dns"
        HTTP.Query.form(CloudflareContracts37.Zones.Email.Routing.Dns.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDnsSettingsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDnsSettingsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/routing/dns"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Dns.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "email/routing/dns"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Dns.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "email/routing/dns"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Dns.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subdomain: String?

        public init(subdomain: String? = nil) {
            self.subdomain = subdomain
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Dns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Enable: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Enable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/routing/enable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailEmailSettingsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailEmailSettingsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CatchAll: CatchAll.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailCatchAllRuleResponseSingle
            func replace(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailCatchAllRuleResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/routing/rules/catch_all"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailCatchAllRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailCatchAllRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "email/routing/rules/catch_all"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailCatchAllRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailCatchAllRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleCatchallAction]
        public var matchers: [Cloudflare.EmailRuleCatchallMatcher]
        public var enabled: Bool?
        public var name: String?
        public var ownerWorkerTag: String?
        public var source: CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace.Source?

        public init(
            actions: [Cloudflare.EmailRuleCatchallAction],
            matchers: [Cloudflare.EmailRuleCatchallMatcher],
            enabled: Bool? = nil,
            name: String? = nil,
            ownerWorkerTag: String? = nil,
            source: CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace.Source? = nil
        ) {
            self.actions = actions
            self.matchers = matchers
            self.enabled = enabled
            self.name = name
            self.ownerWorkerTag = ownerWorkerTag
            self.source = source
        }
    }
}

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace.Source {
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

extension CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}
