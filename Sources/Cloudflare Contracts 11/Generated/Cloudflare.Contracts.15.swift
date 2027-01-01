public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Coder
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                gatewayId: String,
                id: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get
            func create(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayDynamicRouteReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
        "deployments"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
        "deployments"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var versionId: String

        public init(versionId: String) {
            self.versionId = versionId
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get.Data
        public var success: Bool

        public init(data: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var deployments: [Cloudflare.Deployment]
        public var orderBy: String
        public var orderByDirection: String
        public var page: Int64
        public var perPage: Int64

        public init(deployments: [Cloudflare.Deployment], orderBy: String, orderByDirection: String, page: Int64, perPage: Int64) {
            self.deployments = deployments
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                gatewayId: String,
                id: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request.GetAccountIdGatewayIdIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery
            func create(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayDynamicRouteReply
            func get(
                accountId: String,
                gatewayId: String,
                id: String,
                versionId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.GetAccountIdGatewayIdIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
        "versions"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request.GetAccountIdGatewayIdIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
        "versions"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.GetAccountIdGatewayIdIdVersionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
        "versions"
        \.versionId
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdGatewayIdIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var elements: [Cloudflare.Elements2]

        public init(elements: [Cloudflare.Elements2]) {
            self.elements = elements
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdGatewayIdIdQuery: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery.Data
        public var success: Bool

        public init(data: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdGatewayIdIdVersionId: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Result
        public var success: Bool

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var orderBy: String
        public var orderByDirection: String
        public var page: Int64
        public var perPage: Int64
        public var versions: [Cloudflare.Version]

        public init(orderBy: String, orderByDirection: String, page: Int64, perPage: Int64, versions: [Cloudflare.Version]) {
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.page = page
            self.perPage = perPage
            self.versions = versions
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Result.Active {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Result {
    public enum Active: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var active: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Result.Active
        public var createdAt: String
        public var data: String
        public var elements: [Cloudflare.Elements]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var versionId: String
        public var isValid: Bool?

        public init(
            active: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId.Result.Active,
            createdAt: String,
            data: String,
            elements: [Cloudflare.Elements],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            versionId: String,
            isValid: Bool? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.data = data
            self.elements = elements
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.versionId = versionId
            self.isValid = isValid
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var deployments: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments { get }
            var versions: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions { get }
            func get(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.GetAccountIdGatewayIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPostGatewayDynamicRouteReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPostGatewayDynamicRouteReply
            func update(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.Update
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayDynamicRouteReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.GetAccountIdGatewayIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.GetAccountIdGatewayIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPostGatewayDynamicRouteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPostGatewayDynamicRouteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.GetAccountIdGatewayIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPostGatewayDynamicRouteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPostGatewayDynamicRouteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "routes"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdGatewayIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var elements: [Cloudflare.Elements2]
        public var name: String

        public init(elements: [Cloudflare.Elements2], name: String) {
            self.elements = elements
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdGatewayIdQuery: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery.Data
        public var success: Bool

        public init(data: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var route: Cloudflare.Routes
        public var success: Bool

        public init(route: Cloudflare.Routes, success: Bool) {
            self.route = route
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var orderBy: String
        public var orderByDirection: String
        public var page: Int64
        public var perPage: Int64
        public var routes: [Cloudflare.Routes]

        public init(orderBy: String, orderByDirection: String, page: Int64, perPage: Int64, routes: [Cloudflare.Routes]) {
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.page = page
            self.perPage = perPage
            self.routes = routes
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, gatewayId: String, provider: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Reply.Get
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Url: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "url"
        \.provider
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Url {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: String
        public var success: Bool

        public init(result: String, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}
