public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespaceScriptAndVersionSettingsItem: Hashable, Sendable, JSON.Coded {
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var limits: Cloudflare.WorkersLimits?
        public var logpush: Bool?
        public var migrations: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Migrations?
        public var observability: Cloudflare.WorkersObservability2?
        public var placement: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?
        public var usageModel: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.UsageModel?

        public init(
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            limits: Cloudflare.WorkersLimits? = nil,
            logpush: Bool? = nil,
            migrations: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Migrations? = nil,
            observability: Cloudflare.WorkersObservability2? = nil,
            placement: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil,
            usageModel: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.UsageModel? = nil
        ) {
            self.bindings = bindings
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.exports = exports
            self.exportsReconciliation = exportsReconciliation
            self.limits = limits
            self.logpush = logpush
            self.migrations = migrations
            self.observability = observability
            self.placement = placement
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.usageModel = usageModel
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Migrations {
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

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smart
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2 {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3 {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("targeted") {
                    do throws(JSON.Error) {
                        return .targeted(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["mode"] == .string("targeted") {
                    do throws(JSON.Error) {
                        return .targeted2(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["mode"] == .string("targeted") {
                    do throws(JSON.Error) {
                        return .targeted3(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["mode"] == .string("targeted") { return .target(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("smart") { return .smart(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["region"]) { return .object(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["hostname"]) { return .object2(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object2.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["host"]) { return .object3(try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .smart(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart.coder.json(value)
                case .object(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object.coder.json(value)
                case .object2(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object2.coder.json(value)
                case .object3(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object3.coder.json(value)
                case .targeted(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted.coder.json(value)
                case .targeted2(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2.coder.json(value)
                case .targeted3(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3.coder.json(value)
                case .target(let value): try Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Smart: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart.Mode

        public init() {
            self.mode = .smart
        }

        private init(mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var region: String

        public init(region: String) {
            self.region = region
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var host: String

        public init(host: String) {
            self.host = host
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted.Mode
        public var region: String

        public init(region: String) {
            self.region = region
            self.mode = .targeted
        }

        private init(mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted.Mode, region: String) {
            self.mode = mode
            self.region = region
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted2: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public let mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2.Mode

        public init(hostname: String) {
            self.hostname = hostname
            self.mode = .targeted
        }

        private init(hostname: String, mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2.Mode) {
            self.hostname = hostname
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted3: Hashable, Sendable, JSON.Coded {
        public var host: String
        public let mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3.Mode

        public init(host: String) {
            self.host = host
            self.mode = .targeted
        }

        private init(host: String, mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3.Mode) {
            self.host = host
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target.Mode
        public var target: [Cloudflare.WorkersPlacementTarget]

        public init(target: [Cloudflare.WorkersPlacementTarget]) {
            self.target = target
            self.mode = .targeted
        }

        private init(mode: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target.Mode, target: [Cloudflare.WorkersPlacementTarget]) {
            self.mode = mode
            self.target = target
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.UsageModel {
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

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem {
    public enum Placement: Hashable, Sendable, JSON.Coded {
        indirect case smart(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Smart)
        indirect case object(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object)
        indirect case object2(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object2)
        indirect case object3(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Object3)
        indirect case targeted(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted)
        indirect case targeted2(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted2)
        indirect case targeted3(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Targeted3)
        indirect case target(Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem.Placement.Target)
        case other(JSON)
    }
}

extension Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}
