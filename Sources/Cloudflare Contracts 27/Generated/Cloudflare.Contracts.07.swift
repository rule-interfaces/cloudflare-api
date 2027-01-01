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

extension CloudflareContracts27.Accounts.SecretsStore {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var secrets: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreStoresResponseCollection
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreStoreResponse
            func get(accountId: String, storeId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreStoreResponse
            func delete(
                accountId: String,
                storeId: String,
                _ query: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreDeleteResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreStoresResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreStoresResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecretsStore.Stores.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreStoreResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreStoreResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreStoreResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreStoreResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        HTTP.Query.form(CloudflareContracts27.Accounts.SecretsStore.Stores.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Order?
        public var search: String?

        public init(
            direction: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Order? = nil,
            search: String? = nil
        ) {
            self.direction = direction
            self.page = page
            self.perPage = perPage
            self.order = order
            self.search = search
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case created
        case modified
    }
}

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecretsStore: SecretsStore.Interface, Sendable {
        public protocol Interface {
            var quota: CloudflareContracts27.Accounts.SecretsStore.Quota { get }
            var stores: CloudflareContracts27.Accounts.SecretsStore.Stores { get }
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLog: AuditLog.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse
            func list(
                accountId: String,
                issueId: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.ListAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights/audit-log"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterAuditLogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterAuditLogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.ListAccountIdIssueId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/insights"
        \.issueId
        "audit-log"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterAuditLogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterAuditLogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var fieldChanged: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.FieldChanged?
        public var changedBy: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.Order?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            fieldChanged: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.FieldChanged? = nil,
            changedBy: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.Order? = nil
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

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdIssueIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var fieldChanged: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.FieldChanged?
        public var changedBy: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var order: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.Order?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            fieldChanged: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.FieldChanged? = nil,
            changedBy: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            order: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.Order? = nil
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

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.FieldChanged {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery {
    public enum FieldChanged: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case userClassification = "user_classification"
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.FieldChanged {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery {
    public enum FieldChanged: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case userClassification = "user_classification"
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
