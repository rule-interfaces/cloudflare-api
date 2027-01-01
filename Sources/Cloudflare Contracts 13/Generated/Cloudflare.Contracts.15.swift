public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_8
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

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaintenanceRuns: MaintenanceRuns.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String,
                _ query: CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Reply.Get
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns: HTTP.Interface {}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "namespaces"
        \.namespace
        "tables"
        \.tableName
        "maintenance-runs"
        HTTP.Query.form(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogMaintenanceRunsResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogMaintenanceRunsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tables: Tables.Interface, Sendable {
        public protocol Interface {
            var maintenanceConfigs: CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs { get }
            var maintenanceRuns: CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns { get }
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                _ query: CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Request.GetAccountIdBucketNameNamespaceQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables: HTTP.Interface {}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "namespaces"
        \.namespace
        "tables"
        HTTP.Query.form(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Request.GetAccountIdBucketNameNamespaceQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceTableName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "namespaces"
        \.namespace
        "tables"
        \.tableName
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdBucketNameNamespaceQuery: Hashable, Sendable, Form.Coded {
        public var pageToken: String?
        public var pageSize: Int64?
        public var returnUuids: Bool?
        public var returnDetails: Bool?

        public init(pageToken: String? = nil, pageSize: Int64? = nil, returnUuids: Bool? = nil, returnDetails: Bool? = nil) {
            self.pageToken = pageToken
            self.pageSize = pageSize
            self.returnUuids = returnUuids
            self.returnDetails = returnDetails
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketNameNamespaceQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogTableListResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogTableListResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketNameNamespaceTableName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogGetTableResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogGetTableResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var tables: CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables { get }
            func get(
                accountId: String,
                bucketName: String,
                _ query: CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Reply.Get
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces: HTTP.Interface {}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "basin-catalog"
        \.bucketName
        "namespaces"
        HTTP.Query.form(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageToken: String?
        public var pageSize: Int64?
        public var parent: String?
        public var returnUuids: Bool?
        public var returnDetails: Bool?

        public init(pageToken: String? = nil, pageSize: Int64? = nil, parent: String? = nil, returnUuids: Bool? = nil, returnDetails: Bool? = nil) {
            self.pageToken = pageToken
            self.pageSize = pageSize
            self.parent = parent
            self.returnUuids = returnUuids
            self.returnDetails = returnDetails
        }
    }
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogNamespaceListResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogNamespaceListResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}
