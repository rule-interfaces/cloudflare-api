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

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FieldExtractors: FieldExtractors.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, extractor: String) async throws(Cloudflare.Failure) -> Cloudflare.FieldExtractorsSuccessResponse
            func replace(
                accountId: String,
                extractor: String,
                _ request: CloudflareContracts19.Accounts.FieldExtractors.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FieldExtractorsSuccessResponse
            func delete(accountId: String, extractor: String) async throws(Cloudflare.Failure) -> Cloudflare.FieldExtractorsDeleteResponse
        }
    }
}

extension CloudflareContracts19.Accounts.FieldExtractors: HTTP.Interface {}

extension CloudflareContracts19.Accounts.FieldExtractors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "field_extractors"
        \.extractor
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FieldExtractorsSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FieldExtractorsSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.FieldExtractors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "field_extractors"
        \.extractor
        HTTP.Body.json(CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FieldExtractorsSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FieldExtractorsSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.FieldExtractors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "field_extractors"
        \.extractor
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FieldExtractorsDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FieldExtractorsDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.FieldExtractors {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.FieldExtractors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.Rules]

        public init(rules: [CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.Rules]) {
            self.rules = rules
        }
    }
}

extension CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String

        public init(expression: String, name: String) {
            self.expression = expression
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.FieldExtractors.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var fields: [CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.Rules.Fields]
        public var ref: String
        public var description: String?

        public init(fields: [CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.Rules.Fields], ref: String, description: String? = nil) {
            self.fields = fields
            self.ref = ref
            self.description = description
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseCollection
            func create(accountId: String, _ request: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle
            func get(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle
            func update(
                accountId: String,
                ruleId: String,
                _ request: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle
            func delete(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallApiResponseSingleId
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "firewall/access_rules/rules"
        HTTP.Query.form(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "firewall/access_rules/rules"
        HTTP.Body.json(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "firewall/access_rules/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "firewall/access_rules/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "firewall/access_rules/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Mode?
        @Named("configuration.target")
        public var configurationTarget: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget?
        @Named("configuration.value")
        public var configurationValue: String?
        public var notes: String?
        public var match: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Match?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Order?
        public var direction: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Direction?

        public init(
            mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
            configurationTarget: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
            configurationValue: String? = nil,
            notes: String? = nil,
            match: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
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

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.FirewallConfiguration
        public var mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create.Mode
        public var notes: String?

        public init(configuration: Cloudflare.FirewallConfiguration, mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create.Mode, notes: String? = nil) {
            self.configuration = configuration
            self.mode = mode
            self.notes = notes
        }
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowedModes: [CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.AllowedModes]
        public var configuration: Cloudflare.FirewallConfiguration
        public var id: String
        public var mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Mode
        public var scope: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            allowedModes: [CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.AllowedModes],
            configuration: Cloudflare.FirewallConfiguration,
            id: String,
            mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Mode,
            scope: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope,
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

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge = "js_challenge"
        case managedChallenge = "managed_challenge"
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum ConfigurationTarget: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ip
        case ipRange = "ip_range"
        case asn
        case country
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case configurationTarget = "configuration.target"
        case configurationValue = "configuration.value"
        case mode
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create.Mode {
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

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.AllowedModes {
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

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Mode {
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

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope.TypeValue {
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

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: String?
        public var type: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope.TypeValue?

        public init(email: String? = nil, id: String? = nil, type: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope.TypeValue? = nil) {
            self.email = email
            self.id = id
            self.type = type
        }
    }
}
