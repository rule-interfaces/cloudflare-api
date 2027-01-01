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
public import Email
import Email_JSON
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
    public struct WorkersVersion: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var number: Int64
        public var urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var annotations: Cloudflare.WorkersVersion.Annotations?
        public var assets: Cloudflare.WorkersVersion.Assets?
        public var authorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var authorId: String?
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var containers: [Cloudflare.WorkersContainerItem]?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var limits: Cloudflare.Limits2?
        public var mainModule: String?
        public var migrationTag: String?
        public var migrations: Cloudflare.WorkersVersion.Migrations?
        public var modules: [Cloudflare.Modules]?
        public var packageDependencies: [Cloudflare.PackageDependencies]?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var source: String?
        public var startupTimeMs: Int64?
        public var usageModel: Cloudflare.WorkersVersion.UsageModel?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            number: Int64,
            urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            annotations: Cloudflare.WorkersVersion.Annotations? = nil,
            assets: Cloudflare.WorkersVersion.Assets? = nil,
            authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            authorId: String? = nil,
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            containers: [Cloudflare.WorkersContainerItem]? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            limits: Cloudflare.Limits2? = nil,
            mainModule: String? = nil,
            migrationTag: String? = nil,
            migrations: Cloudflare.WorkersVersion.Migrations? = nil,
            modules: [Cloudflare.Modules]? = nil,
            packageDependencies: [Cloudflare.PackageDependencies]? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            source: String? = nil,
            startupTimeMs: Int64? = nil,
            usageModel: Cloudflare.WorkersVersion.UsageModel? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.number = number
            self.urls = urls
            self.annotations = annotations
            self.assets = assets
            self.authorEmail = authorEmail
            self.authorId = authorId
            self.bindings = bindings
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.containers = containers
            self.env = env
            self.exports = exports
            self.exportsReconciliation = exportsReconciliation
            self.limits = limits
            self.mainModule = mainModule
            self.migrationTag = migrationTag
            self.migrations = migrations
            self.modules = modules
            self.packageDependencies = packageDependencies
            self.placement = placement
            self.source = source
            self.startupTimeMs = startupTimeMs
            self.usageModel = usageModel
        }
    }
}

extension Cloudflare.WorkersVersion.Assets: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "config": config as Any,
                "jwt": jwt.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.WorkersVersion.Migrations {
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

extension Cloudflare.WorkersVersion.UsageModel {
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

extension Cloudflare.WorkersVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/message")
        public var workersMessage: String?
        @Named("workers/tag")
        public var workersTag: String?
        @Named("workers/triggered_by")
        public var workersTriggeredBy: String?

        public init(workersMessage: String? = nil, workersTag: String? = nil, workersTriggeredBy: String? = nil) {
            self.workersMessage = workersMessage
            self.workersTag = workersTag
            self.workersTriggeredBy = workersTriggeredBy
        }
    }
}

extension Cloudflare.WorkersVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config4?
        public var jwt: String?

        public init(config: Cloudflare.Config4? = nil, jwt: String? = nil) {
            self.config = config
            self.jwt = jwt
        }
    }
}

extension Cloudflare.WorkersVersion {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension Cloudflare.WorkersVersion {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}
