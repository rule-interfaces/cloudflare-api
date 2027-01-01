public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts28.Accounts.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CancelDowngrade: CancelDowngrade.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.BillSubsApiResponseSingle?>
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "subscriptions/cancel-downgrade"
        HTTP.Body.json(CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Cloudflare.BillSubsApiResponseSingle.Codec>>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Cloudflare.BillSubsApiResponseSingle.coder))), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subscriptionIds: [String]?

        public init(subscriptionIds: [String]? = nil) {
            self.subscriptionIds = subscriptionIds
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Append: Append.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                subscriptionIdentifier: String,
                _ request: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "subscriptions"
        \.subscriptionIdentifier
        "action/append"
        HTTP.Body.json(CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsAccountSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsAccountSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var app: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.State?
        public var zone: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Zone?

        public init(
            app: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.State? = nil,
            zone: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Zone? = nil
        ) {
            self.app = app
            self.componentValues = componentValues
            self.currency = currency
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.frequency = frequency
            self.id = id
            self.price = price
            self.ratePlan = ratePlan
            self.state = state
            self.zone = zone
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly": .weekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Trial": .trial
            case "Provisioned": .provisioned
            case "Paid": .paid
            case "AwaitingPayment": .awaitingPayment
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "Expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trial: "Trial"
        case .provisioned: "Provisioned"
        case .paid: "Paid"
        case .awaitingPayment: "AwaitingPayment"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .expired: "Expired"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trial
        case provisioned
        case paid
        case awaitingPayment
        case cancelled
        case failed
        case expired
        case other(String)
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zone: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Action: Action.Interface, Sendable {
        public protocol Interface {
            var append: CloudflareContracts28.Accounts.Subscriptions.Action.Append { get }
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.Action: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CancelReason: CancelReason.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, subscriptionIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsCancelReasonResponseSingle
            func create(
                accountId: String,
                subscriptionIdentifier: String,
                _ request: CloudflareContracts28.Accounts.Subscriptions.CancelReason.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsCancelReasonResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelReason: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Subscriptions.CancelReason.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "subscriptions"
        \.subscriptionIdentifier
        "cancel-reason"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsCancelReasonResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsCancelReasonResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelReason.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "subscriptions"
        \.subscriptionIdentifier
        "cancel-reason"
        HTTP.Body.json(CloudflareContracts28.Accounts.Subscriptions.CancelReason.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsCancelReasonResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsCancelReasonResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelReason {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Subscriptions.CancelReason.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var other: String?
        public var reasonCode: [String]?

        public init(other: String? = nil, reasonCode: [String]? = nil) {
            self.other = other
            self.reasonCode = reasonCode
        }
    }
}
