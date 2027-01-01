public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts24.Accounts.Pages.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var history: CloudflareContracts24.Accounts.Pages.Projects.Deployments.History { get }
            var tails: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails { get }
            func list(
                accountId: String,
                projectName: String,
                _ query: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List
            func create(
                accountId: String,
                projectName: String,
                _ request: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create
            func get(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get
            func delete(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete
            func retry(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry
            func rollback(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Body.multipart(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rollback"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var env: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery.Env?
        public var page: Int64?
        public var perPage: Int64?

        public init(env: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery.Env? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.env = env
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var headers: HTTP.Body.Multipart.File?
        public var redirects: HTTP.Body.Multipart.File?
        public var routesJson: HTTP.Body.Multipart.File?
        public var workerBundle: HTTP.Body.Multipart.File?
        public var workerJs: HTTP.Body.Multipart.File?
        public var functionsFilepathRoutingConfigJson: HTTP.Body.Multipart.File?
        public var branch: String?
        public var commitDirty: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values.CommitDirty?
        public var commitHash: String?
        public var commitMessage: String?
        public var manifest: String?
        public var pagesBuildOutputDir: String?
        public var wranglerConfigHash: String?

        public init(
            headers: HTTP.Body.Multipart.File? = nil,
            redirects: HTTP.Body.Multipart.File? = nil,
            routesJson: HTTP.Body.Multipart.File? = nil,
            workerBundle: HTTP.Body.Multipart.File? = nil,
            workerJs: HTTP.Body.Multipart.File? = nil,
            functionsFilepathRoutingConfigJson: HTTP.Body.Multipart.File? = nil,
            branch: String? = nil,
            commitDirty: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values.CommitDirty? = nil,
            commitHash: String? = nil,
            commitMessage: String? = nil,
            manifest: String? = nil,
            pagesBuildOutputDir: String? = nil,
            wranglerConfigHash: String? = nil
        ) {
            self.headers = headers
            self.redirects = redirects
            self.routesJson = routesJson
            self.workerBundle = workerBundle
            self.workerJs = workerJs
            self.functionsFilepathRoutingConfigJson = functionsFilepathRoutingConfigJson
            self.branch = branch
            self.commitDirty = commitDirty
            self.commitHash = commitHash
            self.commitMessage = commitMessage
            self.manifest = manifest
            self.pagesBuildOutputDir = pagesBuildOutputDir
            self.wranglerConfigHash = wranglerConfigHash
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List.Success
        public var result: [Cloudflare.PagesDeployment]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.PagesDeployment], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List.Success,
            result: [Cloudflare.PagesDeployment],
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create.Success
        public var result: Cloudflare.PagesDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create.Success,
            result: Cloudflare.PagesDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get.Success
        public var result: Cloudflare.PagesDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get.Success,
            result: Cloudflare.PagesDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retry: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry.Success
        public var result: Cloudflare.PagesDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry.Success,
            result: Cloudflare.PagesDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback.Success
        public var result: Cloudflare.PagesDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback.Success,
            result: Cloudflare.PagesDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery.Env {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery {
    public enum Env: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production
        case preview
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values.CommitDirty {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values {
    public enum CommitDirty: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            headers: files["_headers"]?.first,
            redirects: files["_redirects"]?.first,
            routesJson: files["_routes.json"]?.first,
            workerBundle: files["_worker.bundle"]?.first,
            workerJs: files["_worker.js"]?.first,
            functionsFilepathRoutingConfigJson: files["functions-filepath-routing-config.json"]?.first,
            branch: values.branch,
            commitDirty: values.commitDirty,
            commitHash: values.commitHash,
            commitMessage: values.commitMessage,
            manifest: values.manifest,
            pagesBuildOutputDir: values.pagesBuildOutputDir,
            wranglerConfigHash: values.wranglerConfigHash
        )
    }

    public var values: Values {
        .init(
            branch: branch,
            commitDirty: commitDirty,
            commitHash: commitHash,
            commitMessage: commitMessage,
            manifest: manifest,
            pagesBuildOutputDir: pagesBuildOutputDir,
            wranglerConfigHash: wranglerConfigHash
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["_headers"] = headers.map { [$0] }
        parts["_redirects"] = redirects.map { [$0] }
        parts["_routes.json"] = routesJson.map { [$0] }
        parts["_worker.bundle"] = workerBundle.map { [$0] }
        parts["_worker.js"] = workerJs.map { [$0] }
        parts["functions-filepath-routing-config.json"] = functionsFilepathRoutingConfigJson.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["manifest": "application/json"] }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var branch: String?
        public var commitDirty: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values.CommitDirty?
        public var commitHash: String?
        public var commitMessage: String?
        public var manifest: String?
        public var pagesBuildOutputDir: String?
        public var wranglerConfigHash: String?

        public init(
            branch: String? = nil,
            commitDirty: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values.CommitDirty? = nil,
            commitHash: String? = nil,
            commitMessage: String? = nil,
            manifest: String? = nil,
            pagesBuildOutputDir: String? = nil,
            wranglerConfigHash: String? = nil
        ) {
            self.branch = branch
            self.commitDirty = commitDirty
            self.commitHash = commitHash
            self.commitMessage = commitMessage
            self.manifest = manifest
            self.pagesBuildOutputDir = pagesBuildOutputDir
            self.wranglerConfigHash = wranglerConfigHash
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
