public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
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

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BadDebt: BadDebt.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBadDebtResponseSingle
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.BadDebt: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.BadDebt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/bad-debt"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBadDebtResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBadDebtResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountCreditsResponse
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Credits: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/credits"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsAccountCreditsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsAccountCreditsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.Billing.History.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountBillingHistoryCollection
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.History: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/history"
        HTTP.Query.form(CloudflareContracts14.Accounts.Billing.History.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsAccountBillingHistoryCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsAccountBillingHistoryCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.History {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.Billing.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethod: PaymentMethod.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentIntentResponseSingle
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.PaymentMethod: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.Profile.PaymentMethod.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "billing/profile/payment-method"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsPaymentIntentResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsPaymentIntentResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            var paymentMethod: CloudflareContracts14.Accounts.Billing.Profile.PaymentMethod { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle
            func create(accountId: String, _ request: CloudflareContracts14.Accounts.Billing.Profile.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle
            func replace(accountId: String, _ request: CloudflareContracts14.Accounts.Billing.Profile.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle
            func update(accountId: String, _ request: CloudflareContracts14.Accounts.Billing.Profile.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle
            func delete(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/profile"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBillingResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBillingResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "billing/profile"
        HTTP.Body.json(CloudflareContracts14.Accounts.Billing.Profile.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBillingResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBillingResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "billing/profile"
        HTTP.Body.json(CloudflareContracts14.Accounts.Billing.Profile.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBillingResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBillingResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "billing/profile"
        HTTP.Body.json(CloudflareContracts14.Accounts.Billing.Profile.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBillingResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBillingResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "billing/profile"
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.Billing.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var billingEmail: String?
        public var buyingRatePlan: String?
        public var captchaChallengeJwt: String?
        public var cfTurnstileResponse: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var firstName: String?
        public var hCaptchaResponse: String?
        public var lastName: String?
        public var preferredLocale: String?
        public var secondaryBillingEmail: String?
        public var state: String?
        public var taxIdType: String?
        public var telephone: String?
        public var vat: String?
        public var zipcode: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            billingEmail: String? = nil,
            buyingRatePlan: String? = nil,
            captchaChallengeJwt: String? = nil,
            cfTurnstileResponse: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            firstName: String? = nil,
            hCaptchaResponse: String? = nil,
            lastName: String? = nil,
            preferredLocale: String? = nil,
            secondaryBillingEmail: String? = nil,
            state: String? = nil,
            taxIdType: String? = nil,
            telephone: String? = nil,
            vat: String? = nil,
            zipcode: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.billingEmail = billingEmail
            self.buyingRatePlan = buyingRatePlan
            self.captchaChallengeJwt = captchaChallengeJwt
            self.cfTurnstileResponse = cfTurnstileResponse
            self.city = city
            self.company = company
            self.country = country
            self.firstName = firstName
            self.hCaptchaResponse = hCaptchaResponse
            self.lastName = lastName
            self.preferredLocale = preferredLocale
            self.secondaryBillingEmail = secondaryBillingEmail
            self.state = state
            self.taxIdType = taxIdType
            self.telephone = telephone
            self.vat = vat
            self.zipcode = zipcode
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var billingEmail: String?
        public var buyingRatePlan: String?
        public var captchaChallengeJwt: String?
        public var cfTurnstileResponse: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var firstName: String?
        public var hCaptchaResponse: String?
        public var lastName: String?
        public var preferredLocale: String?
        public var secondaryBillingEmail: String?
        public var state: String?
        public var taxIdType: String?
        public var telephone: String?
        public var vat: String?
        public var zipcode: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            billingEmail: String? = nil,
            buyingRatePlan: String? = nil,
            captchaChallengeJwt: String? = nil,
            cfTurnstileResponse: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            firstName: String? = nil,
            hCaptchaResponse: String? = nil,
            lastName: String? = nil,
            preferredLocale: String? = nil,
            secondaryBillingEmail: String? = nil,
            state: String? = nil,
            taxIdType: String? = nil,
            telephone: String? = nil,
            vat: String? = nil,
            zipcode: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.billingEmail = billingEmail
            self.buyingRatePlan = buyingRatePlan
            self.captchaChallengeJwt = captchaChallengeJwt
            self.cfTurnstileResponse = cfTurnstileResponse
            self.city = city
            self.company = company
            self.country = country
            self.firstName = firstName
            self.hCaptchaResponse = hCaptchaResponse
            self.lastName = lastName
            self.preferredLocale = preferredLocale
            self.secondaryBillingEmail = secondaryBillingEmail
            self.state = state
            self.taxIdType = taxIdType
            self.telephone = telephone
            self.vat = vat
            self.zipcode = zipcode
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var billingEmail: String?
        public var preferredLocale: String?
        public var secondaryBillingEmail: String?

        public init(billingEmail: String? = nil, preferredLocale: String? = nil, secondaryBillingEmail: String? = nil) {
            self.billingEmail = billingEmail
            self.preferredLocale = preferredLocale
            self.secondaryBillingEmail = secondaryBillingEmail
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyActivityResponse
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies/activity"
        HTTP.Query.form(CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyActivityResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyActivityResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var period: CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery.Period?
        public var cursor: String?

        public init(limit: Int64? = nil, period: CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery.Period? = nil, cursor: String? = nil) {
            self.limit = limit
            self.period = period
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery.Period {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.Request.ListQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case currentBillingCycle = "current_billing_cycle"
        case all
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audit: Audit.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyAuditResponse
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit: HTTP.Interface {}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "billing/spend-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "audit"
        HTTP.Query.form(CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillingSpendPoliciesPolicyAuditResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillingSpendPoliciesPolicyAuditResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var period: CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery.Period?

        public init(limit: Int64? = nil, period: CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery.Period? = nil) {
            self.limit = limit
            self.period = period
        }
    }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery.Period {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case currentBillingCycle = "current_billing_cycle"
        case all
    }
}
