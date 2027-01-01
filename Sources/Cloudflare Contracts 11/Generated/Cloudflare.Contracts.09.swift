public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_8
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Reply.List
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply
            func replace(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "datasets"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "datasets"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateDatasetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateDatasetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "datasets"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateDatasetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateDatasetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "datasets"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateDatasetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateDatasetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "datasets"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateDatasetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateDatasetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var name: String?
        public var enable: Bool?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, name: String? = nil, enable: Bool? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.name = name
            self.enable = enable
            self.search = search
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enable: Bool
        public var filters: [Cloudflare.Filters]
        public var name: String

        public init(enable: Bool, filters: [Cloudflare.Filters], name: String) {
            self.enable = enable
            self.filters = filters
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enable: Bool
        public var filters: [Cloudflare.Filters]
        public var name: String

        public init(enable: Bool, filters: [Cloudflare.Filters], name: String) {
            self.enable = enable
            self.filters = filters
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result14]
        public var success: Bool

        public init(result: [Cloudflare.Result14], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Reply.List
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateEvaluationsReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateEvaluationsReply
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateEvaluationsReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "evaluations"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "evaluations"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateEvaluationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateEvaluationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "evaluations"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateEvaluationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateEvaluationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "evaluations"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateEvaluationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateEvaluationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var name: String?
        public var processed: Bool?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, name: String? = nil, processed: Bool? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.name = name
            self.processed = processed
            self.search = search
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var datasetIds: [String]
        public var evaluationTypeIds: [String]
        public var name: String

        public init(datasetIds: [String], evaluationTypeIds: [String], name: String) {
            self.datasetIds = datasetIds
            self.evaluationTypeIds = evaluationTypeIds
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result15]
        public var success: Bool

        public init(result: [Cloudflare.Result15], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> JSON
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Request: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Request.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "logs"
        \.id
        "request"
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Response: Response.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> JSON
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Response: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Response.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "logs"
        \.id
        "response"
    }
}
