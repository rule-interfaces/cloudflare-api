public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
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

extension CloudflareContracts40.Zones.SecondaryDns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outgoing: Outgoing.Interface, Sendable {
        public protocol Interface {
            var disable: CloudflareContracts40.Zones.SecondaryDns.Outgoing.Disable { get }
            var enable: CloudflareContracts40.Zones.SecondaryDns.Outgoing.Enable { get }
            var forceNotify: CloudflareContracts40.Zones.SecondaryDns.Outgoing.ForceNotify { get }
            var status: CloudflareContracts40.Zones.SecondaryDns.Outgoing.Status { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseOutgoing
            func create(zoneId: String, _ request: CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseOutgoing
            func replace(zoneId: String, _ request: CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseOutgoing
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponseOutgoing.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponseOutgoing.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing"
        HTTP.Body.json(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponseOutgoing.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponseOutgoing.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing"
        HTTP.Body.json(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsSingleResponseOutgoing.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsSingleResponseOutgoing.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "secondary_dns/outgoing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecondaryDnsIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecondaryDnsIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var peers: [String]

        public init(id: String, name: String, peers: [String]) {
            self.id = id
            self.name = name
            self.peers = peers
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var peers: [String]

        public init(id: String, name: String, peers: [String]) {
            self.id = id
            self.name = name
            self.peers = peers
        }
    }
}

extension CloudflareContracts40.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecondaryDns: SecondaryDns.Interface, Sendable {
        public protocol Interface {
            var forceAxfr: CloudflareContracts40.Zones.SecondaryDns.ForceAxfr { get }
            var incoming: CloudflareContracts40.Zones.SecondaryDns.Incoming { get }
            var outgoing: CloudflareContracts40.Zones.SecondaryDns.Outgoing { get }
        }
    }
}

extension CloudflareContracts40.Zones.SecondaryDns: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLog: AuditLog.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse
            func list(
                zoneId: String,
                issueId: String,
                _ query: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.ListZoneIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "security-center/insights/audit-log"
        HTTP.Query.form(CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterAuditLogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterAuditLogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.ListZoneIdIssueId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "security-center/insights"
        \.issueId
        "audit-log"
        HTTP.Query.form(CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterAuditLogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterAuditLogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var fieldChanged: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.FieldChanged?
        public var changedBy: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.Order?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            fieldChanged: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.FieldChanged? = nil,
            changedBy: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.Order? = nil
        ) {
            self.perPage = perPage
            self.cursor = cursor
            self.fieldChanged = fieldChanged
            self.changedBy = changedBy
            self.since = since
            self.before = before
            self.order = order
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListZoneIdIssueIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var fieldChanged: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.FieldChanged?
        public var changedBy: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.Order?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            fieldChanged: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.FieldChanged? = nil,
            changedBy: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.Order? = nil
        ) {
            self.perPage = perPage
            self.cursor = cursor
            self.fieldChanged = fieldChanged
            self.changedBy = changedBy
            self.since = since
            self.before = before
            self.order = order
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.FieldChanged {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery {
    public enum FieldChanged: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case userClassification = "user_classification"
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.FieldChanged {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery {
    public enum FieldChanged: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case userClassification = "user_classification"
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
