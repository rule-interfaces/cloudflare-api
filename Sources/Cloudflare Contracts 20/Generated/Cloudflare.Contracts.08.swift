public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts20.Accounts.Gateway.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenant: Tenant.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection6
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Tenant: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Rules.Tenant.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/rules/tenant"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var tenant: CloudflareContracts20.Accounts.Gateway.Rules.Tenant { get }
            func list(accountId: String, _ query: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection6
            func create(accountId: String, _ request: CloudflareContracts20.Accounts.Gateway.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4
            func update(
                accountId: String,
                _ request: [CloudflareContracts20.Accounts.Gateway.Rules.Request.UpdateAccountIdRequestBody]
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection6
            func get(accountId: String, ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4
            func replace(
                accountId: String,
                ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4
            func update(
                accountId: String,
                ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts20.Accounts.Gateway.Rules.Request.UpdateAccountIdRuleId
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4
            func delete(accountId: String, ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse
            func resetExpiration(accountId: String, ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Body.json([CloudflareContracts20.Accounts.Gateway.Rules.Request.UpdateAccountIdRequestBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/gateway/rules/tenant")
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.UpdateAccountIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Rules.Request.UpdateAccountIdRuleId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.ResetExpiration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reset_expiration"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: [String]?
        public var search: String?
        public var orderBy: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.Direction?

        public init(
            filter: [String]? = nil,
            search: String? = nil,
            orderBy: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.Direction? = nil
        ) {
            self.filter = filter
            self.search = search
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Action
        public var name: String
        public var description: String?
        public var devicePosture: String?
        public var enabled: Bool?
        public var expiration: Cloudflare.ZeroTrustGatewayExpiration?
        public var filters: [CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Filters]?
        public var identity: String?
        public var precedence: Int64?
        public var ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings?
        public var schedule: Cloudflare.ZeroTrustGatewaySchedule?
        public var traffic: String?

        @inline(never)
        public init(
            action: CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Action,
            name: String,
            description: String? = nil,
            devicePosture: String? = nil,
            enabled: Bool? = nil,
            expiration: Cloudflare.ZeroTrustGatewayExpiration? = nil,
            filters: [CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Filters]? = nil,
            identity: String? = nil,
            precedence: Int64? = nil,
            ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings? = nil,
            schedule: Cloudflare.ZeroTrustGatewaySchedule? = nil,
            traffic: String? = nil
        ) {
            self.action = action
            self.name = name
            self.description = description
            self.devicePosture = devicePosture
            self.enabled = enabled
            self.expiration = expiration
            self.filters = filters
            self.identity = identity
            self.precedence = precedence
            self.ruleSettings = ruleSettings
            self.schedule = schedule
            self.traffic = traffic
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequestBody: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String?
        public var enabled: Bool?
        public var name: String?
        public var precedence: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, description: String? = nil, enabled: Bool? = nil, name: String? = nil, precedence: Int64? = nil) {
            self.id = id
            self.description = description
            self.enabled = enabled
            self.name = name
            self.precedence = precedence
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Action
        public var name: String
        public var description: String?
        public var devicePosture: String?
        public var enabled: Bool?
        public var expiration: Cloudflare.ZeroTrustGatewayExpiration?
        public var filters: [CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Filters]?
        public var identity: String?
        public var precedence: Int64?
        public var ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings?
        public var schedule: Cloudflare.ZeroTrustGatewaySchedule?
        public var traffic: String?

        @inline(never)
        public init(
            action: CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Action,
            name: String,
            description: String? = nil,
            devicePosture: String? = nil,
            enabled: Bool? = nil,
            expiration: Cloudflare.ZeroTrustGatewayExpiration? = nil,
            filters: [CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Filters]? = nil,
            identity: String? = nil,
            precedence: Int64? = nil,
            ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings? = nil,
            schedule: Cloudflare.ZeroTrustGatewaySchedule? = nil,
            traffic: String? = nil
        ) {
            self.action = action
            self.name = name
            self.description = description
            self.devicePosture = devicePosture
            self.enabled = enabled
            self.expiration = expiration
            self.filters = filters
            self.identity = identity
            self.precedence = precedence
            self.ruleSettings = ruleSettings
            self.schedule = schedule
            self.traffic = traffic
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRuleId: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var name: String?
        public var precedence: Int64?

        public init(description: String? = nil, enabled: Bool? = nil, name: String? = nil, precedence: Int64? = nil) {
            self.description = description
            self.enabled = enabled
            self.name = name
            self.precedence = precedence
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case precedence
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "allow": .allow
            case "block": .block
            case "scan": .scan
            case "noscan": .noscan
            case "safesearch": .safesearch
            case "ytrestricted": .ytrestricted
            case "isolate": .isolate
            case "noisolate": .noisolate
            case "override": .override
            case "l4_override": .l4Override
            case "egress": .egress
            case "resolve": .resolve
            case "quarantine": .quarantine
            case "redirect": .redirect
            case "forward": .forward
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .allow: "allow"
        case .block: "block"
        case .scan: "scan"
        case .noscan: "noscan"
        case .safesearch: "safesearch"
        case .ytrestricted: "ytrestricted"
        case .isolate: "isolate"
        case .noisolate: "noisolate"
        case .override: "override"
        case .l4Override: "l4_override"
        case .egress: "egress"
        case .resolve: "resolve"
        case .quarantine: "quarantine"
        case .redirect: "redirect"
        case .forward: "forward"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Filters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "dns": .dns
            case "l4": .l4
            case "egress": .egress
            case "dns_resolver": .dnsResolver
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .dns: "dns"
        case .l4: "l4"
        case .egress: "egress"
        case .dnsResolver: "dns_resolver"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case allow
        case block
        case scan
        case noscan
        case safesearch
        case ytrestricted
        case isolate
        case noisolate
        case override
        case l4Override
        case egress
        case resolve
        case quarantine
        case redirect
        case forward
        case other(String)
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Create {
    public enum Filters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case dns
        case l4
        case egress
        case dnsResolver
        case other(String)
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "allow": .allow
            case "block": .block
            case "scan": .scan
            case "noscan": .noscan
            case "safesearch": .safesearch
            case "ytrestricted": .ytrestricted
            case "isolate": .isolate
            case "noisolate": .noisolate
            case "override": .override
            case "l4_override": .l4Override
            case "egress": .egress
            case "resolve": .resolve
            case "quarantine": .quarantine
            case "redirect": .redirect
            case "forward": .forward
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .allow: "allow"
        case .block: "block"
        case .scan: "scan"
        case .noscan: "noscan"
        case .safesearch: "safesearch"
        case .ytrestricted: "ytrestricted"
        case .isolate: "isolate"
        case .noisolate: "noisolate"
        case .override: "override"
        case .l4Override: "l4_override"
        case .egress: "egress"
        case .resolve: "resolve"
        case .quarantine: "quarantine"
        case .redirect: "redirect"
        case .forward: "forward"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Filters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "dns": .dns
            case "l4": .l4
            case "egress": .egress
            case "dns_resolver": .dnsResolver
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .dns: "dns"
        case .l4: "l4"
        case .egress: "egress"
        case .dnsResolver: "dns_resolver"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case allow
        case block
        case scan
        case noscan
        case safesearch
        case ytrestricted
        case isolate
        case noisolate
        case override
        case l4Override
        case egress
        case resolve
        case quarantine
        case redirect
        case forward
        case other(String)
    }
}

extension CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace {
    public enum Filters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case dns
        case l4
        case egress
        case dnsResolver
        case other(String)
    }
}
