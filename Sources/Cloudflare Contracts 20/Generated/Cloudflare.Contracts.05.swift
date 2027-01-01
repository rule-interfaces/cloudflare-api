public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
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

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection5
            func create(accountId: String, _ request: CloudflareContracts20.Accounts.Gateway.Locations.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse3
            func get(accountId: String, locationId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse3
            func replace(
                accountId: String,
                locationId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Locations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse3
            func delete(accountId: String, locationId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/locations"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/locations"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Locations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/locations"
        \.locationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/locations"
        \.locationId
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Locations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/locations"
        \.locationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: [String]?
        public var search: String?
        public var orderBy: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.Direction?

        public init(
            filter: [String]? = nil,
            search: String? = nil,
            orderBy: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.Direction? = nil
        ) {
            self.filter = filter
            self.search = search
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var clientDefault: Bool?
        public var dns64Enabled: Bool?
        public var dnsDestinationIpsId: String?
        public var ecsSupport: Bool?
        public var endpoints: Cloudflare.ZeroTrustGatewayEndpoints?
        public var maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl?
        public var networks: [Cloudflare.ZeroTrustGatewayIpv4Network]?

        public init(
            name: String,
            clientDefault: Bool? = nil,
            dns64Enabled: Bool? = nil,
            dnsDestinationIpsId: String? = nil,
            ecsSupport: Bool? = nil,
            endpoints: Cloudflare.ZeroTrustGatewayEndpoints? = nil,
            maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl? = nil,
            networks: [Cloudflare.ZeroTrustGatewayIpv4Network]? = nil
        ) {
            self.name = name
            self.clientDefault = clientDefault
            self.dns64Enabled = dns64Enabled
            self.dnsDestinationIpsId = dnsDestinationIpsId
            self.ecsSupport = ecsSupport
            self.endpoints = endpoints
            self.maxTtl = maxTtl
            self.networks = networks
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var clientDefault: Bool?
        public var dns64Enabled: Bool?
        public var dnsDestinationIpsId: String?
        public var ecsSupport: Bool?
        public var endpoints: Cloudflare.ZeroTrustGatewayEndpoints?
        public var maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl?
        public var networks: [Cloudflare.ZeroTrustGatewayIpv4Network]?

        public init(
            name: String,
            clientDefault: Bool? = nil,
            dns64Enabled: Bool? = nil,
            dnsDestinationIpsId: String? = nil,
            ecsSupport: Bool? = nil,
            endpoints: Cloudflare.ZeroTrustGatewayEndpoints? = nil,
            maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl? = nil,
            networks: [Cloudflare.ZeroTrustGatewayIpv4Network]? = nil
        ) {
            self.name = name
            self.clientDefault = clientDefault
            self.dns64Enabled = dns64Enabled
            self.dnsDestinationIpsId = dnsDestinationIpsId
            self.ecsSupport = ecsSupport
            self.endpoints = endpoints
            self.maxTtl = maxTtl
            self.networks = networks
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logging: Logging.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Logging: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Logging.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/logging"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Logging.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/logging"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Logging {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Logging.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var redactPii: Bool?
        public var settingsByRuleType: CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace.SettingsByRuleType?

        public init(redactPii: Bool? = nil, settingsByRuleType: CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace.SettingsByRuleType? = nil) {
            self.redactPii = redactPii
            self.settingsByRuleType = settingsByRuleType
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsByRuleType: Hashable, Sendable, JSON.Coded {
        public var dns: Cloudflare.ZeroTrustGatewayAccountLogOptions?
        public var http: Cloudflare.ZeroTrustGatewayAccountLogOptions?
        public var l4: Cloudflare.ZeroTrustGatewayAccountLogOptions?

        public init(dns: Cloudflare.ZeroTrustGatewayAccountLogOptions? = nil, http: Cloudflare.ZeroTrustGatewayAccountLogOptions? = nil, l4: Cloudflare.ZeroTrustGatewayAccountLogOptions? = nil) {
            self.dns = dns
            self.http = http
            self.l4 = l4
        }
    }
}
