public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BillableUsageApiUsageResponse: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.BillableUsageApiUsageRecord]
        public let success: Cloudflare.BillableUsageApiUsageResponse.Success
        public var errors: [Cloudflare.BillableUsageApiMessage]?
        public var messages: [Cloudflare.BillableUsageApiMessage]?

        public init(result: [Cloudflare.BillableUsageApiUsageRecord], errors: [Cloudflare.BillableUsageApiMessage]? = nil, messages: [Cloudflare.BillableUsageApiMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: [Cloudflare.BillableUsageApiUsageRecord],
            success: Cloudflare.BillableUsageApiUsageResponse.Success,
            errors: [Cloudflare.BillableUsageApiMessage]?,
            messages: [Cloudflare.BillableUsageApiMessage]?
        ) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.BillableUsageApiUsageResponse.Success {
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

extension Cloudflare.BillableUsageApiUsageResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BillableUsageApiV2UsageResponse: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.BillableUsageApiCostAndUsageData]
        public let success: Cloudflare.BillableUsageApiV2UsageResponse.Success
        public var errors: [Cloudflare.BillableUsageApiMessage]?
        public var messages: [Cloudflare.BillableUsageApiMessage]?

        public init(result: [Cloudflare.BillableUsageApiCostAndUsageData], errors: [Cloudflare.BillableUsageApiMessage]? = nil, messages: [Cloudflare.BillableUsageApiMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: [Cloudflare.BillableUsageApiCostAndUsageData],
            success: Cloudflare.BillableUsageApiV2UsageResponse.Success,
            errors: [Cloudflare.BillableUsageApiMessage]?,
            messages: [Cloudflare.BillableUsageApiMessage]?
        ) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.BillableUsageApiV2UsageResponse.Success {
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

extension Cloudflare.BillableUsageApiV2UsageResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2FilterBy: Hashable, Sendable, JSON.Coded {
        @Named("BillableMetricIds")
        public var billableMetricIds: [String]?
        @Named("Dimensions")
        public var dimensions: [Cloudflare.BillableUsageApiV2DimensionFilter]?
        @Named("ProductFamilyIds")
        public var productFamilyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("Tags")
        public var tags: [Cloudflare.BillableUsageApiV2TagFilter]?

        public init(
            billableMetricIds: [String]? = nil,
            dimensions: [Cloudflare.BillableUsageApiV2DimensionFilter]? = nil,
            productFamilyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            tags: [Cloudflare.BillableUsageApiV2TagFilter]? = nil
        ) {
            self.billableMetricIds = billableMetricIds
            self.dimensions = dimensions
            self.productFamilyIds = productFamilyIds
            self.tags = tags
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsAccountCreditsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsAccountCreditsResponse.Result
        public let success: Cloudflare.BillSubsAccountCreditsResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsAccountCreditsResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsAccountCreditsResponse.Result,
            success: Cloudflare.BillSubsAccountCreditsResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsAccountCreditsResponse.Success {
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

extension Cloudflare.BillSubsAccountCreditsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var confirmedBalanceCents: Int64?
        public var currency: String?
        public var daysRemaining: Int64?
        public var eligible: Bool?
        public var hasRecord: Bool?
        public var originalAmountCents: Int64?
        public var percentConsumed: Double?
        public var projectedDepletionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            confirmedBalanceCents: Int64? = nil,
            currency: String? = nil,
            daysRemaining: Int64? = nil,
            eligible: Bool? = nil,
            hasRecord: Bool? = nil,
            originalAmountCents: Int64? = nil,
            percentConsumed: Double? = nil,
            projectedDepletionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.confirmedBalanceCents = confirmedBalanceCents
            self.currency = currency
            self.daysRemaining = daysRemaining
            self.eligible = eligible
            self.hasRecord = hasRecord
            self.originalAmountCents = originalAmountCents
            self.percentConsumed = percentConsumed
            self.projectedDepletionDate = projectedDepletionDate
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}

extension Cloudflare.BillSubsAccountCreditsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsAccountBillingHistoryCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsAccountBillingHistory]
        public let success: Cloudflare.BillSubsAccountBillingHistoryCollection.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsAccountBillingHistory], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsAccountBillingHistory],
            success: Cloudflare.BillSubsAccountBillingHistoryCollection.Success,
            resultInfo: Cloudflare.BillSubsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.BillSubsAccountBillingHistoryCollection.Success {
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

extension Cloudflare.BillSubsAccountBillingHistoryCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsPaymentIntentResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsPaymentIntentResponseSingle.Result
        public let success: Cloudflare.BillSubsPaymentIntentResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsPaymentIntentResponseSingle.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsPaymentIntentResponseSingle.Result,
            success: Cloudflare.BillSubsPaymentIntentResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsPaymentIntentResponseSingle.Success {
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

extension Cloudflare.BillSubsPaymentIntentResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String?
        public var intentType: String?

        public init(clientSecret: String? = nil, intentType: String? = nil) {
            self.clientSecret = clientSecret
            self.intentType = intentType
        }
    }
}

extension Cloudflare.BillSubsPaymentIntentResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsBillingResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsBillingResponseSingle.Result
        public let success: Cloudflare.BillSubsBillingResponseSingle.Success

        @inline(never)
        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsBillingResponseSingle.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsBillingResponseSingle.Result,
            success: Cloudflare.BillSubsBillingResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsBillingResponseSingle.Success {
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

extension Cloudflare.BillSubsBillingResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var accountType: String?
        public var address: String?
        public var address2: String?
        public var balance: String?
        public var cardExpiryMonth: Int64?
        public var cardExpiryYear: Int64?
        public var cardNumber: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deviceData: String?
        public var editedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enterpriseBillingEmail: String?
        public var enterprisePrimaryEmail: String?
        public var firstName: String?
        public var id: String?
        public var isPartner: Bool?
        public var lastName: String?
        public var nextBillDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var paymentAddress: String?
        public var paymentAddress2: String?
        public var paymentCity: String?
        public var paymentCountry: String?
        public var paymentEmail: String?
        public var paymentFirstName: String?
        public var paymentGateway: String?
        public var paymentLastName: String?
        public var paymentNonce: String?
        public var paymentState: String?
        public var paymentZipcode: String?
        public var primaryEmail: String?
        public var state: String?
        public var taxIdType: String?
        public var telephone: String?
        public var validationCode: String?
        public var vat: String?
        public var zipcode: String?

        @inline(never)
        public init(
            accountType: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            balance: String? = nil,
            cardExpiryMonth: Int64? = nil,
            cardExpiryYear: Int64? = nil,
            cardNumber: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceData: String? = nil,
            editedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enterpriseBillingEmail: String? = nil,
            enterprisePrimaryEmail: String? = nil,
            firstName: String? = nil,
            id: String? = nil,
            isPartner: Bool? = nil,
            lastName: String? = nil,
            nextBillDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentAddress: String? = nil,
            paymentAddress2: String? = nil,
            paymentCity: String? = nil,
            paymentCountry: String? = nil,
            paymentEmail: String? = nil,
            paymentFirstName: String? = nil,
            paymentGateway: String? = nil,
            paymentLastName: String? = nil,
            paymentNonce: String? = nil,
            paymentState: String? = nil,
            paymentZipcode: String? = nil,
            primaryEmail: String? = nil,
            state: String? = nil,
            taxIdType: String? = nil,
            telephone: String? = nil,
            validationCode: String? = nil,
            vat: String? = nil,
            zipcode: String? = nil
        ) {
            self.accountType = accountType
            self.address = address
            self.address2 = address2
            self.balance = balance
            self.cardExpiryMonth = cardExpiryMonth
            self.cardExpiryYear = cardExpiryYear
            self.cardNumber = cardNumber
            self.city = city
            self.company = company
            self.country = country
            self.createdOn = createdOn
            self.deviceData = deviceData
            self.editedOn = editedOn
            self.enterpriseBillingEmail = enterpriseBillingEmail
            self.enterprisePrimaryEmail = enterprisePrimaryEmail
            self.firstName = firstName
            self.id = id
            self.isPartner = isPartner
            self.lastName = lastName
            self.nextBillDate = nextBillDate
            self.paymentAddress = paymentAddress
            self.paymentAddress2 = paymentAddress2
            self.paymentCity = paymentCity
            self.paymentCountry = paymentCountry
            self.paymentEmail = paymentEmail
            self.paymentFirstName = paymentFirstName
            self.paymentGateway = paymentGateway
            self.paymentLastName = paymentLastName
            self.paymentNonce = paymentNonce
            self.paymentState = paymentState
            self.paymentZipcode = paymentZipcode
            self.primaryEmail = primaryEmail
            self.state = state
            self.taxIdType = taxIdType
            self.telephone = telephone
            self.validationCode = validationCode
            self.vat = vat
            self.zipcode = zipcode
        }
    }
}

extension Cloudflare.BillSubsBillingResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyAuditResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BillingSpendPoliciesMessage]
        public var messages: [Cloudflare.BillingSpendPoliciesMessage]
        public let success: Cloudflare.BillingSpendPoliciesPolicyAuditResponse.Success
        public var result: [Cloudflare.BillingSpendPoliciesPolicyAuditEntry]

        public init(errors: [Cloudflare.BillingSpendPoliciesMessage], messages: [Cloudflare.BillingSpendPoliciesMessage], result: [Cloudflare.BillingSpendPoliciesPolicyAuditEntry]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BillingSpendPoliciesMessage],
            messages: [Cloudflare.BillingSpendPoliciesMessage],
            success: Cloudflare.BillingSpendPoliciesPolicyAuditResponse.Success,
            result: [Cloudflare.BillingSpendPoliciesPolicyAuditEntry]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyAuditResponse.Success {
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

extension Cloudflare.BillingSpendPoliciesPolicyAuditResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BillingSpendPoliciesMessage]
        public var messages: [Cloudflare.BillingSpendPoliciesMessage]
        public let success: Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Success
        public var result: Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Result

        public init(errors: [Cloudflare.BillingSpendPoliciesMessage], messages: [Cloudflare.BillingSpendPoliciesMessage], result: Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BillingSpendPoliciesMessage],
            messages: [Cloudflare.BillingSpendPoliciesMessage],
            success: Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Success,
            result: Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyDeleteResponse.Success {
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

extension Cloudflare.BillingSpendPoliciesPolicyDeleteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyDeleteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsUnpaidInvoicesResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Result
        public let success: Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Result,
            success: Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsUnpaidInvoicesResponseSingle.Success {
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

extension Cloudflare.BillSubsUnpaidInvoicesResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var invoices: [Cloudflare.BillSubsAccountBillingHistory]?

        public init(invoices: [Cloudflare.BillSubsAccountBillingHistory]? = nil) {
            self.invoices = invoices
        }
    }
}

