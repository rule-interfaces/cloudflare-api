public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts25.Accounts.R2Catalog.Credential {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, bucketName: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Reply.Get
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.Status: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "credential/status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.Status {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.Result30?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.Result30? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credential: Credential.Interface, Sendable {
        public protocol Interface {
            var status: CloudflareContracts25.Accounts.R2Catalog.Credential.Status { get }
            func callAsFunction(
                accountId: String,
                bucketName: String,
                _ request: CloudflareContracts25.Accounts.R2Catalog.Credential.RequestValues.CallAsFunction
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Credential.Reply.CallAsFunction
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "credential"
        HTTP.Body.json(CloudflareContracts25.Accounts.R2Catalog.Credential.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Credential.Reply.CallAsFunction.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Credential.Reply.CallAsFunction.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential {
    public enum RequestValues {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: JSON?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Credential.RequestValues.CallAsFunction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts25.Accounts.R2Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaintenanceConfigs: MaintenanceConfigs.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, bucketName: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Get
            func create(
                accountId: String,
                bucketName: String,
                _ request: CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "maintenance-configs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "maintenance-configs"
        HTTP.Body.json(CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var compaction: Cloudflare.R2DataCatalogCompactionUpdateParams?
        public var snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams?

        public init(compaction: Cloudflare.R2DataCatalogCompactionUpdateParams? = nil, snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams? = nil) {
            self.compaction = compaction
            self.snapshotExpiration = snapshotExpiration
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalogMaintenanceConfigResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalogMaintenanceConfigResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogCatalogMaintenanceConfig?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogCatalogMaintenanceConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaintenanceConfigs: MaintenanceConfigs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Get
            func create(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String,
                _ request: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Create
            func queue(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String,
                configurationType: String,
                _ request: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request.Queue
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Queue
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Get: HTTP.Operation {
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
        "maintenance-configs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2-catalog"
        \.bucketName
        "namespaces"
        \.namespace
        "tables"
        \.tableName
        "maintenance-configs"
        HTTP.Body.json(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Queue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        HTTP.Segment.Value<String>(after: "r2-catalog")
        HTTP.Segment.Value<String>(after: "namespaces")
        HTTP.Segment.Value<String>(after: "tables")
        HTTP.Segment.Value<String>(after: "maintenance-configs")
        "queue"
        HTTP.Body.json(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request.Queue.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Queue.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Queue.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var compaction: Cloudflare.R2DataCatalogTableCompactionUpdateParams?
        public var snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams?

        public init(compaction: Cloudflare.R2DataCatalogTableCompactionUpdateParams? = nil, snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams? = nil) {
            self.compaction = compaction
            self.snapshotExpiration = snapshotExpiration
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queue: Hashable, Sendable, JSON.Coded {
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.requestId = requestId
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogTableMaintenanceConfigResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogTableMaintenanceConfigResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogTableMaintenanceConfig?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogTableMaintenanceConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queue: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors2]
        public var messages: [Cloudflare.Errors2]
        public var success: Bool
        public var result: Cloudflare.R2DataCatalogQueueMaintenanceResponse?

        public init(errors: [Cloudflare.Errors2], messages: [Cloudflare.Errors2], success: Bool, result: Cloudflare.R2DataCatalogQueueMaintenanceResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaintenanceRuns: MaintenanceRuns.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                namespace: String,
                tableName: String,
                _ query: CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Reply.Get
        }
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Get: HTTP.Operation {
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
        "maintenance-runs"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Request {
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

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Reply {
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
