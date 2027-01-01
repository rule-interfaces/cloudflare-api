public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpendPolicies: SpendPolicies.Interface, Sendable {
        public protocol Interface {
            var activity: CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity { get }
            var audit: CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.CreateHeaders, Cloudflare.BillingSpendPoliciesPolicyResponse>
            func get(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.GetHeaders, Cloudflare.BillingSpendPoliciesPolicyResponse>
            func replace(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.ReplaceHeaders,
                _ request: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.ReplaceHeaders, Cloudflare.BillingSpendPoliciesPolicyResponse>
            func delete(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyDeleteResponse
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies"
        HTTP.Body.json(CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.CreateHeaders.self), HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/billing/spend-policies/activity")
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.Action
        public var enabled: Bool
        public var name: String
        public var productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.ProductId
        public var thresholdCents: Int64
        public var notificationEmail: Coder::Coder.Text<Email::Email.Address>?

        public init(
            action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.Action,
            enabled: Bool,
            name: String,
            productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.ProductId,
            thresholdCents: Int64,
            notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.action = action
            self.enabled = enabled
            self.name = name
            self.productId = productId
            self.thresholdCents = thresholdCents
            self.notificationEmail = notificationEmail
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.Action
        public var enabled: Bool
        public var name: String
        public var productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.ProductId
        public var thresholdCents: Int64
        public var notificationEmail: Coder::Coder.Text<Email::Email.Address>?

        public init(
            action: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.Action,
            enabled: Bool,
            name: String,
            productId: CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.ProductId,
            thresholdCents: Int64,
            notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.action = action
            self.enabled = enabled
            self.name = name
            self.productId = productId
            self.thresholdCents = thresholdCents
            self.notificationEmail = notificationEmail
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies {
    public enum Reply {}
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notification": .notification
            case "usage_block": .usageBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notification: "notification"
        case .usageBlock: "usage_block"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create.ProductId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "durable_objects": .durableObjects
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .durableObjects: "durable_objects"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notification
        case usageBlock
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Create {
    public enum ProductId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case durableObjects
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.CreateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notification": .notification
            case "usage_block": .usageBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notification: "notification"
        case .usageBlock: "usage_block"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace.ProductId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "durable_objects": .durableObjects
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .durableObjects: "durable_objects"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notification
        case usageBlock
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.Replace {
    public enum ProductId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case durableObjects
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.ReplaceHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnpaidInvoice: UnpaidInvoice.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsUnpaidInvoicesResponseSingle
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.UnpaidInvoice: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.UnpaidInvoice.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/unpaid-invoice"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsUnpaidInvoicesResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsBillingUsageResponse
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Usage: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/usage"
        HTTP.Query.form(CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.UsageAnalyticsBillingUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.UsageAnalyticsBillingUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.Usage {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.Billing.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeDelta: CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery.TimeDelta?
        public var limit: Int64?
        public var filters: String?

        public init(
            metrics: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDelta: CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery.TimeDelta? = nil,
            limit: Int64? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
            self.limit = limit
            self.filters = filters
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.Billing.Usage.Request.ListQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case quarter
        case year
    }
}

extension CloudflareContracts14.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var badDebt: CloudflareContracts14.Accounts.Billing.BadDebt { get }
            var credits: CloudflareContracts14.Accounts.Billing.Credits { get }
            var history: CloudflareContracts14.Accounts.Billing.History { get }
            var profile: CloudflareContracts14.Accounts.Billing.Profile { get }
            var spendPolicies: CloudflareContracts14.Accounts.Billing.SpendPolicies { get }
            var unpaidInvoice: CloudflareContracts14.Accounts.Billing.UnpaidInvoice { get }
            var usage: CloudflareContracts14.Accounts.Billing.Usage { get }
        }
    }
}

extension CloudflareContracts14.Accounts.Billing: HTTP.Interface {}
