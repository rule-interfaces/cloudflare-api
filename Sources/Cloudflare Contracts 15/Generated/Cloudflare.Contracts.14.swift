public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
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
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts15.Accounts.Builds.Triggers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnvironmentVariables: EnvironmentVariables.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get
            func update(
                accountId: String,
                triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: [String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Request.UpdateBody]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update
            func delete(accountId: String, triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, environmentVariableKey: String) async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environment_variables"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environment_variables"
        HTTP.Body.json([String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Request.UpdateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environment_variables"
        \.environmentVariableKey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BuildsAPIResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BuildsAPIResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var isSecret: Bool
        public var value: String

        public init(isSecret: Bool, value: String) {
            self.isSecret = isSecret
            self.value = value
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get.Result]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(
            errors: [Cloudflare.BuildsApiError],
            messages: [String],
            result: [String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get.Result],
            success: Bool,
            resultInfo: Cloudflare.BuildsPaginationInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update.Result]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(
            errors: [Cloudflare.BuildsApiError],
            messages: [String],
            result: [String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update.Result],
            success: Bool,
            resultInfo: Cloudflare.BuildsPaginationInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isSecret: Bool
        public var value: String?

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isSecret: Bool, value: String? = nil) {
            self.createdOn = createdOn
            self.isSecret = isSecret
            self.value = value
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isSecret: Bool
        public var value: String?

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isSecret: Bool, value: String? = nil) {
            self.createdOn = createdOn
            self.isSecret = isSecret
            self.value = value
        }
    }
}

extension CloudflareContracts15.Accounts.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Triggers: Triggers.Interface, Sendable {
        public protocol Interface {
            var environmentVariables: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Triggers.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.Reply.Create
            func update(
                accountId: String,
                triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts15.Accounts.Builds.Triggers.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.Reply.Update
            func delete(accountId: String, triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse
            func builds(
                accountId: String,
                triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts15.Accounts.Builds.Triggers.Request.Builds
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.Reply.Builds
            func purgeBuildCache(accountId: String, triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Triggers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Triggers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Triggers.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Triggers.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Triggers.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Triggers.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Triggers.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BuildsAPIResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BuildsAPIResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Builds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "builds"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Triggers.Request.Builds.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Triggers.Reply.Builds.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Triggers.Reply.Builds.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.PurgeBuildCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/triggers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "purge_build_cache"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BuildsAPIResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BuildsAPIResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var branchExcludes: [String]
        public var branchIncludes: [String]
        public var buildCommand: String
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var deployCommand: String
        public var externalScriptId: String
        public var pathExcludes: [String]
        public var pathIncludes: [String]
        public var repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var rootDirectory: String
        public var triggerName: String
        public var buildCachingEnabled: Bool?

        public init(
            branchExcludes: [String],
            branchIncludes: [String],
            buildCommand: String,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deployCommand: String,
            externalScriptId: String,
            pathExcludes: [String],
            pathIncludes: [String],
            repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            rootDirectory: String,
            triggerName: String,
            buildCachingEnabled: Bool? = nil
        ) {
            self.branchExcludes = branchExcludes
            self.branchIncludes = branchIncludes
            self.buildCommand = buildCommand
            self.buildTokenUuid = buildTokenUuid
            self.deployCommand = deployCommand
            self.externalScriptId = externalScriptId
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.repoConnectionUuid = repoConnectionUuid
            self.rootDirectory = rootDirectory
            self.triggerName = triggerName
            self.buildCachingEnabled = buildCachingEnabled
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var branchExcludes: [String]?
        public var branchIncludes: [String]?
        public var buildCachingEnabled: Bool?
        public var buildCommand: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deployCommand: String?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var rootDirectory: String?
        public var triggerName: String?

        public init(
            branchExcludes: [String]? = nil,
            branchIncludes: [String]? = nil,
            buildCachingEnabled: Bool? = nil,
            buildCommand: String? = nil,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deployCommand: String? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            rootDirectory: String? = nil,
            triggerName: String? = nil
        ) {
            self.branchExcludes = branchExcludes
            self.branchIncludes = branchIncludes
            self.buildCachingEnabled = buildCachingEnabled
            self.buildCommand = buildCommand
            self.buildTokenUuid = buildTokenUuid
            self.deployCommand = deployCommand
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.rootDirectory = rootDirectory
            self.triggerName = triggerName
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var commitHash: String?
        public var seedRepo: Cloudflare.BuildsBuildSeedRepoInput?

        public init(branch: String? = nil, commitHash: String? = nil, seedRepo: Cloudflare.BuildsBuildSeedRepoInput? = nil) {
            self.branch = branch
            self.commitHash = commitHash
            self.seedRepo = seedRepo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsTriggerResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsTriggerResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsTriggerResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsTriggerResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Triggers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsBuildResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        @inline(never)
        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsBuildResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                externalScriptId: String,
                _ query: CloudflareContracts15.Accounts.Builds.Workers.Builds.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.List
            func create(
                accountId: String,
                externalScriptId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.Builds.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Create
            func retry(
                accountId: String,
                scriptTag: String,
                buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Retry
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.externalScriptId
        "builds"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Workers.Builds.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.externalScriptId
        "builds"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.Builds.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "builds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Retry.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Retry.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Request {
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

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var commitHash: String?
        public var seedRepo: Cloudflare.BuildsBuildSeedRepoInput?

        public init(branch: String? = nil, commitHash: String? = nil, seedRepo: Cloudflare.BuildsBuildSeedRepoInput? = nil) {
            self.branch = branch
            self.commitHash = commitHash
            self.seedRepo = seedRepo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [Cloudflare.BuildsBuildResponse]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: [Cloudflare.BuildsBuildResponse], success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsBuildResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        @inline(never)
        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsBuildResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retry: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsBuildResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        @inline(never)
        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsBuildResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}
