public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts11.Accounts.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomProviders: CustomProviders.Interface, Sendable {
        public protocol Interface {
            var costs: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.CustomProviders.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply
            func get(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply
            func update(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply
            func delete(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.CustomProviders.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/ai-gateway/custom-providers/costs")
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var beta: Bool?
        public var enable: Bool?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, beta: Bool? = nil, enable: Bool? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.beta = beta
            self.enable = enable
            self.search = search
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var name: String
        public var slug: String
        public var beta: Bool?
        public var curlExample: String?
        public var description: String?
        public var enable: Bool?
        public var headers: String?
        public var jsExample: String?
        public var link: String?
        public var position: Int64?

        public init(
            baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            name: String,
            slug: String,
            beta: Bool? = nil,
            curlExample: String? = nil,
            description: String? = nil,
            enable: Bool? = nil,
            headers: String? = nil,
            jsExample: String? = nil,
            link: String? = nil,
            position: Int64? = nil
        ) {
            self.baseUrl = baseUrl
            self.name = name
            self.slug = slug
            self.beta = beta
            self.curlExample = curlExample
            self.description = description
            self.enable = enable
            self.headers = headers
            self.jsExample = jsExample
            self.link = link
            self.position = position
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var beta: Bool?
        public var curlExample: String?
        public var description: String?
        public var enable: Bool?
        public var headers: String?
        public var jsExample: String?
        public var link: String?
        public var logo: String?
        public var name: String?
        public var position: Int64?
        public var slug: String?

        public init(
            baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            beta: Bool? = nil,
            curlExample: String? = nil,
            description: String? = nil,
            enable: Bool? = nil,
            headers: String? = nil,
            jsExample: String? = nil,
            link: String? = nil,
            logo: String? = nil,
            name: String? = nil,
            position: Int64? = nil,
            slug: String? = nil
        ) {
            self.baseUrl = baseUrl
            self.beta = beta
            self.curlExample = curlExample
            self.description = description
            self.enable = enable
            self.headers = headers
            self.jsExample = jsExample
            self.link = link
            self.logo = logo
            self.name = name
            self.position = position
            self.slug = slug
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result10]
        public var success: Bool

        public init(result: [Cloudflare.Result10], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "baseUrl": baseUrl as Any,
                "name": name as Any,
                "slug": slug as Any,
                "beta": beta as Any,
                "curlExample": curlExample as Any,
                "description": description as Any,
                "enable": enable as Any,
                "headers": headers.map { _ in "hidden" } as Any,
                "jsExample": jsExample as Any,
                "link": link as Any,
                "position": position as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "baseUrl": baseUrl as Any,
                "beta": beta as Any,
                "curlExample": curlExample as Any,
                "description": description as Any,
                "enable": enable as Any,
                "headers": headers.map { _ in "hidden" } as Any,
                "jsExample": jsExample as Any,
                "link": link as Any,
                "logo": logo as Any,
                "name": name as Any,
                "position": position as Any,
                "slug": slug as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EvaluationTypes: EvaluationTypes.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/evaluation-types"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var orderBy: String?
        public var orderByDirection: CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery.OrderByDirection?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            orderBy: String? = nil,
            orderByDirection: CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery.OrderByDirection? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List.Result], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery.OrderByDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery {
    public enum OrderByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var enable: Bool
        public var id: String
        public var mandatory: Bool
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var type: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            enable: Bool,
            id: String,
            mandatory: Bool,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            type: String
        ) {
            self.createdAt = createdAt
            self.description = description
            self.enable = enable
            self.id = id
            self.mandatory = mandatory
            self.modifiedAt = modifiedAt
            self.name = name
            self.type = type
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomDomains: CustomDomains.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.List
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create
            func get(accountId: String, gatewayId: String, hostname: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigFetchCustomDomainReply
            func delete(accountId: String, gatewayId: String, hostname: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigFetchCustomDomainReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "custom-domains"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "custom-domains"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "custom-domains"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigFetchCustomDomainReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigFetchCustomDomainReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "custom-domains"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigFetchCustomDomainReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigFetchCustomDomainReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery.Status?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery.Status? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
            self.search = search
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var zoneId: String
        @Named("minTLS")
        public var minTls: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create.MinTLS?

        public init(domain: String, zoneId: String, minTls: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create.MinTLS? = nil) {
            self.domain = domain
            self.zoneId = zoneId
            self.minTls = minTls
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result13]
        public var success: Bool

        public init(result: [Cloudflare.Result13], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result
        public let success: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Success

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result,
            success: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initializing
        case pendingDcv = "pending_dcv"
        case active
        case blocked
        case error
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create.MinTLS {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0": ._10
            case "1.1": ._11
            case "1.2": ._12
            case "1.3": ._13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10: "1.0"
        case ._11: "1.1"
        case ._12: "1.2"
        case ._13: "1.3"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_dcv": .pendingDcv
            case "active": .active
            case "blocked": .blocked
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDcv: "pending_dcv"
        case .active: "active"
        case .blocked: "blocked"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDcv
        case active
        case blocked
        case error
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Success {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cnameTarget: String
        public var createdAt: Int64
        public var gatewayId: String
        public var hostname: String
        public var modifiedAt: Int64
        public var status: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result.Status

        public init(
            cnameTarget: String,
            createdAt: Int64,
            gatewayId: String,
            hostname: String,
            modifiedAt: Int64,
            status: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create.Result.Status
        ) {
            self.cnameTarget = cnameTarget
            self.createdAt = createdAt
            self.gatewayId = gatewayId
            self.hostname = hostname
            self.modifiedAt = modifiedAt
            self.status = status
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
