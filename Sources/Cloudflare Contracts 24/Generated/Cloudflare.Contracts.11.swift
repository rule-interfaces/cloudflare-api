public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_6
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

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayPerUse: PayPerUse.Interface, Sendable {
        public protocol Interface {
            var buyer: CloudflareContracts24.Accounts.PayPerUse.Buyer { get }
            var deals: CloudflareContracts24.Accounts.PayPerUse.Deals { get }
            var enabledPublishers: CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers { get }
            var publisher: CloudflareContracts24.Accounts.PayPerUse.Publisher { get }
            var publishers: CloudflareContracts24.Accounts.PayPerUse.Publishers { get }
            var usageReports: CloudflareContracts24.Accounts.PayPerUse.UsageReports { get }
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse: HTTP.Interface {}

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PaymentMethods.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseCollection
            func create(accountId: String, _ request: CloudflareContracts24.Accounts.PaymentMethods.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseSingle
            func get(accountId: String, paymentMethodId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseSingle
            func replace(
                accountId: String,
                paymentMethodId: String,
                _ request: CloudflareContracts24.Accounts.PaymentMethods.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseSingle
            func delete(accountId: String, paymentMethodId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.BillSubsApiResponseSingle?>
            func setAsDefault(accountId: String, paymentMethodId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.BillSubsApiResponseSingle?>
        }
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "payment-methods"
        HTTP.Query.form(CloudflareContracts24.Accounts.PaymentMethods.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsPaymentMethodResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsPaymentMethodResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "payment-methods"
        HTTP.Body.json(CloudflareContracts24.Accounts.PaymentMethods.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsPaymentMethodResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsPaymentMethodResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "payment-methods"
        \.paymentMethodId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsPaymentMethodResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsPaymentMethodResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "payment-methods"
        \.paymentMethodId
        HTTP.Body.json(CloudflareContracts24.Accounts.PaymentMethods.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsPaymentMethodResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsPaymentMethodResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "payment-methods"
        \.paymentMethodId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Cloudflare.BillSubsApiResponseSingle.Codec>>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Cloudflare.BillSubsApiResponseSingle.coder))), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.SetAsDefault: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "payment-methods"
        \.paymentMethodId
        "set-as-default"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Cloudflare.BillSubsApiResponseSingle.Codec>>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Cloudflare.BillSubsApiResponseSingle.coder))), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var bankAccountType: String?
        public var bankCode: String?
        public var bankCountry: String?
        public var bankName: String?
        public var bankRoutingNumber: String?
        public var cashappCashTag: String?
        public var city: String?
        public var country: String?
        public var `default`: Bool?
        public var deviceData: String?
        public var expirationDate: String?
        public var firstName: String?
        public var id: String?
        public var lastFour: String?
        public var lastName: String?
        public var nickName: String?
        public var paymentAccountEmail: String?
        public var paymentEmail: String?
        public var paymentGateway: String?
        public var paymentNonce: String?
        public var state: String?
        public var type: CloudflareContracts24.Accounts.PaymentMethods.Request.Create.TypeValue?
        public var zipcode: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            bankAccountType: String? = nil,
            bankCode: String? = nil,
            bankCountry: String? = nil,
            bankName: String? = nil,
            bankRoutingNumber: String? = nil,
            cashappCashTag: String? = nil,
            city: String? = nil,
            country: String? = nil,
            default: Bool? = nil,
            deviceData: String? = nil,
            expirationDate: String? = nil,
            firstName: String? = nil,
            id: String? = nil,
            lastFour: String? = nil,
            lastName: String? = nil,
            nickName: String? = nil,
            paymentAccountEmail: String? = nil,
            paymentEmail: String? = nil,
            paymentGateway: String? = nil,
            paymentNonce: String? = nil,
            state: String? = nil,
            type: CloudflareContracts24.Accounts.PaymentMethods.Request.Create.TypeValue? = nil,
            zipcode: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.bankAccountType = bankAccountType
            self.bankCode = bankCode
            self.bankCountry = bankCountry
            self.bankName = bankName
            self.bankRoutingNumber = bankRoutingNumber
            self.cashappCashTag = cashappCashTag
            self.city = city
            self.country = country
            self.`default` = `default`
            self.deviceData = deviceData
            self.expirationDate = expirationDate
            self.firstName = firstName
            self.id = id
            self.lastFour = lastFour
            self.lastName = lastName
            self.nickName = nickName
            self.paymentAccountEmail = paymentAccountEmail
            self.paymentEmail = paymentEmail
            self.paymentGateway = paymentGateway
            self.paymentNonce = paymentNonce
            self.state = state
            self.type = type
            self.zipcode = zipcode
        }
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var bankAccountType: String?
        public var bankCode: String?
        public var bankCountry: String?
        public var bankName: String?
        public var bankRoutingNumber: String?
        public var cashappCashTag: String?
        public var city: String?
        public var country: String?
        public var `default`: Bool?
        public var deviceData: String?
        public var expirationDate: String?
        public var firstName: String?
        public var id: String?
        public var lastFour: String?
        public var lastName: String?
        public var nickName: String?
        public var paymentAccountEmail: String?
        public var paymentEmail: String?
        public var paymentGateway: String?
        public var paymentNonce: String?
        public var state: String?
        public var type: CloudflareContracts24.Accounts.PaymentMethods.Request.Replace.TypeValue?
        public var zipcode: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            bankAccountType: String? = nil,
            bankCode: String? = nil,
            bankCountry: String? = nil,
            bankName: String? = nil,
            bankRoutingNumber: String? = nil,
            cashappCashTag: String? = nil,
            city: String? = nil,
            country: String? = nil,
            default: Bool? = nil,
            deviceData: String? = nil,
            expirationDate: String? = nil,
            firstName: String? = nil,
            id: String? = nil,
            lastFour: String? = nil,
            lastName: String? = nil,
            nickName: String? = nil,
            paymentAccountEmail: String? = nil,
            paymentEmail: String? = nil,
            paymentGateway: String? = nil,
            paymentNonce: String? = nil,
            state: String? = nil,
            type: CloudflareContracts24.Accounts.PaymentMethods.Request.Replace.TypeValue? = nil,
            zipcode: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.bankAccountType = bankAccountType
            self.bankCode = bankCode
            self.bankCountry = bankCountry
            self.bankName = bankName
            self.bankRoutingNumber = bankRoutingNumber
            self.cashappCashTag = cashappCashTag
            self.city = city
            self.country = country
            self.`default` = `default`
            self.deviceData = deviceData
            self.expirationDate = expirationDate
            self.firstName = firstName
            self.id = id
            self.lastFour = lastFour
            self.lastName = lastName
            self.nickName = nickName
            self.paymentAccountEmail = paymentAccountEmail
            self.paymentEmail = paymentEmail
            self.paymentGateway = paymentGateway
            self.paymentNonce = paymentNonce
            self.state = state
            self.type = type
            self.zipcode = zipcode
        }
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT_CARD": .creditCard
            case "PAYPAL": .paypal
            case "CASHAPP": .cashapp
            case "SEPA_DEBIT": .sepaDebit
            case "LINK": .link
            case "ACH_DIRECT_DEBIT": .achDirectDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "CREDIT_CARD"
        case .paypal: "PAYPAL"
        case .cashapp: "CASHAPP"
        case .sepaDebit: "SEPA_DEBIT"
        case .link: "LINK"
        case .achDirectDebit: "ACH_DIRECT_DEBIT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case paypal
        case cashapp
        case sepaDebit
        case link
        case achDirectDebit
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT_CARD": .creditCard
            case "PAYPAL": .paypal
            case "CASHAPP": .cashapp
            case "SEPA_DEBIT": .sepaDebit
            case "LINK": .link
            case "ACH_DIRECT_DEBIT": .achDirectDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "CREDIT_CARD"
        case .paypal: "PAYPAL"
        case .cashapp: "CASHAPP"
        case .sepaDebit: "SEPA_DEBIT"
        case .link: "LINK"
        case .achDirectDebit: "ACH_DIRECT_DEBIT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.PaymentMethods.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case paypal
        case cashapp
        case sepaDebit
        case link
        case achDirectDebit
        case other(String)
    }
}
