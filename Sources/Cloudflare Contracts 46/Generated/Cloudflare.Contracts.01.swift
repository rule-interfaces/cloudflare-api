public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts46.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLog: AuditLog.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                issueId: String,
                _ query: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog: HTTP.Interface {}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.ListAccountOrZoneAccountOrZoneIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/audit-log", "client/v4/zones/{}/security-center/insights/audit-log")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights/audit-log"
        HTTP.Query.form(CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterAuditLogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterAuditLogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.ListAccountOrZoneAccountOrZoneIdIssueId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/{}/audit-log", "client/v4/zones/{}/security-center/insights/{}/audit-log")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights"
        \.issueId
        "audit-log"
        HTTP.Query.form(CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterAuditLogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterAuditLogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog {
    public enum Request {}
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountOrZoneAccountOrZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var fieldChanged: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.FieldChanged?
        public var changedBy: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.Order?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            fieldChanged: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.FieldChanged? = nil,
            changedBy: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.Order? = nil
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

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountOrZoneAccountOrZoneIdIssueIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var fieldChanged: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.FieldChanged?
        public var changedBy: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.Order?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            fieldChanged: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.FieldChanged? = nil,
            changedBy: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.Order? = nil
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

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.FieldChanged {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery {
    public enum FieldChanged: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case userClassification = "user_classification"
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.FieldChanged {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery {
    public enum FieldChanged: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case userClassification = "user_classification"
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
