public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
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

extension CloudflareContracts36.Zones.ApiGateway.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery
            func update(zoneId: String, _ request: [String: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry]) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPatchDiscoveriesResponse
            func list(zoneId: String, discoveryId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId
            func update(
                zoneId: String,
                discoveryId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPatchDiscoveryResponse
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.ListZoneIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/discovery/operations"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.UpdateZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "api_gateway/discovery/operations"
        HTTP.Body.json([String: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldPatchDiscoveriesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldPatchDiscoveriesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.ListZoneIdDiscoveryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/discovery/operations"
        \.discoveryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.UpdateZoneIdDiscoveryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "api_gateway/discovery/operations"
        \.discoveryId
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldPatchDiscoveryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldPatchDiscoveryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var host: [String]?
        public var method: [String]?
        public var endpoint: String?
        public var direction: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Direction?
        public var order: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Order?
        public var diff: Bool?
        public var origin: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Origin?
        public var state: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.State?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            host: [String]? = nil,
            method: [String]? = nil,
            endpoint: String? = nil,
            direction: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Direction? = nil,
            order: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Order? = nil,
            diff: Bool? = nil,
            origin: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Origin? = nil,
            state: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.State? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.host = host
            self.method = method
            self.endpoint = endpoint
            self.direction = direction
            self.order = order
            self.diff = diff
            self.origin = origin
            self.state = state
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateZoneIdDiscoveryId: Hashable, Sendable, JSON.Coded {
        public var state: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId.State?

        public init(state: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId.State? = nil) {
            self.state = state
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListZoneIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery.Success
        public var result: [Cloudflare.ApiShieldDiscoveryOperation]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldDiscoveryOperation], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery.Success,
            result: [Cloudflare.ApiShieldDiscoveryOperation],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListZoneIdDiscoveryId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId.Success
        public var result: [Cloudflare.ApiShieldDiscoveryOperation]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldDiscoveryOperation], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId.Success,
            result: [Cloudflare.ApiShieldDiscoveryOperation],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Origin {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case host
        case method
        case endpoint
        case trafficStatsRequests = "traffic_stats.requests"
        case trafficStatsLastUpdated = "traffic_stats.last_updated"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery {
    public enum Origin: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ml = "ML"
        case sessionIdentifier = "SessionIdentifier"
        case labelDiscovery = "LabelDiscovery"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case review
        case saved
        case ignored
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "review": .review
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .review: "review"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case ignored
        case other(String)
    }
}

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var operations: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSchemaResponseDiscovery
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Discovery: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Discovery.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/discovery"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldSchemaResponseDiscovery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldSchemaResponseDiscovery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fallthrough: Fallthrough.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/expression-template/fallthrough"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hosts: [String]

        public init(hosts: [String]) {
            self.hosts = hosts
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create.Success
        public var result: Cloudflare.ApiShieldResponseExpressionTemplatesFallthrough

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldResponseExpressionTemplatesFallthrough) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create.Success,
            result: Cloudflare.ApiShieldResponseExpressionTemplatesFallthrough
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExpressionTemplate: ExpressionTemplate.Interface, Sendable {
        public protocol Interface {
            var `fallthrough`: CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough { get }
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate: HTTP.Interface {}
