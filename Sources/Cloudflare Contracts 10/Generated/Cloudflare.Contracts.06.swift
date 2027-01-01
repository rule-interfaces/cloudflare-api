public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tails: Tails.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get
            func create(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create
            func delete(accountId: String, scriptName: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "tails"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "tails"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "tails"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get.Success
        public var result: Cloudflare.WorkersTail

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersTail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get.Success, result: Cloudflare.WorkersTail) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create.Success
        public var result: Cloudflare.WorkersTail

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersTail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create.Success, result: Cloudflare.WorkersTail) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageModel: UsageModel.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersUsageModelResponse
            func replace(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersUsageModelResponse
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "usage-model"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersUsageModelResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersUsageModelResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "usage-model"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersUsageModelResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersUsageModelResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usageModel: CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace.UsageModel?
        public var userLimits: Cloudflare.WorkersUserLimits?

        public init(usageModel: CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace.UsageModel? = nil, userLimits: Cloudflare.WorkersUserLimits? = nil) {
            self.usageModel = usageModel
            self.userLimits = userLimits
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace.UsageModel {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.GetAccountIdScriptNameQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersVersionsListResponse
            func create(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.CreateQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersVersionsUploadResponse
            func get(accountId: String, scriptName: String, versionId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersVersionsSingleResponse
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.GetAccountIdScriptNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "versions"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.GetAccountIdScriptNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersVersionsListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersVersionsListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "versions"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.CreateQuery.self)
        HTTP.Body.multipart(CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersVersionsUploadResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersVersionsUploadResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.GetAccountIdScriptNameVersionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "versions"
        \.versionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersVersionsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersVersionsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdScriptNameQuery: Hashable, Sendable, Form.Coded {
        public var deployable: Bool?
        public var page: Int64?
        public var perPage: Int64?

        public init(deployable: Bool? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.deployable = deployable
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var bindingsInherit: String?

        public init(bindingsInherit: String? = nil) {
            self.bindingsInherit = bindingsInherit
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata>
        public var filesValue: [HTTP.Body.Multipart.File]

        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata>, filesValue: [HTTP.Body.Multipart.File] = []) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.UsageModel {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/alias")
        public var workersAlias: String?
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

        public init(
            workersAlias: String? = nil,
            workersCommitSha: String? = nil,
            workersMessage: String? = nil,
            workersPullRequestNumber: String? = nil,
            workersPullRequestTitle: String? = nil,
            workersPullRequestUrl: String? = nil,
            workersRepositoryUrl: String? = nil,
            workersTag: String? = nil
        ) {
            self.workersAlias = workersAlias
            self.workersCommitSha = workersCommitSha
            self.workersMessage = workersMessage
            self.workersPullRequestNumber = workersPullRequestNumber
            self.workersPullRequestTitle = workersPullRequestTitle
            self.workersPullRequestUrl = workersPullRequestUrl
            self.workersRepositoryUrl = workersRepositoryUrl
            self.workersTag = workersTag
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDependencies: Hashable, Sendable, JSON.Coded {
        @Named("installedVersion")
        public var installedVersion: String
        public var name: String
        @Named("packageJsonVersion")
        public var packageJsonVersion: String

        public init(installedVersion: String, name: String, packageJsonVersion: String) {
            self.installedVersion = installedVersion
            self.name = name
            self.packageJsonVersion = packageJsonVersion
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var mainModule: String
        public var annotations: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.Annotations?
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var keepBindings: [String]?
        public var packageDependencies: [CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.PackageDependencies]?
        public var usageModel: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.UsageModel?

        public init(
            mainModule: String,
            annotations: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.Annotations? = nil,
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            keepBindings: [String]? = nil,
            packageDependencies: [CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.PackageDependencies]? = nil,
            usageModel: CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata.UsageModel? = nil
        ) {
            self.mainModule = mainModule
            self.annotations = annotations
            self.bindings = bindings
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.exports = exports
            self.keepBindings = keepBindings
            self.packageDependencies = packageDependencies
            self.usageModel = usageModel
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}
