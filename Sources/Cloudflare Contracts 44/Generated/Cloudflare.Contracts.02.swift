public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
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

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CommunicationPreferences: CommunicationPreferences.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure) -> Cloudflare.CpsCommunicationPreferencesResponse
            func replace(_ request: CloudflareContracts44.User.CommunicationPreferences.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.CpsCommunicationPreferencesResponse
        }
    }
}

extension CloudflareContracts44.User.CommunicationPreferences: HTTP.Interface {}

extension CloudflareContracts44.User.CommunicationPreferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/communication_preferences"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CpsCommunicationPreferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CpsCommunicationPreferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.CommunicationPreferences.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/user/communication_preferences"
        HTTP.Body.json(CloudflareContracts44.User.CommunicationPreferences.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CpsCommunicationPreferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CpsCommunicationPreferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.CommunicationPreferences {
    public enum Request {}
}

extension CloudflareContracts44.User.CommunicationPreferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("language-locale")
        public var languageLocale: CloudflareContracts44.User.CommunicationPreferences.Request.Replace.LanguageLocale?
        public var preferences: [String: CloudflareContracts44.User.CommunicationPreferences.Request.Replace.Preferences]?

        public init(
            languageLocale: CloudflareContracts44.User.CommunicationPreferences.Request.Replace.LanguageLocale? = nil,
            preferences: [String: CloudflareContracts44.User.CommunicationPreferences.Request.Replace.Preferences]? = nil
        ) {
            self.languageLocale = languageLocale
            self.preferences = preferences
        }
    }
}

extension CloudflareContracts44.User.CommunicationPreferences.Request.Replace.LanguageLocale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "es-ES": .esEs
            case "de-DE": .deDe
            case "fr-FR": .frFr
            case "it-IT": .itIt
            case "ja-JP": .jaJp
            case "ko-KR": .koKr
            case "pt-BR": .ptBr
            case "zh-CN": .zhCn
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .esEs: "es-ES"
        case .deDe: "de-DE"
        case .frFr: "fr-FR"
        case .itIt: "it-IT"
        case .jaJp: "ja-JP"
        case .koKr: "ko-KR"
        case .ptBr: "pt-BR"
        case .zhCn: "zh-CN"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts44.User.CommunicationPreferences.Request.Replace {
    public enum LanguageLocale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case esEs
        case deDe
        case frFr
        case itIt
        case jaJp
        case koKr
        case ptBr
        case zhCn
        case zhTw
        case other(String)
    }
}

extension CloudflareContracts44.User.CommunicationPreferences.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preferences: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool

        public init(subscribed: Bool) {
            self.subscribed = subscribed
        }
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleCollectionResponse
            func create(_ request: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse
            func get(ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse
            func update(ruleId: String, _ request: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse
            func delete(ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleIdResponse
        }
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules: HTTP.Interface {}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/firewall/access_rules/rules"
        HTTP.Query.form(CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/user/firewall/access_rules/rules"
        HTTP.Body.json(CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/firewall/access_rules/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/user/firewall/access_rules/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/user/firewall/access_rules/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallRuleSingleIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallRuleSingleIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules {
    public enum Request {}
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Mode?
        @Named("configuration.target")
        public var configurationTarget: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget?
        @Named("configuration.value")
        public var configurationValue: String?
        public var notes: String?
        public var match: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Match?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Order?
        public var direction: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Direction?

        public init(
            mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
            configurationTarget: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
            configurationValue: String? = nil,
            notes: String? = nil,
            match: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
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

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallConfiguration
        public var mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create.Mode
        public var notes: String?

        public init(configuration: Cloudflare.FirewallConfiguration, mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create.Mode, notes: String? = nil) {
            self.configuration = configuration
            self.mode = mode
            self.notes = notes
        }
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update.Mode?
        public var notes: String?

        public init(mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update.Mode? = nil, notes: String? = nil) {
            self.mode = mode
            self.notes = notes
        }
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge = "js_challenge"
        case managedChallenge = "managed_challenge"
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum ConfigurationTarget: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ip
        case ipRange = "ip_range"
        case asn
        case country
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case configurationTarget = "configuration.target"
        case configurationValue = "configuration.value"
        case mode
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create.Mode {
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

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update.Mode {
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

extension CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}
