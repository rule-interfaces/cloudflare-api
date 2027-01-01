public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsSettings: DnsSettings.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle
            func update(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.DnsSettings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle
        }
    }
}

extension CloudflareContracts45.DnsSettings: HTTP.Interface {}

extension CloudflareContracts45.DnsSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/dns_settings",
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
            "client/v4/zones/{}/dns_settings"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "dns_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.DnsSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/dns_settings", "client/v4/user/invites/{}", "client/v4/zones/{}/dns_settings")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "dns_settings"
        HTTP.Body.json(CloudflareContracts45.DnsSettings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.DnsSettings {
    public enum Request {}
}

extension CloudflareContracts45.DnsSettings.Request {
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

extension CloudflareContracts45.Email.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.Email.Routing.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailAccountRulesResponseCollection
        }
    }
}

extension CloudflareContracts45.Email.Routing.Rules: HTTP.Interface {}

extension CloudflareContracts45.Email.Routing.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email/routing/rules", "client/v4/zones/{}/email/routing/rules")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "email/routing/rules"
        HTTP.Query.form(CloudflareContracts45.Email.Routing.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailAccountRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailAccountRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Email.Routing.Rules {
    public enum Request {}
}

extension CloudflareContracts45.Email.Routing.Rules.Request {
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

extension CloudflareContracts45.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routing: Routing.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts45.Email.Routing.Rules { get }
        }
    }
}

extension CloudflareContracts45.Email.Routing: HTTP.Interface {}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var routing: CloudflareContracts45.Email.Routing { get }
        }
    }
}

extension CloudflareContracts45.Email: HTTP.Interface {}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            func list(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.EntitlementsEntitlementsResponse?>
        }
    }
}

extension CloudflareContracts45.Entitlements: HTTP.Interface {}

extension CloudflareContracts45.Entitlements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/entitlements",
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
            "client/v4/zones/{}/entitlements"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "entitlements"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Cloudflare.EntitlementsEntitlementsResponse.Codec>>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Cloudflare.EntitlementsEntitlementsResponse.coder))), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.AccessRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseCollection
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle
            func get(accountOrZone: String, accountOrZoneId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle
            func update(
                accountOrZone: String,
                accountOrZoneId: String,
                ruleId: String,
                _ request: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle
            func delete(accountOrZone: String, accountOrZoneId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallApiResponseSingleId
        }
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules: HTTP.Interface {}

extension CloudflareContracts45.Firewall.AccessRules.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/access_rules/rules", "client/v4/zones/{}/firewall/access_rules/rules")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/access_rules/rules"
        HTTP.Query.form(CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/access_rules/rules", "client/v4/zones/{}/firewall/access_rules/rules")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/access_rules/rules"
        HTTP.Body.json(CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/access_rules/rules/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/access_rules/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/access_rules/rules/{}", "client/v4/zones/{}/firewall/access_rules/rules/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/access_rules/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/access_rules/rules/{}", "client/v4/zones/{}/firewall/access_rules/rules/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/access_rules/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules {
    public enum Request {}
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Mode?
        @Named("configuration.target")
        public var configurationTarget: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget?
        @Named("configuration.value")
        public var configurationValue: String?
        public var notes: String?
        public var match: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Match?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Order?
        public var direction: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Direction?

        public init(
            mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
            configurationTarget: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
            configurationValue: String? = nil,
            notes: String? = nil,
            match: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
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

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallConfiguration
        public var mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create.Mode
        public var notes: String?

        public init(configuration: Cloudflare.FirewallConfiguration, mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create.Mode, notes: String? = nil) {
            self.configuration = configuration
            self.mode = mode
            self.notes = notes
        }
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowedModes: [CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.AllowedModes]
        public var configuration: Cloudflare.FirewallConfiguration
        public var id: String
        public var mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Mode
        public var scope: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            allowedModes: [CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.AllowedModes],
            configuration: Cloudflare.FirewallConfiguration,
            id: String,
            mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Mode,
            scope: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil
        ) {
            self.allowedModes = allowedModes
            self.configuration = configuration
            self.id = id
            self.mode = mode
            self.scope = scope
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
            self.notes = notes
        }
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget {
    public var description: String { rawValue }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge = "js_challenge"
        case managedChallenge = "managed_challenge"
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum ConfigurationTarget: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ip
        case ipRange = "ip_range"
        case asn
        case country
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case configurationTarget = "configuration.target"
        case configurationValue = "configuration.value"
        case mode
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create.Mode {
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

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.AllowedModes {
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

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Mode {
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

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: String?
        public var type: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope.TypeValue?

        public init(email: String? = nil, id: String? = nil, type: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope.TypeValue? = nil) {
            self.email = email
            self.id = id
            self.type = type
        }
    }
}

extension CloudflareContracts45.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessRules: AccessRules.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts45.Firewall.AccessRules.Rules { get }
        }
    }
}

extension CloudflareContracts45.Firewall.AccessRules: HTTP.Interface {}

extension CloudflareContracts45.Firewall.PayloadLogging {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Firewall.PayloadLogging.Key.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
            func delete(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle
        }
    }
}

extension CloudflareContracts45.Firewall.PayloadLogging.Key: HTTP.Interface {}

extension CloudflareContracts45.Firewall.PayloadLogging.Key.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/payload_logging/key", "client/v4/zones/{}/firewall/payload_logging/key")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/payload_logging/key"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.PayloadLogging.Key.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/payload_logging/key", "client/v4/zones/{}/firewall/payload_logging/key")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/payload_logging/key"
        HTTP.Body.json(CloudflareContracts45.Firewall.PayloadLogging.Key.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.PayloadLogging.Key.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/firewall/payload_logging/key", "client/v4/zones/{}/firewall/payload_logging/key")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "firewall/payload_logging/key"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPayloadLoggingKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Firewall.PayloadLogging.Key {
    public enum Request {}
}

extension CloudflareContracts45.Firewall.PayloadLogging.Key.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }
    }
}
