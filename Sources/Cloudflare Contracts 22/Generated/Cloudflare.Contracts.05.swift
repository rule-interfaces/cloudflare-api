public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, previewId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResultResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Preview: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/preview"
        \.previewId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingPreviewResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingPreviewResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regions: Regions.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.Regions.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection
            func get(accountId: String, regionId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasSingleResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Regions: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Regions.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/regions"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.Regions.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Regions.GetAccountIdRegionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/regions"
        \.regionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Regions {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.Regions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var subdivisionCode: String?
        public var subdivisionCodeA2: String?
        public var countryCodeA2: String?

        public init(subdivisionCode: String? = nil, subdivisionCodeA2: String? = nil, countryCodeA2: String? = nil) {
            self.subdivisionCode = subdivisionCode
            self.subdivisionCodeA2 = subdivisionCodeA2
            self.countryCodeA2 = countryCodeA2
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/search"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var references: Cloudflare.Change<CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery.References>?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            query: String? = nil,
            references: Cloudflare.Change<CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery.References>? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.query = query
            self.references = references
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search {
    public enum Reply {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get.Success
        public var resultInfo: Cloudflare.LoadBalancingResultInfo
        public var result: Cloudflare.LoadBalancingSearch

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.LoadBalancingResultInfo, result: Cloudflare.LoadBalancingSearch) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get.Success,
            resultInfo: Cloudflare.LoadBalancingResultInfo,
            result: Cloudflare.LoadBalancingSearch
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery.References {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery {
    public enum References: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case empty = "*"
        case referral
        case referrer
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get.Success {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Usage: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/usage"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
