public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts11.Accounts.AgentMemory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var profiles: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceCreateReply
            func get(accountId: String, namespaceName: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceCreateReply
            func delete(accountId: String, namespaceName: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        HTTP.Query.form(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        HTTP.Body.json(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryNamespaceCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryNamespaceCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryNamespaceCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryNamespaceCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "agent-memory/namespaces"
        \.namespaceName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AgentMemoryNamespaceDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AgentMemoryNamespaceDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var order: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Order?
        public var direction: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Direction?
        public var cursor: String?

        public init(
            perPage: Int64? = nil,
            order: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Direction? = nil,
            cursor: String? = nil
        ) {
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: [Cloudflare.Result9]
        public let success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo8?

        public init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: [Cloudflare.Result9], resultInfo: Cloudflare.ResultInfo8? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors7],
            messages: [Cloudflare.Errors7],
            result: [Cloudflare.Result9],
            success: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo8?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List.Success {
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

extension CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentMemory: AgentMemory.Interface, Sendable {
        public protocol Interface {
            var namespaces: CloudflareContracts11.Accounts.AgentMemory.Namespaces { get }
        }
    }
}

extension CloudflareContracts11.Accounts.AgentMemory: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditBalance: CreditBalance.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetCreditBalanceResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.CreditBalance: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.CreditBalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/credit-balance"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetCreditBalanceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetCreditBalanceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvoiceHistory: InvoiceHistory.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetInvoiceHistoryResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/invoice-history"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetInvoiceHistoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetInvoiceHistoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery.TypeValue?

        public init(type: CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case all
        case manual
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvoicePreview: InvoicePreview.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetInvoicePreviewResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoicePreview: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.InvoicePreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/invoice-preview"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetInvoicePreviewResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetInvoicePreviewResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpendingLimit: SpendingLimit.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetSpendingLimitResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingSetSpendingLimitResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingDeleteSpendingLimitResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/spending-limit"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetSpendingLimitResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetSpendingLimitResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/spending-limit"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingSetSpendingLimitResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingSetSpendingLimitResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/spending-limit"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingDeleteSpendingLimitResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingDeleteSpendingLimitResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var duration: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Duration
        public var strategy: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Strategy

        public init(
            amount: Int64,
            duration: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Duration,
            strategy: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Strategy
        ) {
            self.amount = amount
            self.duration = duration
            self.strategy = strategy
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Strategy {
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

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupConfigResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingSetTopupConfigResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingDeleteTopupConfigResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetTopupConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetTopupConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/config"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingSetTopupConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingSetTopupConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingDeleteTopupConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingDeleteTopupConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.Object)
        indirect case consentVersion(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.ConsentVersion)
        case other(JSON)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["threshold", "amount", "payment_method_id", "setup_idempotency_key", "consent_version"]) {
                    return .consentVersion(try CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.ConsentVersion.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["threshold", "amount"]) {
                    return .object(try CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.Object.coder.json(value)
                case .consentVersion(let value): try CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody.ConsentVersion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var threshold: Int64

        public init(amount: Int64, threshold: Int64) {
            self.amount = amount
            self.threshold = threshold
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsentVersion: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var consentVersion: String
        public var paymentMethodId: String
        public var setupIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var threshold: Int64
        public var contractVersion: Int64?
        public var setupIntentId: String?

        public init(
            amount: Int64,
            consentVersion: String,
            paymentMethodId: String,
            setupIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            threshold: Int64,
            contractVersion: Int64? = nil,
            setupIntentId: String? = nil
        ) {
            self.amount = amount
            self.consentVersion = consentVersion
            self.paymentMethodId = paymentMethodId
            self.setupIdempotencyKey = setupIdempotencyKey
            self.threshold = threshold
            self.contractVersion = contractVersion
            self.setupIntentId = setupIntentId
        }
    }
}