extension Cloudflare.BillSubsUnpaidInvoicesResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexExtensionEventsSearchResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BrexApiMessage]
        public var messages: [Cloudflare.BrexApiMessage]
        public var result: [Cloudflare.BrexExtensionEventLogRow]
        public var resultInfo: Cloudflare.BrexPagePaginationInfo
        public let success: Cloudflare.BrexExtensionEventsSearchResponse.Success

        public init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: [Cloudflare.BrexExtensionEventLogRow], resultInfo: Cloudflare.BrexPagePaginationInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BrexApiMessage],
            messages: [Cloudflare.BrexApiMessage],
            result: [Cloudflare.BrexExtensionEventLogRow],
            resultInfo: Cloudflare.BrexPagePaginationInfo,
            success: Cloudflare.BrexExtensionEventsSearchResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.BrexExtensionEventsSearchResponse.Success {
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

extension Cloudflare.BrexExtensionEventsSearchResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BrexApiMessage]
        public var messages: [Cloudflare.BrexApiMessage]
        public var result: Cloudflare.BrexBrowserExtensionConfig
        public let success: Cloudflare.BrexConfigResponse.Success

        public init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: Cloudflare.BrexBrowserExtensionConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: Cloudflare.BrexBrowserExtensionConfig, success: Cloudflare.BrexConfigResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BrexConfigResponse.Success {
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

extension Cloudflare.BrexConfigResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BrexApiMessage]
        public var messages: [Cloudflare.BrexApiMessage]
        public var result: JSON
        public let success: Cloudflare.BrexDeleteResponse.Success

        public init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: JSON, success: Cloudflare.BrexDeleteResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BrexDeleteResponse.Success {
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

extension Cloudflare.BrexDeleteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWatermarkDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result33
        public let success: Cloudflare.CreateWatermarkDeprecatedReply.Success

        public init(result: Cloudflare.Result33) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result33, success: Cloudflare.CreateWatermarkDeprecatedReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CreateWatermarkDeprecatedReply.Success {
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

extension Cloudflare.CreateWatermarkDeprecatedReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta2
        public var result: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(meta: Cloudflare.Meta2, result: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.meta = meta
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Checked {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Pressed {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree {
    public enum Checked: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree {
    public enum Pressed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessibilityTree: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var autocomplete: String?
        public var checked: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Checked?
        public var children: [Cloudflare.BrapiSerializedAXNode]?
        public var description: String?
        public var disabled: Bool?
        public var expanded: Bool?
        public var focused: Bool?
        public var haspopup: String?
        public var invalid: String?
        public var keyshortcuts: String?
        public var level: Double?
        public var modal: Bool?
        public var multiline: Bool?
        public var multiselectable: Bool?
        public var name: String?
        public var orientation: String?
        public var pressed: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Pressed?
        public var readonly: Bool?
        public var required: Bool?
        public var roledescription: String?
        public var selected: Bool?
        public var value: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Value?
        public var valuemax: Double?
        public var valuemin: Double?
        public var valuetext: String?

        public init(
            role: String,
            autocomplete: String? = nil,
            checked: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Checked? = nil,
            children: [Cloudflare.BrapiSerializedAXNode]? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            expanded: Bool? = nil,
            focused: Bool? = nil,
            haspopup: String? = nil,
            invalid: String? = nil,
            keyshortcuts: String? = nil,
            level: Double? = nil,
            modal: Bool? = nil,
            multiline: Bool? = nil,
            multiselectable: Bool? = nil,
            name: String? = nil,
            orientation: String? = nil,
            pressed: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Pressed? = nil,
            readonly: Bool? = nil,
            required: Bool? = nil,
            roledescription: String? = nil,
            selected: Bool? = nil,
            value: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree.Value? = nil,
            valuemax: Double? = nil,
            valuemin: Double? = nil,
            valuetext: String? = nil
        ) {
            self.role = role
            self.autocomplete = autocomplete
            self.checked = checked
            self.children = children
            self.description = description
            self.disabled = disabled
            self.expanded = expanded
            self.focused = focused
            self.haspopup = haspopup
            self.invalid = invalid
            self.keyshortcuts = keyshortcuts
            self.level = level
            self.modal = modal
            self.multiline = multiline
            self.multiselectable = multiselectable
            self.name = name
            self.orientation = orientation
            self.pressed = pressed
            self.readonly = readonly
            self.required = required
            self.roledescription = roledescription
            self.selected = selected
            self.value = value
            self.valuemax = valuemax
            self.valuemin = valuemin
            self.valuetext = valuetext
        }
    }
}

extension Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("accessibilityTree")
        public var accessibilityTree: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree

        public init(accessibilityTree: Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Result.AccessibilityTree) {
            self.accessibilityTree = accessibilityTree
        }
    }
}
