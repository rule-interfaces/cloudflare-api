public import Cloudflare_Namespace
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_9
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersVersionItemUploaded: Hashable, Sendable, JSON.Coded {
        public var resources: Cloudflare.WorkersVersionItemUploaded.Resources
        public var id: String?
        public var metadata: Cloudflare.WorkersVersionItemUploaded.Metadata?
        public var number: Double?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var startupTimeMs: Int64?

        public init(
            resources: Cloudflare.WorkersVersionItemUploaded.Resources,
            id: String? = nil,
            metadata: Cloudflare.WorkersVersionItemUploaded.Metadata? = nil,
            number: Double? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            startupTimeMs: Int64? = nil
        ) {
            self.resources = resources
            self.id = id
            self.metadata = metadata
            self.number = number
            self.exportsReconciliation = exportsReconciliation
            self.startupTimeMs = startupTimeMs
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Metadata.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "api": .api
            case "wrangler": .wrangler
            case "terraform": .terraform
            case "dash": .dash
            case "cf_cli": .cfCli
            case "dash_template": .dashTemplate
            case "integration": .integration
            case "quick_editor": .quickEditor
            case "playground": .playground
            case "workersci": .workersci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .api: "api"
        case .wrangler: "wrangler"
        case .terraform: "terraform"
        case .dash: "dash"
        case .cfCli: "cf_cli"
        case .dashTemplate: "dash_template"
        case .integration: "integration"
        case .quickEditor: "quick_editor"
        case .playground: "playground"
        case .workersci: "workersci"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Metadata {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case api
        case wrangler
        case terraform
        case dash
        case cfCli
        case dashTemplate
        case integration
        case quickEditor
        case playground
        case workersci
        case other(String)
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Resources.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedHandlers: Hashable, Sendable, JSON.Coded {
        public var handlers: [String]?
        public var name: String?

        public init(handlers: [String]? = nil, name: String? = nil) {
            self.handlers = handlers
            self.name = name
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime.UsageModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bundled": .bundled
            case "unbound": .unbound
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bundled: "bundled"
        case .unbound: "unbound"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?
        public var subrequests: Int64?

        public init(cpuMs: Int64? = nil, subrequests: Int64? = nil) {
            self.cpuMs = cpuMs
            self.subrequests = subrequests
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bundled
        case unbound
        case standard
        case other(String)
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var handlers: [String]?
        public var lastDeployedFrom: String?
        public var namedHandlers: [Cloudflare.WorkersVersionItemUploaded.Resources.Script.NamedHandlers]?

        public init(etag: String? = nil, handlers: [String]? = nil, lastDeployedFrom: String? = nil, namedHandlers: [Cloudflare.WorkersVersionItemUploaded.Resources.Script.NamedHandlers]? = nil) {
            self.etag = etag
            self.handlers = handlers
            self.lastDeployedFrom = lastDeployedFrom
            self.namedHandlers = namedHandlers
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptRuntime: Hashable, Sendable, JSON.Coded {
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var limits: Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime.Limits?
        public var migrationTag: String?
        public var usageModel: Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime.UsageModel?

        public init(
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            limits: Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime.Limits? = nil,
            migrationTag: String? = nil,
            usageModel: Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime.UsageModel? = nil
        ) {
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.exports = exports
            self.limits = limits
            self.migrationTag = migrationTag
            self.usageModel = usageModel
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var authorEmail: String?
        public var authorId: String?
        public var createdOn: String?
        @Named("hasPreview")
        public var hasPreview: Bool?
        public var modifiedOn: String?
        public var source: Cloudflare.WorkersVersionItemUploaded.Metadata.Source?

        public init(
            authorEmail: String? = nil,
            authorId: String? = nil,
            createdOn: String? = nil,
            hasPreview: Bool? = nil,
            modifiedOn: String? = nil,
            source: Cloudflare.WorkersVersionItemUploaded.Metadata.Source? = nil
        ) {
            self.authorEmail = authorEmail
            self.authorId = authorId
            self.createdOn = createdOn
            self.hasPreview = hasPreview
            self.modifiedOn = modifiedOn
            self.source = source
        }
    }
}

extension Cloudflare.WorkersVersionItemUploaded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var script: Cloudflare.WorkersVersionItemUploaded.Resources.Script?
        public var scriptRuntime: Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime?

        public init(
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            script: Cloudflare.WorkersVersionItemUploaded.Resources.Script? = nil,
            scriptRuntime: Cloudflare.WorkersVersionItemUploaded.Resources.ScriptRuntime? = nil
        ) {
            self.bindings = bindings
            self.script = script
            self.scriptRuntime = scriptRuntime
        }
    }
}
