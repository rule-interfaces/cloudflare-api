public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts44.User.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts44.User.Analytics.Dashboard.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZoneAnalyticsApiUserDashboardResponse
        }
    }
}

extension CloudflareContracts44.User.Analytics.Dashboard: HTTP.Interface {}

extension CloudflareContracts44.User.Analytics.Dashboard.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/analytics/dashboard"
        HTTP.Query.form(CloudflareContracts44.User.Analytics.Dashboard.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZoneAnalyticsApiUserDashboardResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZoneAnalyticsApiUserDashboardResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Analytics.Dashboard {
    public enum Request {}
}

extension CloudflareContracts44.User.Analytics.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Cloudflare.ZoneAnalyticsApiSinceForm?
        public var until: Cloudflare.ZoneAnalyticsApiUntilForm?
        public var continuous: Bool?

        public init(since: Cloudflare.ZoneAnalyticsApiSinceForm? = nil, until: Cloudflare.ZoneAnalyticsApiUntilForm? = nil, continuous: Bool? = nil) {
            self.since = since
            self.until = until
            self.continuous = continuous
        }
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var dashboard: CloudflareContracts44.User.Analytics.Dashboard { get }
        }
    }
}

extension CloudflareContracts44.User.Analytics: HTTP.Interface {}

extension CloudflareContracts44.User.Argo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CountZonesEnabled: CountZonesEnabled.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigCountZonesResponse
        }
    }
}

extension CloudflareContracts44.User.Argo.CountZonesEnabled: HTTP.Interface {}

extension CloudflareContracts44.User.Argo.CountZonesEnabled.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/argo/count_zones_enabled"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArgoConfigCountZonesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArgoConfigCountZonesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Argo: Argo.Interface, Sendable {
        public protocol Interface {
            var countZonesEnabled: CloudflareContracts44.User.Argo.CountZonesEnabled { get }
        }
    }
}

extension CloudflareContracts44.User.Argo: HTTP.Interface {}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts44.User.AuditLogs.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsResponseCollection
        }
    }
}

extension CloudflareContracts44.User.AuditLogs: HTTP.Interface {}

extension CloudflareContracts44.User.AuditLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/audit_logs"
        HTTP.Query.form(CloudflareContracts44.User.AuditLogs.Request.GetQuery.self)
    }
}

extension CloudflareContracts44.User.AuditLogs {
    public enum Request {}
}

extension CloudflareContracts44.User.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var export: Bool?
        @Named("action.type")
        public var actionType: String?
        @Named("actor.ip")
        public var actorIp: String?
        @Named("actor.email")
        public var actorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var since: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Since?
        public var before: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Before?
        @Named("zone.name")
        public var zoneName: String?
        public var direction: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?
        public var hideUserLogs: Bool?

        public init(
            id: String? = nil,
            export: Bool? = nil,
            actionType: String? = nil,
            actorIp: String? = nil,
            actorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            since: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Since? = nil,
            before: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Before? = nil,
            zoneName: String? = nil,
            direction: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil,
            hideUserLogs: Bool? = nil
        ) {
            self.id = id
            self.export = export
            self.actionType = actionType
            self.actorIp = actorIp
            self.actorEmail = actorEmail
            self.since = since
            self.before = before
            self.zoneName = zoneName
            self.direction = direction
            self.perPage = perPage
            self.page = page
            self.hideUserLogs = hideUserLogs
        }
    }
}

extension CloudflareContracts44.User.AuditLogs.Request.GetQuery.Since {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields, node) { return .date(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields.serialize(value, into: &node)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts44.User.AuditLogs.Request.GetQuery.Before {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields, node) { return .date(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields.serialize(value, into: &node)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts44.User.AuditLogs.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.AuditLogs.Request.GetQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}

extension CloudflareContracts44.User.AuditLogs.Request.GetQuery {
    public indirect enum Before: Hashable, Sendable, Form.Coded {
        case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}

extension CloudflareContracts44.User.AuditLogs.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension CloudflareContracts44.User.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts44.User.Billing.History.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingHistoryCollection
        }
    }
}

extension CloudflareContracts44.User.Billing.History: HTTP.Interface {}

extension CloudflareContracts44.User.Billing.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/billing/history"
        HTTP.Query.form(CloudflareContracts44.User.Billing.History.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBillingHistoryCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBillingHistoryCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Billing.History {
    public enum Request {}
}

extension CloudflareContracts44.User.Billing.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts44.User.Billing.History.Request.ListQuery.Order?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?
        public var action: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts44.User.Billing.History.Request.ListQuery.Order? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil,
            action: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.occurredAt = occurredAt
            self.type = type
            self.action = action
        }
    }
}

extension CloudflareContracts44.User.Billing.History.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Billing.History.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case type
        case occurredAt = "occurred_at"
        case action
    }
}

extension CloudflareContracts44.User.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle
        }
    }
}

extension CloudflareContracts44.User.Billing.Profile: HTTP.Interface {}

extension CloudflareContracts44.User.Billing.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/billing/profile"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBillingResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBillingResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var history: CloudflareContracts44.User.Billing.History { get }
            var profile: CloudflareContracts44.User.Billing.Profile { get }
        }
    }
}

extension CloudflareContracts44.User.Billing: HTTP.Interface {}
