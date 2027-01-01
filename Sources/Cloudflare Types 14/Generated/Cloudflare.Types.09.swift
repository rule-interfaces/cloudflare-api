public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespaceScriptResponse: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dispatchNamespace: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var script: Cloudflare.WorkersScriptResponse?

        @inline(never)
        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dispatchNamespace: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            script: Cloudflare.WorkersScriptResponse? = nil
        ) {
            self.createdOn = createdOn
            self.dispatchNamespace = dispatchNamespace
            self.modifiedOn = modifiedOn
            self.script = script
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersMultipartScriptMetadata: Hashable, Sendable, JSON.Coded {
        public var assets: Cloudflare.WorkersAssets2?
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var bodyPart: String?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var codeUpdateStrategy: Cloudflare.WorkersMultipartScriptMetadata.CodeUpdateStrategy?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var keepAssets: Bool?
        public var keepBindings: [String]?
        public var limits: Cloudflare.WorkersLimits?
        public var logpush: Bool?
        public var mainModule: String?
        public var migrations: Cloudflare.WorkersMultipartScriptMetadata.Migrations?
        public var observability: Cloudflare.WorkersObservability2?
        public var packageDependencies: [Cloudflare.PackageDependencies]?
        public var placement: Cloudflare.WorkersPlacementInfo?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?
        public var usageModel: Cloudflare.WorkersMultipartScriptMetadata.UsageModel?

        @inline(never)
        public init(
            assets: Cloudflare.WorkersAssets2? = nil,
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            bodyPart: String? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            codeUpdateStrategy: Cloudflare.WorkersMultipartScriptMetadata.CodeUpdateStrategy? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            keepAssets: Bool? = nil,
            keepBindings: [String]? = nil,
            limits: Cloudflare.WorkersLimits? = nil,
            logpush: Bool? = nil,
            mainModule: String? = nil,
            migrations: Cloudflare.WorkersMultipartScriptMetadata.Migrations? = nil,
            observability: Cloudflare.WorkersObservability2? = nil,
            packageDependencies: [Cloudflare.PackageDependencies]? = nil,
            placement: Cloudflare.WorkersPlacementInfo? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil,
            usageModel: Cloudflare.WorkersMultipartScriptMetadata.UsageModel? = nil
        ) {
            self.assets = assets
            self.bindings = bindings
            self.bodyPart = bodyPart
            self.cacheOptions = cacheOptions
            self.codeUpdateStrategy = codeUpdateStrategy
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.exports = exports
            self.exportsReconciliation = exportsReconciliation
            self.keepAssets = keepAssets
            self.keepBindings = keepBindings
            self.limits = limits
            self.logpush = logpush
            self.mainModule = mainModule
            self.migrations = migrations
            self.observability = observability
            self.packageDependencies = packageDependencies
            self.placement = placement
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.usageModel = usageModel
        }
    }
}

extension Cloudflare.WorkersMultipartScriptMetadata.CodeUpdateStrategy {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersCodeUpdateStrategy(try Cloudflare.WorkersCodeUpdateStrategy.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersCodeUpdateStrategy(let value): try Cloudflare.WorkersCodeUpdateStrategy.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersMultipartScriptMetadata.Migrations {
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

extension Cloudflare.WorkersMultipartScriptMetadata.UsageModel {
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

extension Cloudflare.WorkersMultipartScriptMetadata {
    public enum CodeUpdateStrategy: Hashable, Sendable, JSON.Coded {
        indirect case workersCodeUpdateStrategy(Cloudflare.WorkersCodeUpdateStrategy)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.WorkersMultipartScriptMetadata {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension Cloudflare.WorkersMultipartScriptMetadata {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}
