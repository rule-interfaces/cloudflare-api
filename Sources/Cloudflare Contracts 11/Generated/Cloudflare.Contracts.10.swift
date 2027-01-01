public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var request: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Request { get }
            var response: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Response { get }
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List
            func delete(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayLogsReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get
            func update(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "logs"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "logs"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.self).minimum(1, "filters") { $0.filters?.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeleteGatewayLogsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeleteGatewayLogsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "logs"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "logs"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigPatchGatewayLogReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigPatchGatewayLogReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs {
    public enum RequestValues {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var page: Int64?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderBy?
        public var orderByDirection: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderByDirection?
        public var filters: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters]?
        public var metaInfo: Bool?
        public var direction: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Direction?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minCost: Double?
        public var maxCost: Double?
        public var minTokensIn: Int64?
        public var maxTokensIn: Int64?
        public var minTokensOut: Int64?
        public var maxTokensOut: Int64?
        public var minTotalTokens: Int64?
        public var maxTotalTokens: Int64?
        public var minDuration: Double?
        public var maxDuration: Double?
        public var feedback: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Feedback?
        public var success: Bool?
        public var cached: Bool?
        public var model: String?
        public var modelType: String?
        public var provider: String?
        public var requestContentType: String?
        public var responseContentType: String?

        public init(
            search: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderBy? = nil,
            orderByDirection: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderByDirection? = nil,
            filters: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters]? = nil,
            metaInfo: Bool? = nil,
            direction: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Direction? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minCost: Double? = nil,
            maxCost: Double? = nil,
            minTokensIn: Int64? = nil,
            maxTokensIn: Int64? = nil,
            minTokensOut: Int64? = nil,
            maxTokensOut: Int64? = nil,
            minTotalTokens: Int64? = nil,
            maxTotalTokens: Int64? = nil,
            minDuration: Double? = nil,
            maxDuration: Double? = nil,
            feedback: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Feedback? = nil,
            success: Bool? = nil,
            cached: Bool? = nil,
            model: String? = nil,
            modelType: String? = nil,
            provider: String? = nil,
            requestContentType: String? = nil,
            responseContentType: String? = nil
        ) {
            self.search = search
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.filters = filters
            self.metaInfo = metaInfo
            self.direction = direction
            self.startDate = startDate
            self.endDate = endDate
            self.minCost = minCost
            self.maxCost = maxCost
            self.minTokensIn = minTokensIn
            self.maxTokensIn = maxTokensIn
            self.minTokensOut = minTokensOut
            self.maxTokensOut = maxTokensOut
            self.minTotalTokens = minTotalTokens
            self.maxTotalTokens = maxTotalTokens
            self.minDuration = minDuration
            self.maxDuration = maxDuration
            self.feedback = feedback
            self.success = success
            self.cached = cached
            self.model = model
            self.modelType = modelType
            self.provider = provider
            self.requestContentType = requestContentType
            self.responseContentType = responseContentType
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var orderBy: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderBy?
        public var orderByDirection: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderByDirection?
        public var filters: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters]?
        public var limit: Int64?

        public init(
            orderBy: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderBy? = nil,
            orderByDirection: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderByDirection? = nil,
            filters: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters]? = nil,
            limit: Int64? = nil
        ) {
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.filters = filters
            self.limit = limit
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var feedback: Double?
        public var metadata: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update.Metadata]?
        public var score: Double?

        public init(feedback: Double? = nil, metadata: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update.Metadata]? = nil, score: Double? = nil) {
            self.feedback = feedback
            self.metadata = metadata
            self.score = score
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List.Result]
        public var resultInfo: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List.ResultInfo
        public var success: Bool

        public init(
            result: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List.Result],
            resultInfo: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List.ResultInfo,
            success: Bool
        ) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderByDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Key {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Operator {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters {
    public enum Key: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case createdAt = "created_at"
        case requestContentType = "request_content_type"
        case responseContentType = "response_content_type"
        case requestType = "request_type"
        case success
        case cached
        case provider
        case model
        case modelType = "model_type"
        case cost
        case tokens
        case tokensIn = "tokens_in"
        case tokensOut = "tokens_out"
        case duration
        case feedback
        case eventId = "event_id"
        case metadataKey = "metadata.key"
        case metadataValue = "metadata.value"
        case authentication
        case wholesale
        case compatibilityMode
        case dlpAction = "dlp_action"
        case userAgent = "user_agent"
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters {
    public enum Operator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
        case contains
        case lt
        case gt
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case flag(Bool)
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Feedback {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number2(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number3(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .number2(let value): try Double.fields.serialize(value, into: &node)
                case .number3(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case provider
        case model
        case modelType = "model_type"
        case success
        case cached
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery {
    public enum OrderByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var key: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Key
        public var `operator`: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Operator
        public var value: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Value]

        public init(
            key: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Key,
            operator: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Operator,
            value: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters.Value]
        ) {
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery {
    public indirect enum Feedback: Hashable, Sendable, Form.Coded {
        case number(Double)
        case number2(Double)
        case number3(Double)
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cached: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var duration: Int64
        public var id: String
        public var model: String
        public var path: String
        public var provider: String
        public var success: Bool
        public var collectLogPayload: Bool?
        public var cost: Double?
        public var customCost: Bool?
        public var metadata: String?
        public var modelType: String?
        public var requestContentType: String?
        public var requestType: String?
        public var responseContentType: String?
        public var statusCode: Int64?
        public var step: Int64?
        public var tokensIn: Int64?
        public var tokensOut: Int64?

        public init(
            cached: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            duration: Int64,
            id: String,
            model: String,
            path: String,
            provider: String,
            success: Bool,
            collectLogPayload: Bool? = nil,
            cost: Double? = nil,
            customCost: Bool? = nil,
            metadata: String? = nil,
            modelType: String? = nil,
            requestContentType: String? = nil,
            requestType: String? = nil,
            responseContentType: String? = nil,
            statusCode: Int64? = nil,
            step: Int64? = nil,
            tokensIn: Int64? = nil,
            tokensOut: Int64? = nil
        ) {
            self.cached = cached
            self.createdAt = createdAt
            self.duration = duration
            self.id = id
            self.model = model
            self.path = path
            self.provider = provider
            self.success = success
            self.collectLogPayload = collectLogPayload
            self.cost = cost
            self.customCost = customCost
            self.metadata = metadata
            self.modelType = modelType
            self.requestContentType = requestContentType
            self.requestType = requestType
            self.responseContentType = responseContentType
            self.statusCode = statusCode
            self.step = step
            self.tokensIn = tokensIn
            self.tokensOut = tokensOut
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var maxCost: Double?
        public var maxDuration: Double?
        public var maxTokensIn: Int64?
        public var maxTokensOut: Int64?
        public var maxTotalTokens: Int64?
        public var minCost: Double?
        public var minDuration: Double?
        public var minTokensIn: Int64?
        public var minTokensOut: Int64?
        public var minTotalTokens: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var truncated: Bool?

        public init(
            count: Int64? = nil,
            maxCost: Double? = nil,
            maxDuration: Double? = nil,
            maxTokensIn: Int64? = nil,
            maxTokensOut: Int64? = nil,
            maxTotalTokens: Int64? = nil,
            minCost: Double? = nil,
            minDuration: Double? = nil,
            minTokensIn: Int64? = nil,
            minTokensOut: Int64? = nil,
            minTotalTokens: Int64? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            totalCount: Int64? = nil,
            truncated: Bool? = nil
        ) {
            self.count = count
            self.maxCost = maxCost
            self.maxDuration = maxDuration
            self.maxTokensIn = maxTokensIn
            self.maxTokensOut = maxTokensOut
            self.maxTotalTokens = maxTotalTokens
            self.minCost = minCost
            self.minDuration = minDuration
            self.minTokensIn = minTokensIn
            self.minTokensOut = minTokensOut
            self.minTotalTokens = minTotalTokens
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.truncated = truncated
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderByDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Key {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Operator {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters {
    public enum Key: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case createdAt = "created_at"
        case requestContentType = "request_content_type"
        case responseContentType = "response_content_type"
        case requestType = "request_type"
        case success
        case cached
        case provider
        case model
        case modelType = "model_type"
        case cost
        case tokens
        case tokensIn = "tokens_in"
        case tokensOut = "tokens_out"
        case duration
        case feedback
        case eventId = "event_id"
        case metadataKey = "metadata.key"
        case metadataValue = "metadata.value"
        case authentication
        case wholesale
        case compatibilityMode
        case dlpAction = "dlp_action"
        case userAgent = "user_agent"
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters {
    public enum Operator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
        case contains
        case lt
        case gt
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case flag(Bool)
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case provider
        case model
        case modelType = "model_type"
        case success
        case cached
        case cost
        case tokensIn = "tokens_in"
        case tokensOut = "tokens_out"
        case duration
        case feedback
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery {
    public enum OrderByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var key: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Key
        public var `operator`: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Operator
        public var value: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Value]

        public init(
            key: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Key,
            operator: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Operator,
            value: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters.Value]
        ) {
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cached: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var duration: Int64
        public var id: String
        public var model: String
        public var path: String
        public var provider: String
        public var success: Bool
        public var collectLogPayload: Bool?
        public var cost: Double?
        public var customCost: Bool?
        public var metadata: String?
        public var modelType: String?
        public var requestContentType: String?
        public var requestHead: String?
        public var requestHeadComplete: Bool?
        public var requestSize: Int64?
        public var requestType: String?
        public var responseContentType: String?
        public var responseHead: String?
        public var responseHeadComplete: Bool?
        public var responseSize: Int64?
        public var statusCode: Int64?
        public var step: Int64?
        public var tokensIn: Int64?
        public var tokensOut: Int64?

        public init(
            cached: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            duration: Int64,
            id: String,
            model: String,
            path: String,
            provider: String,
            success: Bool,
            collectLogPayload: Bool? = nil,
            cost: Double? = nil,
            customCost: Bool? = nil,
            metadata: String? = nil,
            modelType: String? = nil,
            requestContentType: String? = nil,
            requestHead: String? = nil,
            requestHeadComplete: Bool? = nil,
            requestSize: Int64? = nil,
            requestType: String? = nil,
            responseContentType: String? = nil,
            responseHead: String? = nil,
            responseHeadComplete: Bool? = nil,
            responseSize: Int64? = nil,
            statusCode: Int64? = nil,
            step: Int64? = nil,
            tokensIn: Int64? = nil,
            tokensOut: Int64? = nil
        ) {
            self.cached = cached
            self.createdAt = createdAt
            self.duration = duration
            self.id = id
            self.model = model
            self.path = path
            self.provider = provider
            self.success = success
            self.collectLogPayload = collectLogPayload
            self.cost = cost
            self.customCost = customCost
            self.metadata = metadata
            self.modelType = modelType
            self.requestContentType = requestContentType
            self.requestHead = requestHead
            self.requestHeadComplete = requestHeadComplete
            self.requestSize = requestSize
            self.requestType = requestType
            self.responseContentType = responseContentType
            self.responseHead = responseHead
            self.responseHeadComplete = responseHeadComplete
            self.responseSize = responseSize
            self.statusCode = statusCode
            self.step = step
            self.tokensIn = tokensIn
            self.tokensOut = tokensOut
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
