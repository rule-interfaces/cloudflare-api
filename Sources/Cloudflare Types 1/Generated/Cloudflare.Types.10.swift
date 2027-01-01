public import Cloudflare_Namespace
public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupEligibilityV2Result: Hashable, Sendable, JSON.Coded {
        public var autoTopup: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup
        public var contractVersion: Double
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var manualTopup: Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup
        public var paymentMethods: [Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods]
        public var reason: Cloudflare.AigBillingGetTopupEligibilityV2Result.Reason
        public var status: Cloudflare.AigBillingGetTopupEligibilityV2Result.Status

        public init(
            autoTopup: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup,
            contractVersion: Double,
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            manualTopup: Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup,
            paymentMethods: [Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods],
            reason: Cloudflare.AigBillingGetTopupEligibilityV2Result.Reason,
            status: Cloudflare.AigBillingGetTopupEligibilityV2Result.Status
        ) {
            self.autoTopup = autoTopup
            self.contractVersion = contractVersion
            self.evaluatedAt = evaluatedAt
            self.manualTopup = manualTopup
            self.paymentMethods = paymentMethods
            self.reason = reason
            self.status = status
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_topup_required": .firstTopupRequired
            case "not_configured": .notConfigured
            case "active": .active
            case "needs_confirmation": .needsConfirmation
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstTopupRequired: "first_topup_required"
        case .notConfigured: "not_configured"
        case .active: "active"
        case .needsConfirmation: "needs_confirmation"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.StoppedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment_method_removed": .paymentMethodRemoved
            case "payment_method_changed": .paymentMethodChanged
            case "expired_card": .expiredCard
            case "payment_method_not_supported": .paymentMethodNotSupported
            case "prepaid_card_not_supported": .prepaidCardNotSupported
            case "payment_declined": .paymentDeclined
            case "amount_out_of_range": .amountOutOfRange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentMethodRemoved: "payment_method_removed"
        case .paymentMethodChanged: "payment_method_changed"
        case .expiredCard: "expired_card"
        case .paymentMethodNotSupported: "payment_method_not_supported"
        case .prepaidCardNotSupported: "prepaid_card_not_supported"
        case .paymentDeclined: "payment_declined"
        case .amountOutOfRange: "amount_out_of_range"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var amountCents: Int64
        public var thresholdCents: Int64

        public init(amountCents: Int64, thresholdCents: Int64) {
            self.amountCents = amountCents
            self.thresholdCents = thresholdCents
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var amountMaxCents: Int64
        public var amountMinCents: Int64
        public var thresholdMinCents: Int64

        public init(amountMaxCents: Int64, amountMinCents: Int64, thresholdMinCents: Int64) {
            self.amountMaxCents = amountMaxCents
            self.amountMinCents = amountMinCents
            self.thresholdMinCents = thresholdMinCents
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstTopupRequired
        case notConfigured
        case active
        case needsConfirmation
        case stopped
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup {
    public enum StoppedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentMethodRemoved
        case paymentMethodChanged
        case expiredCard
        case paymentMethodNotSupported
        case prepaidCardNotSupported
        case paymentDeclined
        case amountOutOfRange
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup.Limits.Currency {
    public var description: String { rawValue }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup.Limits {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public let currency: Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup.Limits.Currency
        public var maxCents: Int64
        public var minCents: Int64

        public init(maxCents: Int64, minCents: Int64) {
            self.maxCents = maxCents
            self.minCents = minCents
            self.currency = .usd
        }

        private init(currency: Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup.Limits.Currency, maxCents: Int64, minCents: Int64) {
            self.currency = currency
            self.maxCents = maxCents
            self.minCents = minCents
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            case "link": .link
            case "paypal": .paypal
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "card"
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .link: "link"
        case .paypal: "paypal"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods.UnusableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment_method_not_supported": .paymentMethodNotSupported
            case "expired_card": .expiredCard
            case "prepaid_card_not_supported": .prepaidCardNotSupported
            case "card_not_3ds_capable": .cardNot3DsCapable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentMethodNotSupported: "payment_method_not_supported"
        case .expiredCard: "expired_card"
        case .prepaidCardNotSupported: "prepaid_card_not_supported"
        case .cardNot3DsCapable: "card_not_3ds_capable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case applePay
        case googlePay
        case link
        case paypal
        case other
        case otherValue(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods {
    public enum UnusableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentMethodNotSupported
        case expiredCard
        case prepaidCardNotSupported
        case cardNot3DsCapable
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "CONTRACT_BILLING": .contractBilling
            case "ACCOUNT_RESTRICTED": .accountRestricted
            case "ELIGIBILITY_UNAVAILABLE": .eligibilityUnavailable
            case "NO_ELIGIBLE_PAYMENT_METHOD": .noEligiblePaymentMethod
            case "DAILY_LIMIT_REACHED": .dailyLimitReached
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .contractBilling: "CONTRACT_BILLING"
        case .accountRestricted: "ACCOUNT_RESTRICTED"
        case .eligibilityUnavailable: "ELIGIBILITY_UNAVAILABLE"
        case .noEligiblePaymentMethod: "NO_ELIGIBLE_PAYMENT_METHOD"
        case .dailyLimitReached: "DAILY_LIMIT_REACHED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "blocked": .blocked
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .blocked: "blocked"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoTopup: Hashable, Sendable, JSON.Coded {
        public var canConfigure: Bool
        public var limits: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.Limits
        public var state: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.State
        public var config: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.Config?
        public var paymentMethodId: String?
        public var stoppedReason: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.StoppedReason?

        public init(
            canConfigure: Bool,
            limits: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.Limits,
            state: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.State,
            config: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.Config? = nil,
            paymentMethodId: String? = nil,
            stoppedReason: Cloudflare.AigBillingGetTopupEligibilityV2Result.AutoTopup.StoppedReason? = nil
        ) {
            self.canConfigure = canConfigure
            self.limits = limits
            self.state = state
            self.config = config
            self.paymentMethodId = paymentMethodId
            self.stoppedReason = stoppedReason
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result {
    @Coded(keys: .snake)
    public struct ManualTopup: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var limits: Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup.Limits
        public var defaultPaymentMethodId: String?

        public init(available: Bool, limits: Cloudflare.AigBillingGetTopupEligibilityV2Result.ManualTopup.Limits, defaultPaymentMethodId: String? = nil) {
            self.available = available
            self.limits = limits
            self.defaultPaymentMethodId = defaultPaymentMethodId
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethods: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isDefault: Bool
        public var type: Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods.TypeValue
        public var usable: Bool
        public var brand: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var last4: String?
        public var unusableReason: Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods.UnusableReason?

        public init(
            id: String,
            isDefault: Bool,
            type: Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods.TypeValue,
            usable: Bool,
            brand: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            last4: String? = nil,
            unusableReason: Cloudflare.AigBillingGetTopupEligibilityV2Result.PaymentMethods.UnusableReason? = nil
        ) {
            self.id = id
            self.isDefault = isDefault
            self.type = type
            self.usable = usable
            self.brand = brand
            self.expMonth = expMonth
            self.expYear = expYear
            self.last4 = last4
            self.unusableReason = unusableReason
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case contractBilling
        case accountRestricted
        case eligibilityUnavailable
        case noEligiblePaymentMethod
        case dailyLimitReached
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case blocked
        case unavailable
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct AigBillingGetTopupEligibilityResult: Hashable, Sendable, JSON.Coded {
        public var accountPaymentMethodState: Cloudflare.AigBillingGetTopupEligibilityResult.AccountPaymentMethodState
        public var aigCustomerState: Cloudflare.AigBillingGetTopupEligibilityResult.AigCustomerState
        public var aigDefaultPaymentMethodState: Cloudflare.AigBillingGetTopupEligibilityResult.AigDefaultPaymentMethodState
        public var eligible: Bool
        public var reason: Cloudflare.AigBillingGetTopupEligibilityResult.Reason
        public var recommendedAction: Cloudflare.AigBillingGetTopupEligibilityResult.RecommendedAction
        public var recoverable: Bool
        public var displayPaymentMethod: Cloudflare.AigBillingGetTopupEligibilityResult.DisplayPaymentMethod?

        public init(
            accountPaymentMethodState: Cloudflare.AigBillingGetTopupEligibilityResult.AccountPaymentMethodState,
            aigCustomerState: Cloudflare.AigBillingGetTopupEligibilityResult.AigCustomerState,
            aigDefaultPaymentMethodState: Cloudflare.AigBillingGetTopupEligibilityResult.AigDefaultPaymentMethodState,
            eligible: Bool,
            reason: Cloudflare.AigBillingGetTopupEligibilityResult.Reason,
            recommendedAction: Cloudflare.AigBillingGetTopupEligibilityResult.RecommendedAction,
            recoverable: Bool,
            displayPaymentMethod: Cloudflare.AigBillingGetTopupEligibilityResult.DisplayPaymentMethod? = nil
        ) {
            self.accountPaymentMethodState = accountPaymentMethodState
            self.aigCustomerState = aigCustomerState
            self.aigDefaultPaymentMethodState = aigDefaultPaymentMethodState
            self.eligible = eligible
            self.reason = reason
            self.recommendedAction = recommendedAction
            self.recoverable = recoverable
            self.displayPaymentMethod = displayPaymentMethod
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult.AccountPaymentMethodState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "UNSUPPORTED_ONLY": .unsupportedOnly
            case "SUPPORTED_PRESENT": .supportedPresent
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .unsupportedOnly: "UNSUPPORTED_ONLY"
        case .supportedPresent: "SUPPORTED_PRESENT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult.AigCustomerState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESOLVED": .resolved
            case "RESOLUTION_FAILED": .resolutionFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resolved: "RESOLVED"
        case .resolutionFailed: "RESOLUTION_FAILED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult.AigDefaultPaymentMethodState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRESENT": .present
            case "MISSING": .missing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .present: "PRESENT"
        case .missing: "MISSING"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELIGIBLE": .eligible
            case "NO_ACCOUNT_PAYMENT_METHOD": .noAccountPaymentMethod
            case "UNSUPPORTED_ACCOUNT_PAYMENT_METHOD": .unsupportedAccountPaymentMethod
            case "ACCOUNT_PAYMENT_METHOD_NOT_DEFAULT": .accountPaymentMethodNotDefault
            case "ACCOUNT_PAYMENT_METHOD_NOT_LINKED_TO_AIG": .accountPaymentMethodNotLinkedToAig
            case "CONTRACT_BILLING_NOT_SELF_SERVE": .contractBillingNotSelfServe
            case "AIG_CUSTOMER_RESOLUTION_FAILED": .aigCustomerResolutionFailed
            case "PENDING_3DS_AUTHENTICATION": .pending3DsAuthentication
            case "PAYMENT_AUTHENTICATION_FAILED": .paymentAuthenticationFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "ELIGIBLE"
        case .noAccountPaymentMethod: "NO_ACCOUNT_PAYMENT_METHOD"
        case .unsupportedAccountPaymentMethod: "UNSUPPORTED_ACCOUNT_PAYMENT_METHOD"
        case .accountPaymentMethodNotDefault: "ACCOUNT_PAYMENT_METHOD_NOT_DEFAULT"
        case .accountPaymentMethodNotLinkedToAig: "ACCOUNT_PAYMENT_METHOD_NOT_LINKED_TO_AIG"
        case .contractBillingNotSelfServe: "CONTRACT_BILLING_NOT_SELF_SERVE"
        case .aigCustomerResolutionFailed: "AIG_CUSTOMER_RESOLUTION_FAILED"
        case .pending3DsAuthentication: "PENDING_3DS_AUTHENTICATION"
        case .paymentAuthenticationFailed: "PAYMENT_AUTHENTICATION_FAILED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult.RecommendedAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ADD_SUPPORTED_PAYMENT_METHOD": .addSupportedPaymentMethod
            case "USE_EXISTING_CARD": .useExistingCard
            case "SET_CARD_AS_DEFAULT": .setCardAsDefault
            case "CONTACT_SUPPORT": .contactSupport
            case "RESUME_AUTHENTICATION": .resumeAuthentication
            case "RETRY": .retry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .addSupportedPaymentMethod: "ADD_SUPPORTED_PAYMENT_METHOD"
        case .useExistingCard: "USE_EXISTING_CARD"
        case .setCardAsDefault: "SET_CARD_AS_DEFAULT"
        case .contactSupport: "CONTACT_SUPPORT"
        case .resumeAuthentication: "RESUME_AUTHENTICATION"
        case .retry: "RETRY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult {
    public enum AccountPaymentMethodState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case unsupportedOnly
        case supportedPresent
        case unknown
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult {
    public enum AigCustomerState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resolved
        case resolutionFailed
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult {
    public enum AigDefaultPaymentMethodState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case present
        case missing
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var last4: String
        public var brand: String?

        public init(last4: String, brand: String? = nil) {
            self.last4 = last4
            self.brand = brand
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case noAccountPaymentMethod
        case unsupportedAccountPaymentMethod
        case accountPaymentMethodNotDefault
        case accountPaymentMethodNotLinkedToAig
        case contractBillingNotSelfServe
        case aigCustomerResolutionFailed
        case pending3DsAuthentication
        case paymentAuthenticationFailed
        case other(String)
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResult {
    public enum RecommendedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case addSupportedPaymentMethod
        case useExistingCard
        case setCardAsDefault
        case contactSupport
        case resumeAuthentication
        case retry
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupLimitsResult: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var maxCents: Int64
        public var minCents: Int64

        public init(currency: String, maxCents: Int64, minCents: Int64) {
            self.currency = currency
            self.maxCents = maxCents
            self.minCents = minCents
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingTopupStatusResult: Hashable, Sendable, JSON.Coded {
        public var paymentIntentId: String
        public var status: Cloudflare.AigBillingTopupStatusResult.Status

        public init(paymentIntentId: String, status: Cloudflare.AigBillingTopupStatusResult.Status) {
            self.paymentIntentId = paymentIntentId
            self.status = status
        }
    }
}

extension Cloudflare.AigBillingTopupStatusResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingTopupStatusResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case pending
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingCreateTopupResult: Hashable, Sendable, JSON.Coded {
        public var onboarding: Bool
        public var paymentIntentId: String
        public var brand: String?
        public var clientSecret: String?
        public var last4: String?

        public init(onboarding: Bool, paymentIntentId: String, brand: String? = nil, clientSecret: String? = nil, last4: String? = nil) {
            self.onboarding = onboarding
            self.paymentIntentId = paymentIntentId
            self.brand = brand
            self.clientSecret = clientSecret
            self.last4 = last4
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetUsageHistoryResult: Hashable, Sendable, JSON.Coded {
        public var history: [Cloudflare.AigBillingGetUsageHistoryResult.History]

        public init(history: [Cloudflare.AigBillingGetUsageHistoryResult.History]) {
            self.history = history
        }
    }
}

extension Cloudflare.AigBillingGetUsageHistoryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct History: Hashable, Sendable, JSON.Coded {
        public var aggregatedValue: Double
        public var endTime: Double
        public var id: String
        public var startTime: Double

        public init(aggregatedValue: Double, endTime: Double, id: String, startTime: Double) {
            self.aggregatedValue = aggregatedValue
            self.endTime = endTime
            self.id = id
            self.startTime = startTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cache: Hashable, Sendable, JSON.Coded {
        public var cacheThreshold: Cloudflare.Cache.CacheThreshold?
        public var enabled: Bool?

        public init(cacheThreshold: Cloudflare.Cache.CacheThreshold? = nil, enabled: Bool? = nil) {
            self.cacheThreshold = cacheThreshold
            self.enabled = enabled
        }
    }
}

extension Cloudflare.Cache.CacheThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "super_strict_match": .superStrictMatch
            case "close_enough": .closeEnough
            case "flexible_friend": .flexibleFriend
            case "anything_goes": .anythingGoes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .superStrictMatch: "super_strict_match"
        case .closeEnough: "close_enough"
        case .flexibleFriend: "flexible_friend"
        case .anythingGoes: "anything_goes"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Cache {
    public enum CacheThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case superStrictMatch
        case closeEnough
        case flexibleFriend
        case anythingGoes
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionsEndpoint: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(disabled: Bool? = nil, additional: [String: JSON] = [:]) {
            self.disabled = disabled
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogCodeSnippet: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var label: String
        public var language: String?

        public init(code: String, label: String, language: String? = nil) {
            self.code = code
            self.label = label
            self.language = language
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAlertTypes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var displayName: String?
        public var filterOptions: [JSON]?
        public var type: String?

        public init(description: String? = nil, displayName: String? = nil, filterOptions: [JSON]? = nil, type: String? = nil) {
            self.description = description
            self.displayName = displayName
            self.filterOptions = filterOptions
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaEligibility: Hashable, Sendable, JSON.Coded {
        public var eligible: Bool?
        public var ready: Bool?
        public var type: Cloudflare.AaaEligibility.TypeValue?

        public init(eligible: Bool? = nil, ready: Bool? = nil, type: Cloudflare.AaaEligibility.TypeValue? = nil) {
            self.eligible = eligible
            self.ready = ready
            self.type = type
        }
    }
}

extension Cloudflare.AaaEligibility.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "pagerduty": .pagerduty
            case "webhook": .webhook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .pagerduty: "pagerduty"
        case .webhook: "webhook"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaEligibility {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case pagerduty
        case webhook
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaPagerduty: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaHistory: Hashable, Sendable, JSON.Coded {
        public var alertBody: String?
        public var alertType: String?
        public var description: String?
        public var id: String?
        public var mechanism: String?
        public var mechanismType: Cloudflare.AaaHistory.MechanismType?
        public var name: String?
        public var policyId: String?
        public var sent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            alertBody: String? = nil,
            alertType: String? = nil,
            description: String? = nil,
            id: String? = nil,
            mechanism: String? = nil,
            mechanismType: Cloudflare.AaaHistory.MechanismType? = nil,
            name: String? = nil,
            policyId: String? = nil,
            sent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.alertBody = alertBody
            self.alertType = alertType
            self.description = description
            self.id = id
            self.mechanism = mechanism
            self.mechanismType = mechanismType
            self.name = name
            self.policyId = policyId
            self.sent = sent
        }
    }
}

extension Cloudflare.AaaHistory.MechanismType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "pagerduty": .pagerduty
            case "webhook": .webhook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .pagerduty: "pagerduty"
        case .webhook: "webhook"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaHistory {
    public enum MechanismType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case pagerduty
        case webhook
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaUnsubscribeEmail: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var id: String?
        public var name: String?
        public var token: String?

        public init(accountId: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, id: String? = nil, name: String? = nil, token: String? = nil) {
            self.accountId = accountId
            self.email = email
            self.id = id
            self.name = name
            self.token = token
        }
    }
}

extension Cloudflare.AaaUnsubscribeEmail: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountId": accountId as Any,
                "email": email as Any,
                "id": id as Any,
                "name": name as Any,
                "token": token.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaUnsubscribeEmailPost: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var id: String?

        public init(accountId: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, id: String? = nil) {
            self.accountId = accountId
            self.email = email
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaResultInfo2: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSilence: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var endTime: String?
        public var id: String?
        public var policyId: String?
        public var startTime: String?
        public var updatedAt: String?

        public init(createdAt: String? = nil, endTime: String? = nil, id: String? = nil, policyId: String? = nil, startTime: String? = nil, updatedAt: String? = nil) {
            self.createdAt = createdAt
            self.endTime = endTime
            self.id = id
            self.policyId = policyId
            self.startTime = startTime
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtAPIError: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var message: String?

        public init(code: Int64? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
