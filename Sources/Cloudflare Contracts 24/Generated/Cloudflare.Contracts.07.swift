public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts24.Accounts.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var deployments: CloudflareContracts24.Accounts.Pages.Projects.Deployments { get }
            var domains: CloudflareContracts24.Accounts.Pages.Projects.Domains { get }
            var source: CloudflareContracts24.Accounts.Pages.Projects.Source { get }
            var uploadToken: CloudflareContracts24.Accounts.Pages.Projects.UploadToken { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.Pages.Projects.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pages.Projects.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Create
            func get(accountId: String, projectName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Get
            func update(
                accountId: String,
                projectName: String,
                _ request: CloudflareContracts24.Accounts.Pages.Projects.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Update
            func delete(accountId: String, projectName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete
            func purgeBuildCache(accountId: String, projectName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pages.Projects.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pages.Projects.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        HTTP.Body.json(CloudflareContracts24.Accounts.Pages.Projects.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.PurgeBuildCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "purge_build_cache"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Request {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var productionBranch: String
        public var buildConfig: Cloudflare.BuildConfig?
        public var deploymentConfigs: Cloudflare.DeploymentConfigs?
        public var source: Cloudflare.Source6?

        @inline(never)
        public init(name: String, productionBranch: String, buildConfig: Cloudflare.BuildConfig? = nil, deploymentConfigs: Cloudflare.DeploymentConfigs? = nil, source: Cloudflare.Source6? = nil) {
            self.name = name
            self.productionBranch = productionBranch
            self.buildConfig = buildConfig
            self.deploymentConfigs = deploymentConfigs
            self.source = source
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var buildConfig: Cloudflare.BuildConfig?
        public var deploymentConfigs: Cloudflare.DeploymentConfigs?
        public var name: String?
        public var productionBranch: String?
        public var source: Cloudflare.Source6?

        @inline(never)
        public init(
            buildConfig: Cloudflare.BuildConfig? = nil,
            deploymentConfigs: Cloudflare.DeploymentConfigs? = nil,
            name: String? = nil,
            productionBranch: String? = nil,
            source: Cloudflare.Source6? = nil
        ) {
            self.buildConfig = buildConfig
            self.deploymentConfigs = deploymentConfigs
            self.name = name
            self.productionBranch = productionBranch
            self.source = source
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Reply.List.Success
        public var result: [Cloudflare.PagesProject]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.PagesProject], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Reply.List.Success,
            result: [Cloudflare.PagesProject],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Create.Success
        public var result: Cloudflare.PagesProject

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Create.Success, result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Get.Success
        public var result: Cloudflare.PagesProject

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Get.Success, result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Update.Success
        public var result: Cloudflare.PagesProject

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Update.Success, result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply {
    @Coded(keys: .snake)
    public struct PurgeBuildCache: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.List.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Create.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Update.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
