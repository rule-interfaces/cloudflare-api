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

extension CloudflareContracts38.Zones.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayloadLogging: PayloadLogging.Interface, Sendable {
        public protocol Interface {
            var key: CloudflareContracts38.Zones.Firewall.PayloadLogging.Key { get }
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.PayloadLogging: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts38.Zones.Firewall.Rules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection
            func replace(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection
            func update(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.UpdateZoneIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection
            func delete(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.DeleteZoneIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollectionDelete
            func get(
                zoneId: String,
                ruleId: String,
                _ query: CloudflareContracts38.Zones.Firewall.Rules.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesSingleResponse
            func replace(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesSingleResponse
            func update(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.UpdateZoneIdRuleId
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection
            func delete(
                zoneId: String,
                ruleId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Rules.Request.DeleteZoneIdRuleId
            ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesSingleResponseDelete
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.ReplaceZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.UpdateZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.UpdateZoneIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.DeleteZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.DeleteZoneIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesResponseCollectionDelete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesResponseCollectionDelete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        \.ruleId
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Rules.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.ReplaceZoneIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.UpdateZoneIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.UpdateZoneIdRuleId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.DeleteZoneIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "firewall/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Rules.Request.DeleteZoneIdRuleId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallFilterRulesSingleResponseDelete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallFilterRulesSingleResponseDelete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var action: String?
        public var page: Int64?
        public var perPage: Int64?
        public var id: String?
        public var paused: Bool?

        public init(description: String? = nil, action: String? = nil, page: Int64? = nil, perPage: Int64? = nil, id: String? = nil, paused: Bool? = nil) {
            self.description = description
            self.action = action
            self.page = page
            self.perPage = perPage
            self.id = id
            self.paused = paused
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action
        public var filter: Cloudflare.FirewallFilter

        public init(action: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action, filter: Cloudflare.FirewallFilter) {
            self.action = action
            self.filter = filter
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdRuleId: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action
        public var filter: Cloudflare.FirewallFilter
        public var id: String

        public init(action: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action, filter: Cloudflare.FirewallFilter, id: String) {
            self.action = action
            self.filter = filter
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateZoneIdRuleId: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdRuleId: Hashable, Sendable, JSON.Coded {
        public var deleteFilterIfUnused: Bool?

        public init(deleteFilterIfUnused: Bool? = nil) {
            self.deleteFilterIfUnused = deleteFilterIfUnused
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "ban": .ban
            case "challenge": .challenge
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .ban: "ban"
        case .challenge: "challenge"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case ban
        case challenge
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var contentType: String?

        public init(body: String? = nil, contentType: String? = nil) {
            self.body = body
            self.contentType = contentType
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action.Mode?
        public var response: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action.Response?
        public var timeout: Int64?

        public init(
            mode: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action.Mode? = nil,
            response: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action.Response? = nil,
            timeout: Int64? = nil
        ) {
            self.mode = mode
            self.response = response
            self.timeout = timeout
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "ban": .ban
            case "challenge": .challenge
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .ban: "ban"
        case .challenge: "challenge"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case ban
        case challenge
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var contentType: String?

        public init(body: String? = nil, contentType: String? = nil) {
            self.body = body
            self.contentType = contentType
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action.Mode?
        public var response: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action.Response?
        public var timeout: Int64?

        public init(
            mode: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action.Mode? = nil,
            response: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action.Response? = nil,
            timeout: Int64? = nil
        ) {
            self.mode = mode
            self.response = response
            self.timeout = timeout
        }
    }
}
