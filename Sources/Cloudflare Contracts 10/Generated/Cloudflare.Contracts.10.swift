public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers.Workers.Previews {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var latest: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest { get }
            func list(
                accountId: String,
                workerId: String,
                previewId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List
            func create(
                accountId: String,
                workerId: String,
                previewId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create
            func get(
                accountId: String,
                workerId: String,
                previewId: String,
                deploymentId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get
            func delete(accountId: String, workerId: String, previewId: String, deploymentId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
            func profile(
                accountId: String,
                workerId: String,
                previewId: String,
                deploymentId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.ProfileHeaders, [Byte]>
            func createMultipart(
                accountId: String,
                workerId: String,
                previewId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.CreateMultipart
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments"
        \.deploymentId
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments"
        \.deploymentId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Profile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments"
        \.deploymentId
        "profile"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/protobuf"))
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.ProfileHeaders>, HTTP.Reply.Octets>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.ProfileHeaders.self),
                HTTP.Reply.Octets(type: "application", subtype: "protobuf")
            ),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.CreateMultipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments"
        HTTP.Body.multipart(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.CreateMultipart.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var annotations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Annotations?
        public var assets: Cloudflare.WorkersAssets?
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var containers: [Cloudflare.WorkersContainerItem]?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var limits: Cloudflare.Limits2?
        public var mainModule: String?
        public var migrations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Migrations?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var usageModel: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.UsageModel?
        public var modules: [Cloudflare.Modules]?

        public init(
            annotations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Annotations? = nil,
            assets: Cloudflare.WorkersAssets? = nil,
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            containers: [Cloudflare.WorkersContainerItem]? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            limits: Cloudflare.Limits2? = nil,
            mainModule: String? = nil,
            migrations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Migrations? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            usageModel: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.UsageModel? = nil,
            modules: [Cloudflare.Modules]? = nil
        ) {
            self.annotations = annotations
            self.assets = assets
            self.bindings = bindings
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.containers = containers
            self.env = env
            self.exports = exports
            self.limits = limits
            self.mainModule = mainModule
            self.migrations = migrations
            self.placement = placement
            self.usageModel = usageModel
            self.modules = modules
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery.Include?

        public init(include: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery.Include? = nil) {
            self.include = include
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var durationMs: Int32
        public var actorId: String?
        public var namespaceId: String?
        public var profileType: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile.ProfileType?

        public init(
            durationMs: Int32,
            actorId: String? = nil,
            namespaceId: String? = nil,
            profileType: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile.ProfileType? = nil
        ) {
            self.durationMs = durationMs
            self.actorId = actorId
            self.namespaceId = namespaceId
            self.profileType = profileType
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request {
    public struct CreateMultipart: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<Cloudflare.WorkersPreviewDeploymentConfig>
        public var filesValue: [HTTP.Body.Multipart.File]

        public init(metadata: Cloudflare.Encoded<Cloudflare.WorkersPreviewDeploymentConfig>, filesValue: [HTTP.Body.Multipart.File] = []) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List.Success
        public var result: [Cloudflare.WorkersPreviewDeployment]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersPreviewDeployment], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List.Success,
            result: [Cloudflare.WorkersPreviewDeployment],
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create.Success
        public var result: Cloudflare.WorkersPreviewDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreviewDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create.Success,
            result: Cloudflare.WorkersPreviewDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get.Success
        public var result: Cloudflare.WorkersPreviewDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreviewDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get.Success,
            result: Cloudflare.WorkersPreviewDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply {
    public struct ProfileHeaders: Hashable, HTTP.Header.Record {
        public var contentDisposition: String?
        public var contentEncoding: String?

        public init(contentDisposition: String? = nil, contentEncoding: String? = nil) {
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMultipart: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart.Success
        public var result: Cloudflare.WorkersPreviewDeployment

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreviewDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart.Success,
            result: Cloudflare.WorkersPreviewDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Migrations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersSingleStepMigrations(try Cloudflare.WorkersSingleStepMigrations.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .workersMultipleStepMigrations(try Cloudflare.WorkersMultipleStepMigrations.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersSingleStepMigrations(let value): try Cloudflare.WorkersSingleStepMigrations.coder.json(value)
                case .workersMultipleStepMigrations(let value): try Cloudflare.WorkersMultipleStepMigrations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.UsageModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "bundled": .bundled
            case "unbound": .unbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .bundled: "bundled"
        case .unbound: "unbound"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/commit_sha")
        public var workersCommitSha: String?
        @Named("workers/message")
        public var workersMessage: String?
        @Named("workers/pull_request_number")
        public var workersPullRequestNumber: String?
        @Named("workers/pull_request_title")
        public var workersPullRequestTitle: String?
        @Named("workers/pull_request_url")
        public var workersPullRequestUrl: String?
        @Named("workers/repository_url")
        public var workersRepositoryUrl: String?
        @Named("workers/tag")
        public var workersTag: String?
        @Named("workers/triggered_by")
        public var workersTriggeredBy: String?

        public init(
            workersCommitSha: String? = nil,
            workersMessage: String? = nil,
            workersPullRequestNumber: String? = nil,
            workersPullRequestTitle: String? = nil,
            workersPullRequestUrl: String? = nil,
            workersRepositoryUrl: String? = nil,
            workersTag: String? = nil,
            workersTriggeredBy: String? = nil
        ) {
            self.workersCommitSha = workersCommitSha
            self.workersMessage = workersMessage
            self.workersPullRequestNumber = workersPullRequestNumber
            self.workersPullRequestTitle = workersPullRequestTitle
            self.workersPullRequestUrl = workersPullRequestUrl
            self.workersRepositoryUrl = workersRepositoryUrl
            self.workersTag = workersTag
            self.workersTriggeredBy = workersTriggeredBy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case modules
        case modulesSourcemaps = "modules,sourcemaps"
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile.ProfileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cpu": .cpu
            case "heap": .heap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpu: "cpu"
        case .heap: "heap"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile {
    public enum ProfileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpu
        case heap
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.ProfileHeaders {
    public static var names: [String] { ["Content-Disposition", "Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition, contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentDisposition: contentDisposition, contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.ProfileHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?

        public init(contentDisposition: String? = nil, contentEncoding: String? = nil) {
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.CreateMultipart {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, filesValue: files["files"] ?? [])
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.CreateMultipart {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<Cloudflare.WorkersPreviewDeploymentConfig>

        public init(metadata: Cloudflare.Encoded<Cloudflare.WorkersPreviewDeploymentConfig>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
