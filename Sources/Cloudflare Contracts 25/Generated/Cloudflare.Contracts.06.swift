public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tables: Tables.Interface, Sendable {
        public protocol Interface {
            var maintenanceConfigs: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs { get }
            var maintenanceRuns: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns { get }
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                _ query: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Request.GetAccountIdBucketNameNamespaceQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "namespaces"
        \.namespace
        "tables"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Request.GetAccountIdBucketNameNamespaceQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceTableName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "namespaces"
        \.namespace
        "tables"
        \.tableName
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Request {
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

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply {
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

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply {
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

extension CloudflareContracts25.Accounts.R2Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var tables: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables { get }
            func get(
                accountId: String,
                bucketName: String,
                _ query: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Reply.Get
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "namespaces"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Request {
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

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Reply {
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

extension CloudflareContracts25.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct R2Catalog: R2Catalog.Interface, Sendable {
        public protocol Interface {
            var credential: CloudflareContracts25.Accounts.R2Catalog.Credential { get }
            var maintenanceConfigs: CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs { get }
            var namespaces: CloudflareContracts25.Accounts.R2Catalog.Namespaces { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountId
            func get(accountId: String, bucketName: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountIdBucketName
            func delete(accountId: String, bucketName: String, _ query: CloudflareContracts25.Accounts.R2Catalog.Request.DeleteQuery) async throws(Cloudflare.Failure)
            func disable(accountId: String, bucketName: String) async throws(Cloudflare.Failure)
            func enable(
                accountId: String,
                bucketName: String,
                _ request: CloudflareContracts25.Accounts.R2Catalog.Request.Enable
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Reply.Enable
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.GetAccountIdBucketName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountIdBucketName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountIdBucketName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "delete"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2Catalog.Request.DeleteQuery.self)
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Disable: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "disable"
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "enable"
        HTTP.Body.json(CloudflareContracts25.Accounts.R2Catalog.Request.Enable.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Reply.Enable.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Reply.Enable.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        public var credential: Cloudflare.R2DataCatalogCatalogCredentialRequest?
        public var jurisdiction: CloudflareContracts25.Accounts.R2Catalog.Request.Enable.Jurisdiction?

        public init(credential: Cloudflare.R2DataCatalogCatalogCredentialRequest? = nil, jurisdiction: CloudflareContracts25.Accounts.R2Catalog.Request.Enable.Jurisdiction? = nil) {
            self.credential = credential
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalogList?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalogList? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalog?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalog? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalogActivationResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalogActivationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Request.Enable.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Request.Enable {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case fedramp
        case other(String)
    }
}
