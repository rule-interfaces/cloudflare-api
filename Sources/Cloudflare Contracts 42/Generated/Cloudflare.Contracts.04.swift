public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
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

extension CloudflareContracts42.Zones.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Universal: Universal.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts42.Zones.Ssl.Universal.Settings { get }
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Universal: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.Ssl.Verification.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslVerificationResponseCollection
            func update(
                zoneId: String,
                certificatePackId: String,
                _ request: CloudflareContracts42.Zones.Ssl.Verification.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Verification: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.Verification.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ssl/verification"
        HTTP.Query.form(CloudflareContracts42.Zones.Ssl.Verification.Request.ListQuery.self)
    }
}

extension CloudflareContracts42.Zones.Ssl.Verification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "ssl/verification"
        \.certificatePackId
        HTTP.Body.json(CloudflareContracts42.Zones.Ssl.Verification.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.Verification {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Ssl.Verification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var retry: Bool?

        public init(retry: Bool? = nil) {
            self.retry = retry
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Verification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var validationMethod: CloudflareContracts42.Zones.Ssl.Verification.Request.Update.ValidationMethod?

        public init(validationMethod: CloudflareContracts42.Zones.Ssl.Verification.Request.Update.ValidationMethod? = nil) {
            self.validationMethod = validationMethod
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Verification.Request.Update.ValidationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "cname": .cname
            case "txt": .txt
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .cname: "cname"
        case .txt: "txt"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Verification.Request.Update {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case cname
        case txt
        case email
        case other(String)
    }
}

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ssl: Ssl.Interface, Sendable {
        public protocol Interface {
            var analyze: CloudflareContracts42.Zones.Ssl.Analyze { get }
            var certificatePacks: CloudflareContracts42.Zones.Ssl.CertificatePacks { get }
            var recommendation: CloudflareContracts42.Zones.Ssl.Recommendation { get }
            var universal: CloudflareContracts42.Zones.Ssl.Universal { get }
            var verification: CloudflareContracts42.Zones.Ssl.Verification { get }
        }
    }
}

extension CloudflareContracts42.Zones.Ssl: HTTP.Interface {}

extension CloudflareContracts42.Zones.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse
        }
    }
}

extension CloudflareContracts42.Zones.Stream.Usage: HTTP.Interface {}

extension CloudflareContracts42.Zones.Stream.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "stream/usage"
        HTTP.Query.form(CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.UsageAnalyticsStreamUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.UsageAnalyticsStreamUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Stream.Usage {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Stream.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeDelta: CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery.TimeDelta?
        public var limit: Int64?
        public var filters: String?

        public init(
            metrics: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDelta: CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery.TimeDelta? = nil,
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

extension CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case quarter
        case year
    }
}

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts42.Zones.Stream.Usage { get }
        }
    }
}

extension CloudflareContracts42.Zones.Stream: HTTP.Interface {}

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscription: Subscription.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle
            func create(zoneId: String, _ request: CloudflareContracts42.Zones.Subscription.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle
            func replace(zoneId: String, _ request: CloudflareContracts42.Zones.Subscription.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Subscription.Reply.Delete
        }
    }
}

extension CloudflareContracts42.Zones.Subscription: HTTP.Interface {}

extension CloudflareContracts42.Zones.Subscription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "subscription"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsZoneSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsZoneSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscription.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "subscription"
        HTTP.Body.json(CloudflareContracts42.Zones.Subscription.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsZoneSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsZoneSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscription.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "subscription"
        HTTP.Body.json(CloudflareContracts42.Zones.Subscription.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsZoneSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsZoneSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscription.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "subscription"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Subscription.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Subscription.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Subscription {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var app: CloudflareContracts42.Zones.Subscription.Request.Create.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: CloudflareContracts42.Zones.Subscription.Request.Create.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: CloudflareContracts42.Zones.Subscription.Request.Create.State?
        public var zone: CloudflareContracts42.Zones.Subscription.Request.Create.Zone?

        public init(
            app: CloudflareContracts42.Zones.Subscription.Request.Create.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: CloudflareContracts42.Zones.Subscription.Request.Create.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: CloudflareContracts42.Zones.Subscription.Request.Create.State? = nil,
            zone: CloudflareContracts42.Zones.Subscription.Request.Create.Zone? = nil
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

extension CloudflareContracts42.Zones.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var app: CloudflareContracts42.Zones.Subscription.Request.Replace.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: CloudflareContracts42.Zones.Subscription.Request.Replace.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: CloudflareContracts42.Zones.Subscription.Request.Replace.State?
        public var zone: CloudflareContracts42.Zones.Subscription.Request.Replace.Zone?

        public init(
            app: CloudflareContracts42.Zones.Subscription.Request.Replace.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: CloudflareContracts42.Zones.Subscription.Request.Replace.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: CloudflareContracts42.Zones.Subscription.Request.Replace.State? = nil,
            zone: CloudflareContracts42.Zones.Subscription.Request.Replace.Zone? = nil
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

extension CloudflareContracts42.Zones.Subscription {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.Subscription.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.Result43
        public let success: CloudflareContracts42.Zones.Subscription.Reply.Delete.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Result43) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.Result43, success: CloudflareContracts42.Zones.Subscription.Reply.Delete.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts42.Zones.Subscription.Request.Create.Frequency {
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

extension CloudflareContracts42.Zones.Subscription.Request.Create.State {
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

extension CloudflareContracts42.Zones.Subscription.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension CloudflareContracts42.Zones.Subscription.Request.Create {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Subscription.Request.Create {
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

extension CloudflareContracts42.Zones.Subscription.Request.Create {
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

extension CloudflareContracts42.Zones.Subscription.Request.Replace.Frequency {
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

extension CloudflareContracts42.Zones.Subscription.Request.Replace.State {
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

extension CloudflareContracts42.Zones.Subscription.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension CloudflareContracts42.Zones.Subscription.Request.Replace {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Subscription.Request.Replace {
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

extension CloudflareContracts42.Zones.Subscription.Request.Replace {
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

extension CloudflareContracts42.Zones.Subscription.Reply.Delete.Success {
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

extension CloudflareContracts42.Zones.Subscription.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
