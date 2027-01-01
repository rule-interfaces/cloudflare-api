public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_6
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

extension CloudflareContracts15.Accounts.Builds.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Previews: Previews.Interface, Sendable {
        public protocol Interface {
            var builds: CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds { get }
            func list(
                accountId: String,
                scriptTag: String,
                _ query: CloudflareContracts15.Accounts.Builds.Workers.Previews.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.List
            func get(accountId: String, scriptTag: String, previewId: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Get
            func update(
                accountId: String,
                scriptTag: String,
                previewId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.Previews.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Update
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "previews"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Workers.Previews.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "previews"
        \.previewId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "previews"
        \.previewId
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.Previews.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var autoBuild: Bool?
        public var autoDelete: Bool?
        public var branch: String?
        public var settings: Cloudflare.BuildsUpdateWorkerBuildSettingsInput?

        public init(autoBuild: Bool? = nil, autoDelete: Bool? = nil, branch: String? = nil, settings: Cloudflare.BuildsUpdateWorkerBuildSettingsInput? = nil) {
            self.autoBuild = autoBuild
            self.autoDelete = autoDelete
            self.branch = branch
            self.settings = settings
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [Cloudflare.BuildsPreviewSummary]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: [Cloudflare.BuildsPreviewSummary], success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsPreviewResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsPreviewResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsPreviewResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsPreviewResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            var builds: CloudflareContracts15.Accounts.Builds.Workers.Builds { get }
            var triggers: CloudflareContracts15.Accounts.Builds.Workers.Triggers { get }
            var deployHooks: CloudflareContracts15.Accounts.Builds.Workers.DeployHooks { get }
            var previews: CloudflareContracts15.Accounts.Builds.Workers.Previews { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Create
            func get(accountId: String, scriptTag: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Get
            func update(
                accountId: String,
                scriptTag: String,
                _ query: CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Update
            func delete(accountId: String, scriptTag: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Delete
            func migrateToPreviews(
                accountId: String,
                scriptTag: String,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.Request.MigrateToPreviews
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.MigrateToPreviews
            func purgeBuildCache(accountId: String, scriptTag: String) async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Workers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.MigrateToPreviews: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "migrate_to_previews"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.Request.MigrateToPreviews.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Reply.MigrateToPreviews.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Reply.MigrateToPreviews.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.PurgeBuildCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "purge_build_cache"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BuildsAPIResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BuildsAPIResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var gitRepository: Cloudflare.BuildsCreateWorkerGitRepositoryInput
        public var previewsBaseConfig: Cloudflare.BuildsCreateWorkerBuildSettingsInput
        public var previewsEnabled: Bool
        public var productionSettings: Cloudflare.BuildsCreateWorkerBuildSettingsInput
        public var scriptTag: String

        public init(
            gitRepository: Cloudflare.BuildsCreateWorkerGitRepositoryInput,
            previewsBaseConfig: Cloudflare.BuildsCreateWorkerBuildSettingsInput,
            previewsEnabled: Bool,
            productionSettings: Cloudflare.BuildsCreateWorkerBuildSettingsInput,
            scriptTag: String
        ) {
            self.gitRepository = gitRepository
            self.previewsBaseConfig = previewsBaseConfig
            self.previewsEnabled = previewsEnabled
            self.productionSettings = productionSettings
            self.scriptTag = scriptTag
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var patchExistingPreviews: CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery.PatchExistingPreviews?

        public init(patchExistingPreviews: CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery.PatchExistingPreviews? = nil) {
            self.patchExistingPreviews = patchExistingPreviews
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var gitRepository: CloudflareContracts15.Accounts.Builds.Workers.Request.Update.GitRepository?
        public var previewsBaseConfig: Cloudflare.BuildsUpdateWorkerBuildSettingsInput?
        public var previewsEnabled: Bool?
        public var productionSettings: Cloudflare.BuildsUpdateWorkerBuildSettingsInput?

        public init(
            gitRepository: CloudflareContracts15.Accounts.Builds.Workers.Request.Update.GitRepository? = nil,
            previewsBaseConfig: Cloudflare.BuildsUpdateWorkerBuildSettingsInput? = nil,
            previewsEnabled: Bool? = nil,
            productionSettings: Cloudflare.BuildsUpdateWorkerBuildSettingsInput? = nil
        ) {
            self.gitRepository = gitRepository
            self.previewsBaseConfig = previewsBaseConfig
            self.previewsEnabled = previewsEnabled
            self.productionSettings = productionSettings
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrateToPreviews: Hashable, Sendable, JSON.Coded {
        public var deployCommand: String?

        public init(deployCommand: String? = nil) {
            self.deployCommand = deployCommand
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsWorkerResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsWorkerResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsWorkerResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsWorkerResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsWorkerResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsWorkerResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: String
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: String, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrateToPreviews: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsWorkerResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsWorkerResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery.PatchExistingPreviews {
    public var description: String { rawValue }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery {
    public enum PatchExistingPreviews: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitRepository: Hashable, Sendable, JSON.Coded {
        public var branch: String?

        public init(branch: String? = nil) {
            self.branch = branch
        }
    }
}

extension CloudflareContracts15.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var account: CloudflareContracts15.Accounts.Builds.Account { get }
            var builds: CloudflareContracts15.Accounts.Builds.Builds { get }
            var repos: CloudflareContracts15.Accounts.Builds.Repos { get }
            var tokens: CloudflareContracts15.Accounts.Builds.Tokens { get }
            var triggers: CloudflareContracts15.Accounts.Builds.Triggers { get }
            var workers: CloudflareContracts15.Accounts.Builds.Workers { get }
        }
    }
}

extension CloudflareContracts15.Accounts.Builds: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.Bulk.Subscriptions.Request.CreateQuery,
                _ request: CloudflareContracts15.Accounts.Bulk.Subscriptions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBulkAccountSubscriptionResponse
        }
    }
}

extension CloudflareContracts15.Accounts.Bulk.Subscriptions: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Bulk.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "bulk/subscriptions"
        HTTP.Query.form(CloudflareContracts15.Accounts.Bulk.Subscriptions.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.Bulk.Subscriptions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsBulkAccountSubscriptionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsBulkAccountSubscriptionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Bulk.Subscriptions {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Bulk.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var idempKey: String?

        public init(idempKey: String? = nil) {
            self.idempKey = idempKey
        }
    }
}

extension CloudflareContracts15.Accounts.Bulk.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var couponCode: String?
        public var paymentHoldId: Int64?
        public var subscriptions: [Cloudflare.BillSubsSubscriptionV2]?
        public var userIsOnSession: Bool?

        public init(couponCode: String? = nil, paymentHoldId: Int64? = nil, subscriptions: [Cloudflare.BillSubsSubscriptionV2]? = nil, userIsOnSession: Bool? = nil) {
            self.couponCode = couponCode
            self.paymentHoldId = paymentHoldId
            self.subscriptions = subscriptions
            self.userIsOnSession = userIsOnSession
        }
    }
}

extension CloudflareContracts15.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var subscriptions: CloudflareContracts15.Accounts.Bulk.Subscriptions { get }
        }
    }
}

extension CloudflareContracts15.Accounts.Bulk: HTTP.Interface {}
