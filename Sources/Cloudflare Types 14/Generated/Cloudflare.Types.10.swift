public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueriesPostReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.WorkersObservabilityQuery
        public let success: Cloudflare.QueriesPostReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.WorkersObservabilityQuery) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.WorkersObservabilityQuery, success: Cloudflare.QueriesPostReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.QueriesPostReply.Success {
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

extension Cloudflare.QueriesPostReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersPreviewDeployment: Hashable, Sendable, JSON.Coded {
        public var authorEmail: String
        public var authorId: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var number: Int64
        public var urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var annotations: Cloudflare.WorkersPreviewDeployment.Annotations?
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
        public var migrations: Cloudflare.WorkersPreviewDeployment.Migrations?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var usageModel: Cloudflare.WorkersPreviewDeployment.UsageModel?
        public var modules: [Cloudflare.Modules]?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var migrationTag: String?
        public var source: String?
        public var startupTimeMs: Int64?

        @inline(never)
        public init(
            authorEmail: String,
            authorId: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            number: Int64,
            urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            annotations: Cloudflare.WorkersPreviewDeployment.Annotations? = nil,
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
            migrations: Cloudflare.WorkersPreviewDeployment.Migrations? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            usageModel: Cloudflare.WorkersPreviewDeployment.UsageModel? = nil,
            modules: [Cloudflare.Modules]? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            migrationTag: String? = nil,
            source: String? = nil,
            startupTimeMs: Int64? = nil
        ) {
            self.authorEmail = authorEmail
            self.authorId = authorId
            self.createdOn = createdOn
            self.id = id
            self.number = number
            self.urls = urls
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
            self.exportsReconciliation = exportsReconciliation
            self.migrationTag = migrationTag
            self.source = source
            self.startupTimeMs = startupTimeMs
        }
    }
}

extension Cloudflare.WorkersPreviewDeployment.Migrations {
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

extension Cloudflare.WorkersPreviewDeployment.UsageModel {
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

extension Cloudflare.WorkersPreviewDeployment {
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

extension Cloudflare.WorkersPreviewDeployment {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension Cloudflare.WorkersPreviewDeployment {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}
