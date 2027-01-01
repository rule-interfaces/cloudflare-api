public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension CloudflareContracts22.Accounts.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            var destination: CloudflareContracts22.Accounts.Logpush.Validate.Destination { get }
            var origin: CloudflareContracts22.Accounts.Logpush.Validate.Origin { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Validate: HTTP.Interface {}

extension CloudflareContracts22.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logpush: Logpush.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts22.Accounts.Logpush.Datasets { get }
            var jobs: CloudflareContracts22.Accounts.Logpush.Jobs { get }
            var ownership: CloudflareContracts22.Accounts.Logpush.Ownership { get }
            var transformers: CloudflareContracts22.Accounts.Logpush.Transformers { get }
            var validate: CloudflareContracts22.Accounts.Logpush.Validate { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Audit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductCategories: ProductCategories.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2ProductCategoriesResponseCollection
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.ProductCategories: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Audit.ProductCategories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/audit/product_categories"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaAuditLogsV2ProductCategoriesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaAuditLogsV2ProductCategoriesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2HistoryResponseCollection
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.History: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Audit.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/audit"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "history"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaAuditLogsV2HistoryResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaAuditLogsV2HistoryResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.History {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.Audit.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var actionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var direction: CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery.Direction?
        public var limit: Int64?
        public var cursor: String?

        public init(
            actionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            direction: CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery.Direction? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.actionTime = actionTime
            self.since = since
            self.before = before
            self.direction = direction
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
