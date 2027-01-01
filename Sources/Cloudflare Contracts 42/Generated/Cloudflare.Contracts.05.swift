public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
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

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts42.Zones.Subscriptions.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle
            func replace(zoneId: String, _ request: CloudflareContracts42.Zones.Subscriptions.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Subscriptions.Reply.Delete
        }
    }
}

extension CloudflareContracts42.Zones.Subscriptions: HTTP.Interface {}

extension CloudflareContracts42.Zones.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "subscriptions"
        HTTP.Body.json(CloudflareContracts42.Zones.Subscriptions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsZoneSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsZoneSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "subscriptions"
        HTTP.Body.json(CloudflareContracts42.Zones.Subscriptions.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsZoneSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsZoneSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "subscriptions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Subscriptions.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Subscriptions.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscriptions {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var app: CloudflareContracts42.Zones.Subscriptions.Request.Create.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: CloudflareContracts42.Zones.Subscriptions.Request.Create.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: CloudflareContracts42.Zones.Subscriptions.Request.Create.State?
        public var zone: CloudflareContracts42.Zones.Subscriptions.Request.Create.Zone?

        public init(
            app: CloudflareContracts42.Zones.Subscriptions.Request.Create.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: CloudflareContracts42.Zones.Subscriptions.Request.Create.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: CloudflareContracts42.Zones.Subscriptions.Request.Create.State? = nil,
            zone: CloudflareContracts42.Zones.Subscriptions.Request.Create.Zone? = nil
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

extension CloudflareContracts42.Zones.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var app: CloudflareContracts42.Zones.Subscriptions.Request.Replace.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: CloudflareContracts42.Zones.Subscriptions.Request.Replace.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: CloudflareContracts42.Zones.Subscriptions.Request.Replace.State?
        public var zone: CloudflareContracts42.Zones.Subscriptions.Request.Replace.Zone?

        public init(
            app: CloudflareContracts42.Zones.Subscriptions.Request.Replace.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: CloudflareContracts42.Zones.Subscriptions.Request.Replace.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: CloudflareContracts42.Zones.Subscriptions.Request.Replace.State? = nil,
            zone: CloudflareContracts42.Zones.Subscriptions.Request.Replace.Zone? = nil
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

extension CloudflareContracts42.Zones.Subscriptions {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.Result43
        public let success: CloudflareContracts42.Zones.Subscriptions.Reply.Delete.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Result43) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Result43, success: CloudflareContracts42.Zones.Subscriptions.Reply.Delete.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Request.Create.Frequency {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Create.State {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Request.Create {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Request.Create {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Create {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Replace.Frequency {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Replace.State {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Request.Replace {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Subscriptions.Request.Replace {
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

extension CloudflareContracts42.Zones.Subscriptions.Request.Replace {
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

extension CloudflareContracts42.Zones.Subscriptions.Reply.Delete.Success {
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

extension CloudflareContracts42.Zones.Subscriptions.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
