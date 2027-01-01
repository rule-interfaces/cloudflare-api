public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subdomain: Subdomain.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get
            func replace(
                accountId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Subdomain.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace
            func delete(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/subdomain"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/subdomain"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Subdomain.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/subdomain"
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var subdomain: String

        public init(subdomain: String) {
            self.subdomain = subdomain
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get.Success
        public var result: Cloudflare.WorkersSubdomain2

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSubdomain2) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get.Success, result: Cloudflare.WorkersSubdomain2) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace.Success
        public var result: Cloudflare.WorkersSubdomain2

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSubdomain2) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace.Success,
            result: Cloudflare.WorkersSubdomain2
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace.Success {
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

extension CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                workerId: String,
                previewId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        "deployments/latest"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var annotations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Annotations?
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
        public var migrations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Migrations?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var usageModel: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.UsageModel?
        public var modules: [Cloudflare.Modules]?

        public init(
            annotations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Annotations? = nil,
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
            migrations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Migrations? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            usageModel: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.UsageModel? = nil,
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update.Success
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
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update.Success,
            result: Cloudflare.WorkersPreviewDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Migrations {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.UsageModel {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
