public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Domain
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_6570
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
import JSON_IETF_RFC_6570
public import JSON_Macros

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            var managed: CloudflareContracts36.Zones.ApiGateway.Labels.Managed { get }
            var user: CloudflareContracts36.Zones.ApiGateway.Labels.User { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Order?
        public var direction: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Direction?
        public var source: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Source?
        public var filter: String?
        public var withMappedResourceCounts: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Direction? = nil,
            source: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Source? = nil,
            filter: String? = nil,
            withMappedResourceCounts: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.source = source
            self.filter = filter
            self.withMappedResourceCounts = withMappedResourceCounts
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List.Success
        public var result: [Cloudflare.ApiShieldFullLabel]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldFullLabel], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List.Success,
            result: [Cloudflare.ApiShieldFullLabel],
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case description
        case createdAt = "created_at"
        case lastUpdated = "last_updated"
        case mappedResourcesOperations = "mapped_resources.operations"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case managed
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Item: Item.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSingleOperationResponse
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Item: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Item.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations/item"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldSingleOperationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldSingleOperationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Item {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var host: Coder::Coder.Text<Domain::Domain>
        public var method: CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create.Method

        public init(
            endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            host: Coder::Coder.Text<Domain::Domain>,
            method: CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create.Method
        ) {
            self.endpoint = endpoint
            self.host = host
            self.method = method
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}
