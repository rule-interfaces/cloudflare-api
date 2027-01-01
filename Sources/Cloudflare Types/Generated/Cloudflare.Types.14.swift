public import Cloudflare_Namespace
public import Cloudflare_Types_12
public import Cloudflare_Types_13
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersVersionItemFull: Hashable, Sendable, JSON.Coded {
        public var resources: Cloudflare.WorkersVersionItemFull.Resources
        public var id: String?
        public var metadata: Cloudflare.WorkersVersionItemFull.Metadata?
        public var number: Double?

        public init(resources: Cloudflare.WorkersVersionItemFull.Resources, id: String? = nil, metadata: Cloudflare.WorkersVersionItemFull.Metadata? = nil, number: Double? = nil) {
            self.resources = resources
            self.id = id
            self.metadata = metadata
            self.number = number
        }
    }
}

extension Cloudflare.WorkersVersionItemFull.Metadata.Source {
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

extension Cloudflare.WorkersVersionItemFull.Metadata {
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

extension Cloudflare.WorkersVersionItemFull.Resources.Script {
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

extension Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime.UsageModel {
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

extension Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime {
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

extension Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bundled
        case unbound
        case standard
        case other(String)
    }
}

extension Cloudflare.WorkersVersionItemFull.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var handlers: [String]?
        public var lastDeployedFrom: String?
        public var namedHandlers: [Cloudflare.WorkersVersionItemFull.Resources.Script.NamedHandlers]?

        public init(etag: String? = nil, handlers: [String]? = nil, lastDeployedFrom: String? = nil, namedHandlers: [Cloudflare.WorkersVersionItemFull.Resources.Script.NamedHandlers]? = nil) {
            self.etag = etag
            self.handlers = handlers
            self.lastDeployedFrom = lastDeployedFrom
            self.namedHandlers = namedHandlers
        }
    }
}

extension Cloudflare.WorkersVersionItemFull.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptRuntime: Hashable, Sendable, JSON.Coded {
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var limits: Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime.Limits?
        public var migrationTag: String?
        public var usageModel: Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime.UsageModel?

        public init(
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            limits: Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime.Limits? = nil,
            migrationTag: String? = nil,
            usageModel: Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime.UsageModel? = nil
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

extension Cloudflare.WorkersVersionItemFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var authorEmail: String?
        public var authorId: String?
        public var createdOn: String?
        @Named("hasPreview")
        public var hasPreview: Bool?
        public var modifiedOn: String?
        public var source: Cloudflare.WorkersVersionItemFull.Metadata.Source?

        public init(
            authorEmail: String? = nil,
            authorId: String? = nil,
            createdOn: String? = nil,
            hasPreview: Bool? = nil,
            modifiedOn: String? = nil,
            source: Cloudflare.WorkersVersionItemFull.Metadata.Source? = nil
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

extension Cloudflare.WorkersVersionItemFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var script: Cloudflare.WorkersVersionItemFull.Resources.Script?
        public var scriptRuntime: Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime?

        public init(
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            script: Cloudflare.WorkersVersionItemFull.Resources.Script? = nil,
            scriptRuntime: Cloudflare.WorkersVersionItemFull.Resources.ScriptRuntime? = nil
        ) {
            self.bindings = bindings
            self.script = script
            self.scriptRuntime = scriptRuntime
        }
    }
}
