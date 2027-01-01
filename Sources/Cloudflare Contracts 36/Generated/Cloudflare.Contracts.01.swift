public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_6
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

extension CloudflareContracts36.Zones.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Colos: Colos.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZoneAnalyticsApiColoResponse
        }
    }
}

extension CloudflareContracts36.Zones.Analytics.Colos: HTTP.Interface {}

extension CloudflareContracts36.Zones.Analytics.Colos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "analytics/colos"
        HTTP.Query.form(CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneAnalyticsApiColoResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneAnalyticsApiColoResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Analytics.Colos {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Analytics.Colos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var until: Cloudflare.ZoneAnalyticsApiUntilForm?
        public var since: CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery.Since?
        public var continuous: Bool?

        public init(until: Cloudflare.ZoneAnalyticsApiUntilForm? = nil, since: CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery.Since? = nil, continuous: Bool? = nil) {
            self.until = until
            self.since = since
            self.continuous = continuous
        }
    }
}

extension CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery.Since {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Int64.fields, node) { return .integer(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZoneAnalyticsApiDashboardResponse
        }
    }
}

extension CloudflareContracts36.Zones.Analytics.Dashboard: HTTP.Interface {}

extension CloudflareContracts36.Zones.Analytics.Dashboard.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "analytics/dashboard"
        HTTP.Query.form(CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneAnalyticsApiDashboardResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneAnalyticsApiDashboardResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Analytics.Dashboard {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Analytics.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var until: Cloudflare.ZoneAnalyticsApiUntilForm?
        public var since: CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery.Since?
        public var continuous: Bool?

        public init(until: Cloudflare.ZoneAnalyticsApiUntilForm? = nil, since: CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery.Since? = nil, continuous: Bool? = nil) {
            self.until = until
            self.since = since
            self.continuous = continuous
        }
    }
}

extension CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery.Since {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Int64.fields, node) { return .integer(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Analytics.Latency {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Colos: Colos.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ArgoAnalyticsResponseSingle
        }
    }
}

extension CloudflareContracts36.Zones.Analytics.Latency.Colos: HTTP.Interface {}

extension CloudflareContracts36.Zones.Analytics.Latency.Colos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "analytics/latency/colos"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArgoAnalyticsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArgoAnalyticsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latency: Latency.Interface, Sendable {
        public protocol Interface {
            var colos: CloudflareContracts36.Zones.Analytics.Latency.Colos { get }
            func get(zoneId: String, _ query: CloudflareContracts36.Zones.Analytics.Latency.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.ArgoAnalyticsResponseSingle
        }
    }
}

extension CloudflareContracts36.Zones.Analytics.Latency: HTTP.Interface {}

extension CloudflareContracts36.Zones.Analytics.Latency.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "analytics/latency"
        HTTP.Query.form(CloudflareContracts36.Zones.Analytics.Latency.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArgoAnalyticsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArgoAnalyticsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Analytics.Latency {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Analytics.Latency.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bins: String?

        public init(bins: String? = nil) {
            self.bins = bins
        }
    }
}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var colos: CloudflareContracts36.Zones.Analytics.Colos { get }
            var dashboard: CloudflareContracts36.Zones.Analytics.Dashboard { get }
            var latency: CloudflareContracts36.Zones.Analytics.Latency { get }
        }
    }
}

extension CloudflareContracts36.Zones.Analytics: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts36.Zones.ApiGateway.Configuration.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldConfigurationSingleResponse
            func replace(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Configuration.Request.ReplaceQuery,
                _ request: CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldConfigurationSingleResponse
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/configuration"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Configuration.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldConfigurationSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldConfigurationSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/configuration"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Configuration.Request.ReplaceQuery.self)
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldConfigurationSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldConfigurationSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var normalize: Bool?

        public init(normalize: Bool? = nil) {
            self.normalize = normalize
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var normalize: Bool?

        public init(normalize: Bool? = nil) {
            self.normalize = normalize
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authIdCharacteristics: [CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace.AuthIdCharacteristics]

        public init(authIdCharacteristics: [CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace.AuthIdCharacteristics]) {
            self.authIdCharacteristics = authIdCharacteristics
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace.AuthIdCharacteristics {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jwt") { return .apiShieldAuthIdCharacteristicJwtClaim(try Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type", "name"]) { return .apiShieldAuthIdCharacteristic(try Cloudflare.ApiShieldAuthIdCharacteristic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldAuthIdCharacteristic(let value): try Cloudflare.ApiShieldAuthIdCharacteristic.coder.json(value)
                case .apiShieldAuthIdCharacteristicJwtClaim(let value): try Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace {
    public enum AuthIdCharacteristics: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldAuthIdCharacteristic(Cloudflare.ApiShieldAuthIdCharacteristic)
        indirect case apiShieldAuthIdCharacteristicJwtClaim(Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim)
        case other(JSON)
    }
}
