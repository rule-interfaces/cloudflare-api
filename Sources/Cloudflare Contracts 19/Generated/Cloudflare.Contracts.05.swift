public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsSettings: DnsSettings.Interface, Sendable {
        public protocol Interface {
            var nameserverSets: CloudflareContracts19.Accounts.DnsSettings.NameserverSets { get }
            var views: CloudflareContracts19.Accounts.DnsSettings.Views { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle
            func update(accountId: String, _ request: CloudflareContracts19.Accounts.DnsSettings.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dns_settings"
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsSettings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enforceDnsOnly: Bool?
        public var zoneDefaults: Cloudflare.DnsSettingsDnsSettingsAccountPatch?

        public init(enforceDnsOnly: Bool? = nil, zoneDefaults: Cloudflare.DnsSettingsDnsSettingsAccountPatch? = nil) {
            self.enforceDnsOnly = enforceDnsOnly
            self.zoneDefaults = zoneDefaults
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressesResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle
            func get(accountId: String, destinationAddressIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle
            func update(
                accountId: String,
                destinationAddressIdentifier: String,
                _ request: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle
            func delete(accountId: String, destinationAddressIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/routing/addresses"
        HTTP.Query.form(CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDestinationAddressesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDestinationAddressesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email/routing/addresses"
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDestinationAddressResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDestinationAddressResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/routing/addresses"
        \.destinationAddressIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDestinationAddressResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDestinationAddressResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email/routing/addresses"
        \.destinationAddressIdentifier
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDestinationAddressResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDestinationAddressResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email/routing/addresses"
        \.destinationAddressIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDestinationAddressResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDestinationAddressResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery.Direction?
        public var verified: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, direction: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery.Direction? = nil, verified: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.verified = verified
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update.Status

        public init(status: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plan: Plan.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailAccountRulesPlanResponseSingle
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules.Plan: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email/routing/rules/plan"
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailAccountRulesPlanResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailAccountRulesPlanResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules.Plan {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ownerWorkerTag: String
        public var catchAllRules: [Cloudflare.EmailAccountRulesPlanCatchAllEntry]?
        public var rules: [Cloudflare.EmailAccountRulesPlanRule]?

        public init(ownerWorkerTag: String, catchAllRules: [Cloudflare.EmailAccountRulesPlanCatchAllEntry]? = nil, rules: [Cloudflare.EmailAccountRulesPlanRule]? = nil) {
            self.ownerWorkerTag = ownerWorkerTag
            self.catchAllRules = catchAllRules
            self.rules = rules
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var plan: CloudflareContracts19.Accounts.Email.Routing.Rules.Plan { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.Email.Routing.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailAccountRulesResponseCollection
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Routing.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/routing/rules"
        HTTP.Query.form(CloudflareContracts19.Accounts.Email.Routing.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailAccountRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailAccountRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Routing.Rules.Request {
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
