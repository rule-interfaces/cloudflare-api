public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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

extension CloudflareContracts15.Accounts.Builds.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Triggers: Triggers.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, externalScriptId: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Triggers.Reply.List
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Triggers: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Workers.Triggers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.externalScriptId
        "triggers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Triggers.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Triggers.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Triggers {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Triggers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [Cloudflare.BuildsTriggerResponse]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: [Cloudflare.BuildsTriggerResponse], success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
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
    public struct DeployHooks: DeployHooks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.List
            func create(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Create
            func get(
                accountId: String,
                scriptName: String,
                deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Get
            func replace(
                accountId: String,
                scriptName: String,
                deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Replace
            func delete(
                accountId: String,
                scriptName: String,
                deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Delete
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptName
        "deploy_hooks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptName
        "deploy_hooks"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptName
        "deploy_hooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptName
        "deploy_hooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptName
        "deploy_hooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var deployHookName: String

        public init(branch: String, deployHookName: String) {
            self.branch = branch
            self.deployHookName = deployHookName
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var deployHookName: String

        public init(branch: String, deployHookName: String) {
            self.branch = branch
            self.deployHookName = deployHookName
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [Cloudflare.BuildsDetailedDeployHookResponse]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: [Cloudflare.BuildsDetailedDeployHookResponse], success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsDeployHookResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsDeployHookResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsDeployHookResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsDeployHookResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsDeployHookResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsDeployHookResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsDeployHookResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsDeployHookResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                scriptTag: String,
                previewId: String,
                _ query: CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.List
            func create(
                accountId: String,
                scriptTag: String,
                previewId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.Create
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "previews"
        \.previewId
        "builds"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/workers"
        \.scriptTag
        "previews"
        \.previewId
        "builds"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request {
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

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request {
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

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply {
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

extension CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply {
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
