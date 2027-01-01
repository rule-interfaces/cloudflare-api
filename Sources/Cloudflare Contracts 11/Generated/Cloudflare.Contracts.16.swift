public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts11.Accounts.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gateways: Gateways.Interface, Sendable {
        public protocol Interface {
            var customDomains: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains { get }
            var datasets: CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets { get }
            var evaluations: CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations { get }
            var logs: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs { get }
            var modelAliases: CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases { get }
            var policies: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies { get }
            var policyDrafts: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts { get }
            var providerConfigs: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs { get }
            var routes: CloudflareContracts11.Accounts.AiGateway.Gateways.Routes { get }
            var url: CloudflareContracts11.Accounts.AiGateway.Gateways.Url { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Reply.List
            func create(accountId: String, _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply
            func get(accountId: String, gatewayId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply
            func replace(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply
            func delete(accountId: String, gatewayId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateGatewayReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateGatewayReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateGatewayReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateGatewayReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateGatewayReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateGatewayReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateGatewayReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateGatewayReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.search = search
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cacheInvalidateOnUpdate: Bool
        public var collectLogs: Bool
        public var id: String
        public var authentication: Bool?
        public var byokOnly: Bool?
        public var cacheTtl: Int64?
        public var dlp: Cloudflare.Dlp?
        public var guardrails: Cloudflare.Guardrails?
        public var logClassification: Bool?
        public var logManagement: Int64?
        public var logManagementStrategy: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.LogManagementStrategy?
        public var logpush: Bool?
        public var logpushPublicKey: String?
        public var multiproviderEnabled: Bool?
        public var otel: [Cloudflare.Otel]?
        public var rateLimitingInterval: Int64?
        public var rateLimitingLimit: Int64?
        public var rateLimitingTechnique: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RateLimitingTechnique?
        public var retryBackoff: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RetryBackoff?
        public var retryDelay: Int64?
        public var retryMaxAttempts: Int64?
        public var spendLimits: Cloudflare.SpendLimits?
        public var storeId: String?
        public var stripe: Cloudflare.Stripe?
        public var workersAiBillingMode: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.WorkersAiBillingMode?
        public var zdr: Bool?

        @inline(never)
        public init(
            cacheInvalidateOnUpdate: Bool,
            collectLogs: Bool,
            id: String,
            authentication: Bool? = nil,
            byokOnly: Bool? = nil,
            cacheTtl: Int64? = nil,
            dlp: Cloudflare.Dlp? = nil,
            guardrails: Cloudflare.Guardrails? = nil,
            logClassification: Bool? = nil,
            logManagement: Int64? = nil,
            logManagementStrategy: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.LogManagementStrategy? = nil,
            logpush: Bool? = nil,
            logpushPublicKey: String? = nil,
            multiproviderEnabled: Bool? = nil,
            otel: [Cloudflare.Otel]? = nil,
            rateLimitingInterval: Int64? = nil,
            rateLimitingLimit: Int64? = nil,
            rateLimitingTechnique: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RateLimitingTechnique? = nil,
            retryBackoff: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RetryBackoff? = nil,
            retryDelay: Int64? = nil,
            retryMaxAttempts: Int64? = nil,
            spendLimits: Cloudflare.SpendLimits? = nil,
            storeId: String? = nil,
            stripe: Cloudflare.Stripe? = nil,
            workersAiBillingMode: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.WorkersAiBillingMode? = nil,
            zdr: Bool? = nil
        ) {
            self.cacheInvalidateOnUpdate = cacheInvalidateOnUpdate
            self.collectLogs = collectLogs
            self.id = id
            self.authentication = authentication
            self.byokOnly = byokOnly
            self.cacheTtl = cacheTtl
            self.dlp = dlp
            self.guardrails = guardrails
            self.logClassification = logClassification
            self.logManagement = logManagement
            self.logManagementStrategy = logManagementStrategy
            self.logpush = logpush
            self.logpushPublicKey = logpushPublicKey
            self.multiproviderEnabled = multiproviderEnabled
            self.otel = otel
            self.rateLimitingInterval = rateLimitingInterval
            self.rateLimitingLimit = rateLimitingLimit
            self.rateLimitingTechnique = rateLimitingTechnique
            self.retryBackoff = retryBackoff
            self.retryDelay = retryDelay
            self.retryMaxAttempts = retryMaxAttempts
            self.spendLimits = spendLimits
            self.storeId = storeId
            self.stripe = stripe
            self.workersAiBillingMode = workersAiBillingMode
            self.zdr = zdr
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cacheInvalidateOnUpdate: Bool
        public var collectLogs: Bool
        public var authentication: Bool?
        public var byokOnly: Bool?
        public var cacheTtl: Int64?
        public var dlp: Cloudflare.Dlp?
        public var guardrails: Cloudflare.Guardrails?
        public var logClassification: Bool?
        public var logManagement: Int64?
        public var logManagementStrategy: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.LogManagementStrategy?
        public var logpush: Bool?
        public var logpushPublicKey: String?
        public var multiproviderEnabled: Bool?
        public var otel: [Cloudflare.Otel]?
        public var rateLimitingInterval: Int64?
        public var rateLimitingLimit: Int64?
        public var rateLimitingTechnique: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RateLimitingTechnique?
        public var retryBackoff: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RetryBackoff?
        public var retryDelay: Int64?
        public var retryMaxAttempts: Int64?
        public var spendLimits: Cloudflare.SpendLimits?
        public var storeId: String?
        public var stripe: Cloudflare.Stripe?
        public var workersAiBillingMode: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.WorkersAiBillingMode?
        public var zdr: Bool?

        @inline(never)
        public init(
            cacheInvalidateOnUpdate: Bool,
            collectLogs: Bool,
            authentication: Bool? = nil,
            byokOnly: Bool? = nil,
            cacheTtl: Int64? = nil,
            dlp: Cloudflare.Dlp? = nil,
            guardrails: Cloudflare.Guardrails? = nil,
            logClassification: Bool? = nil,
            logManagement: Int64? = nil,
            logManagementStrategy: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.LogManagementStrategy? = nil,
            logpush: Bool? = nil,
            logpushPublicKey: String? = nil,
            multiproviderEnabled: Bool? = nil,
            otel: [Cloudflare.Otel]? = nil,
            rateLimitingInterval: Int64? = nil,
            rateLimitingLimit: Int64? = nil,
            rateLimitingTechnique: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RateLimitingTechnique? = nil,
            retryBackoff: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RetryBackoff? = nil,
            retryDelay: Int64? = nil,
            retryMaxAttempts: Int64? = nil,
            spendLimits: Cloudflare.SpendLimits? = nil,
            storeId: String? = nil,
            stripe: Cloudflare.Stripe? = nil,
            workersAiBillingMode: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.WorkersAiBillingMode? = nil,
            zdr: Bool? = nil
        ) {
            self.cacheInvalidateOnUpdate = cacheInvalidateOnUpdate
            self.collectLogs = collectLogs
            self.authentication = authentication
            self.byokOnly = byokOnly
            self.cacheTtl = cacheTtl
            self.dlp = dlp
            self.guardrails = guardrails
            self.logClassification = logClassification
            self.logManagement = logManagement
            self.logManagementStrategy = logManagementStrategy
            self.logpush = logpush
            self.logpushPublicKey = logpushPublicKey
            self.multiproviderEnabled = multiproviderEnabled
            self.otel = otel
            self.rateLimitingInterval = rateLimitingInterval
            self.rateLimitingLimit = rateLimitingLimit
            self.rateLimitingTechnique = rateLimitingTechnique
            self.retryBackoff = retryBackoff
            self.retryDelay = retryDelay
            self.retryMaxAttempts = retryMaxAttempts
            self.spendLimits = spendLimits
            self.storeId = storeId
            self.stripe = stripe
            self.workersAiBillingMode = workersAiBillingMode
            self.zdr = zdr
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result12]
        public var success: Bool

        public init(result: [Cloudflare.Result12], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.LogManagementStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STOP_INSERTING": .stopInserting
            case "DELETE_OLDEST": .deleteOldest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopInserting: "STOP_INSERTING"
        case .deleteOldest: "DELETE_OLDEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RateLimitingTechnique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RetryBackoff {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "constant": .constant
            case "linear": .linear
            case "exponential": .exponential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .constant: "constant"
        case .linear: "linear"
        case .exponential: "exponential"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.WorkersAiBillingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postpaid": .postpaid
            case "unified": .unified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postpaid: "postpaid"
        case .unified: "unified"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create {
    public enum LogManagementStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopInserting
        case deleteOldest
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create {
    public enum RateLimitingTechnique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create {
    public enum RetryBackoff: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case constant
        case linear
        case exponential
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create {
    public enum WorkersAiBillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postpaid
        case unified
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.LogManagementStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STOP_INSERTING": .stopInserting
            case "DELETE_OLDEST": .deleteOldest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopInserting: "STOP_INSERTING"
        case .deleteOldest: "DELETE_OLDEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RateLimitingTechnique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RetryBackoff {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "constant": .constant
            case "linear": .linear
            case "exponential": .exponential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .constant: "constant"
        case .linear: "linear"
        case .exponential: "exponential"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.WorkersAiBillingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postpaid": .postpaid
            case "unified": .unified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postpaid: "postpaid"
        case .unified: "unified"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace {
    public enum LogManagementStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopInserting
        case deleteOldest
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace {
    public enum RateLimitingTechnique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace {
    public enum RetryBackoff: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case constant
        case linear
        case exponential
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace {
    public enum WorkersAiBillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postpaid
        case unified
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoggingState: LoggingState.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigGetLoggingStateReply
            func update(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigGetLoggingStateReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.LoggingState: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.LoggingState.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/logging-state"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigGetLoggingStateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigGetLoggingStateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.LoggingState.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-gateway/logging-state"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigGetLoggingStateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigGetLoggingStateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var billing: CloudflareContracts11.Accounts.AiGateway.Billing { get }
            var customProviders: CloudflareContracts11.Accounts.AiGateway.CustomProviders { get }
            var evaluationTypes: CloudflareContracts11.Accounts.AiGateway.EvaluationTypes { get }
            var gateways: CloudflareContracts11.Accounts.AiGateway.Gateways { get }
            var loggingState: CloudflareContracts11.Accounts.AiGateway.LoggingState { get }
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway: HTTP.Interface {}
