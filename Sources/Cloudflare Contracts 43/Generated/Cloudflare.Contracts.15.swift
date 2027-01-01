public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var batches: CloudflareContracts43.Subscriptions.Batches { get }
            func list(_ query: CloudflareContracts43.Subscriptions.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionListResponse
            func create(_ request: CloudflareContracts43.Subscriptions.Request.CreateRequest) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionIdResponse
            func get(subscriptionId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionResponse
            func delete(subscriptionId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionIdResponse
            func consume(subscriptionId: String, _ request: CloudflareContracts43.Subscriptions.Request.Consume) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2ConsumeResponse
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts43.Subscriptions.Request.ListAccountOrZoneQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseCollection
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle
        }
    }
}

extension CloudflareContracts43.Subscriptions: HTTP.Interface {}

extension CloudflareContracts43.Subscriptions.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "subscriptions"
        HTTP.Query.form(CloudflareContracts43.Subscriptions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2SubscriptionListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2SubscriptionListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "subscriptions"
        HTTP.Body.json(CloudflareContracts43.Subscriptions.Request.CreateRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2SubscriptionIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2SubscriptionIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "subscriptions"
        \.subscriptionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2SubscriptionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2SubscriptionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "subscriptions"
        \.subscriptionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2SubscriptionIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2SubscriptionIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.Consume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "subscriptions"
        \.subscriptionId
        "consume"
        HTTP.Body.json(CloudflareContracts43.Subscriptions.Request.Consume.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2ConsumeResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2ConsumeResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.ListAccountOrZone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/subscriptions",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "subscriptions"
        HTTP.Query.form(CloudflareContracts43.Subscriptions.Request.ListAccountOrZoneQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsAccountSubscriptionResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsAccountSubscriptionResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.CreateAccountOrZone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/subscriptions", "client/v4/zones/{}/subscriptions")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "subscriptions"
        HTTP.Body.json(CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsAccountSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsAccountSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions {
    public enum Request {}
}

extension CloudflareContracts43.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var startAt: CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt

        public init(name: String, startAt: CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt) {
            self.name = name
            self.startAt = startAt
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consume: Hashable, Sendable, JSON.Coded {
        public var maxRecords: Int64
        public var workerId: String

        public init(maxRecords: Int64, workerId: String) {
            self.maxRecords = maxRecords
            self.workerId = workerId
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountOrZoneQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccountOrZone: Hashable, Sendable, JSON.Coded {
        public var app: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.State?
        public var zone: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Zone?

        public init(
            app: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.State? = nil,
            zone: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Zone? = nil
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

extension CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "earliest": .earliest
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .earliest: "earliest"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case earliest
        case latest
        case other(String)
    }
}

extension CloudflareContracts43.Subscriptions.Request.CreateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAt: Hashable, Sendable, JSON.Coded {
        public var type: CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt.TypeValue

        public init(type: CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt.TypeValue) {
            self.type = type
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Frequency {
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

extension CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.State {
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

extension CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone {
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

extension CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone {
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
