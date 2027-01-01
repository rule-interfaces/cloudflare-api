public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_4122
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

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eligibility: Eligibility.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupEligibilityV2Response
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupEligibilityResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/eligibility"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetTopupEligibilityV2Response.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetTopupEligibilityV2Response.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/eligibility"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetTopupEligibilityResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetTopupEligibilityResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contractVersion: Int64?
        public var paymentMethods: [CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create.PaymentMethods]?

        public init(contractVersion: Int64? = nil, paymentMethods: [CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create.PaymentMethods]? = nil) {
            self.contractVersion = contractVersion
            self.paymentMethods = paymentMethods
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethods: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var lastFour: String?
        public var type: String?

        public init(default: Bool? = nil, lastFour: String? = nil, type: String? = nil) {
            self.`default` = `default`
            self.lastFour = lastFour
            self.type = type
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupLimitsResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Limits: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/limits"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetTopupLimitsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetTopupLimitsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingTopupStatusResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup/status"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingTopupStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingTopupStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentIntentId: String

        public init(paymentIntentId: String) {
            self.paymentIntentId = paymentIntentId
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topup: Topup.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config { get }
            var eligibility: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility { get }
            var limits: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Limits { get }
            var status: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingCreateTopupResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/topup"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingCreateTopupResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingCreateTopupResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var paymentMethodId: String?

        public init(amount: Int64, paymentMethodId: String? = nil) {
            self.amount = amount
            self.paymentMethodId = paymentMethodId
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageHistory: UsageHistory.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetUsageHistoryResponse
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/billing/usage-history"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigBillingGetUsageHistoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigBillingGetUsageHistoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var valueGroupingWindow: CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery.ValueGroupingWindow
        public var startTime: Double?
        public var endTime: Double?

        public init(valueGroupingWindow: CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery.ValueGroupingWindow, startTime: Double? = nil, endTime: Double? = nil) {
            self.valueGroupingWindow = valueGroupingWindow
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery.ValueGroupingWindow {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery {
    public enum ValueGroupingWindow: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case hour
    }
}

extension CloudflareContracts11.Accounts.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var creditBalance: CloudflareContracts11.Accounts.AiGateway.Billing.CreditBalance { get }
            var invoiceHistory: CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory { get }
            var invoicePreview: CloudflareContracts11.Accounts.AiGateway.Billing.InvoicePreview { get }
            var spendingLimit: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit { get }
            var topup: CloudflareContracts11.Accounts.AiGateway.Billing.Topup { get }
            var usageHistory: CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory { get }
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Billing: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Costs: Costs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply
            func get(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply
            func update(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply
            func delete(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers/costs"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers/costs"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderCostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderCostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers/costs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderCostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderCostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers/costs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderCostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderCostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/custom-providers/costs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateAccountProviderCostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateAccountProviderCostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var enable: Bool?
        public var accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery.ModelRule?
        public var costType: String?
        public var search: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            enable: Bool? = nil,
            accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery.ModelRule? = nil,
            costType: String? = nil,
            search: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.enable = enable
            self.accountProviderId = accountProviderId
            self.modelRule = modelRule
            self.costType = costType
            self.search = search
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var model: String
        public var costIn: Double?
        public var costOut: Double?
        public var costType: String?
        public var enable: Bool?
        public var modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create.ModelRule?
        public var tokenPricing: Cloudflare.TokenPricing?

        public init(
            accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            model: String,
            costIn: Double? = nil,
            costOut: Double? = nil,
            costType: String? = nil,
            enable: Bool? = nil,
            modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create.ModelRule? = nil,
            tokenPricing: Cloudflare.TokenPricing? = nil
        ) {
            self.accountProviderId = accountProviderId
            self.model = model
            self.costIn = costIn
            self.costOut = costOut
            self.costType = costType
            self.enable = enable
            self.modelRule = modelRule
            self.tokenPricing = tokenPricing
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var costIn: Double?
        public var costOut: Double?
        public var costType: String?
        public var enable: Bool?
        public var model: String?
        public var modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update.ModelRule?
        public var tokenPricing: Cloudflare.TokenPricing?

        public init(
            costIn: Double? = nil,
            costOut: Double? = nil,
            costType: String? = nil,
            enable: Bool? = nil,
            model: String? = nil,
            modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update.ModelRule? = nil,
            tokenPricing: Cloudflare.TokenPricing? = nil
        ) {
            self.costIn = costIn
            self.costOut = costOut
            self.costType = costType
            self.enable = enable
            self.model = model
            self.modelRule = modelRule
            self.tokenPricing = tokenPricing
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result11]
        public var success: Bool

        public init(result: [Cloudflare.Result11], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery.ModelRule {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery {
    public enum ModelRule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case startsWith = "starts-with"
        case contains
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create.ModelRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "starts-with": .startsWith
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .startsWith: "starts-with"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create {
    public enum ModelRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case contains
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update.ModelRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "starts-with": .startsWith
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .startsWith: "starts-with"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update {
    public enum ModelRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case startsWith
        case contains
        case other(String)
    }
}
