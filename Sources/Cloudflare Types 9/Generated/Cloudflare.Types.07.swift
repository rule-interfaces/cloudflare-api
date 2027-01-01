public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDeployment: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var source: String
        public let strategy: Cloudflare.WorkersDeployment.Strategy
        public var versions: [Cloudflare.WorkersDeployment.Versions]
        public var annotations: Cloudflare.WorkersDeployment.Annotations?
        public var authorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var codeUpdateStrategy: Cloudflare.WorkersDeployment.CodeUpdateStrategy?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            versions: [Cloudflare.WorkersDeployment.Versions],
            annotations: Cloudflare.WorkersDeployment.Annotations? = nil,
            authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            codeUpdateStrategy: Cloudflare.WorkersDeployment.CodeUpdateStrategy? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.source = source
            self.versions = versions
            self.annotations = annotations
            self.authorEmail = authorEmail
            self.codeUpdateStrategy = codeUpdateStrategy
            self.strategy = .percentage
        }

        private init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            strategy: Cloudflare.WorkersDeployment.Strategy,
            versions: [Cloudflare.WorkersDeployment.Versions],
            annotations: Cloudflare.WorkersDeployment.Annotations?,
            authorEmail: Coder::Coder.Text<Email::Email.Address>?,
            codeUpdateStrategy: Cloudflare.WorkersDeployment.CodeUpdateStrategy?
        ) {
            self.createdOn = createdOn
            self.id = id
            self.source = source
            self.strategy = strategy
            self.versions = versions
            self.annotations = annotations
            self.authorEmail = authorEmail
            self.codeUpdateStrategy = codeUpdateStrategy
        }
    }
}

extension Cloudflare.WorkersDeployment.CodeUpdateStrategy {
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

extension Cloudflare.WorkersDeployment.Strategy {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/message")
        public var workersMessage: String?
        @Named("workers/triggered_by")
        public var workersTriggeredBy: String?

        public init(workersMessage: String? = nil, workersTriggeredBy: String? = nil) {
            self.workersMessage = workersMessage
            self.workersTriggeredBy = workersTriggeredBy
        }
    }
}

extension Cloudflare.WorkersDeployment {
    public enum CodeUpdateStrategy: Hashable, Sendable, JSON.Coded {
        indirect case workersCodeUpdateStrategy(Cloudflare.WorkersCodeUpdateStrategy)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.WorkersDeployment {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentage
    }
}

extension Cloudflare.WorkersDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var percentage: Double
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(percentage: Double, versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.percentage = percentage
            self.versionId = versionId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersExportsReconciliationResult: Hashable, Sendable, JSON.Coded {
        public var created: [String]
        public var deleted: [String]
        public var info: [Cloudflare.WorkersExportsReconciliationInfo]
        public var removableEntries: [String]
        public var renamed: [Cloudflare.WorkersExportsReconciliationRename]
        public var transferPending: [Cloudflare.WorkersExportsReconciliationTransferPending]
        public var transferred: [Cloudflare.WorkersExportsReconciliationTransfer]
        public var updated: [String]
        public var warnings: [Cloudflare.WorkersExportsReconciliationWarning]

        public init(
            created: [String],
            deleted: [String],
            info: [Cloudflare.WorkersExportsReconciliationInfo],
            removableEntries: [String],
            renamed: [Cloudflare.WorkersExportsReconciliationRename],
            transferPending: [Cloudflare.WorkersExportsReconciliationTransferPending],
            transferred: [Cloudflare.WorkersExportsReconciliationTransfer],
            updated: [String],
            warnings: [Cloudflare.WorkersExportsReconciliationWarning]
        ) {
            self.created = created
            self.deleted = deleted
            self.info = info
            self.removableEntries = removableEntries
            self.renamed = renamed
            self.transferPending = transferPending
            self.transferred = transferred
            self.updated = updated
            self.warnings = warnings
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersMultipleStepMigrations: Hashable, Sendable, JSON.Coded {
        public var newTag: String?
        public var oldTag: String?
        public var steps: [Cloudflare.WorkersMigrationStep]?

        public init(newTag: String? = nil, oldTag: String? = nil, steps: [Cloudflare.WorkersMigrationStep]? = nil) {
            self.newTag = newTag
            self.oldTag = oldTag
            self.steps = steps
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersPlacementInfo: Hashable, Sendable, JSON.Coded {
        public var lastAnalyzedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.WorkersPlacementInfo.Status?
        public var mode: Cloudflare.WorkersPlacementInfo.Mode?
        public var region: String?
        public var hostname: String?
        public var host: String?
        public var target: [Cloudflare.WorkersPlacementTarget]?

        public init(
            lastAnalyzedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.WorkersPlacementInfo.Status? = nil,
            mode: Cloudflare.WorkersPlacementInfo.Mode? = nil,
            region: String? = nil,
            hostname: String? = nil,
            host: String? = nil,
            target: [Cloudflare.WorkersPlacementTarget]? = nil
        ) {
            self.lastAnalyzedAt = lastAnalyzedAt
            self.status = status
            self.mode = mode
            self.region = region
            self.hostname = hostname
            self.host = host
            self.target = target
        }
    }
}

extension Cloudflare.WorkersPlacementInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "UNSUPPORTED_APPLICATION": .unsupportedApplication
            case "INSUFFICIENT_INVOCATIONS": .insufficientInvocations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .unsupportedApplication: "UNSUPPORTED_APPLICATION"
        case .insufficientInvocations: "INSUFFICIENT_INVOCATIONS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersPlacementInfo.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "smart": .smart
            case "targeted": .targeted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smart: "smart"
        case .targeted: "targeted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersPlacementInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case unsupportedApplication
        case insufficientInvocations
        case other(String)
    }
}

extension Cloudflare.WorkersPlacementInfo {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smart
        case targeted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersScriptSettingsItem: Hashable, Sendable, JSON.Coded {
        public var logpush: Bool?
        public var observability: Cloudflare.WorkersScriptSettingsItem.Observability?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?

        public init(
            logpush: Bool? = nil,
            observability: Cloudflare.WorkersScriptSettingsItem.Observability? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil
        ) {
            self.logpush = logpush
            self.observability = observability
            self.tags = tags
            self.tailConsumers = tailConsumers
        }
    }
}

extension Cloudflare.WorkersScriptSettingsItem.Observability.Traces.PropagationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated": .authenticated
            case "accept": .accept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticated: "authenticated"
        case .accept: "accept"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptSettingsItem.Observability.Traces {
    public enum PropagationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticated
        case accept
        case other(String)
    }
}

extension Cloudflare.WorkersScriptSettingsItem.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare.WorkersScriptSettingsItem.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var invocationLogs: Bool
        public var destinations: [String]?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(enabled: Bool, invocationLogs: Bool, destinations: [String]? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.enabled = enabled
            self.invocationLogs = invocationLogs
            self.destinations = destinations
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension Cloudflare.WorkersScriptSettingsItem.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?
        public var propagationPolicy: Cloudflare.WorkersScriptSettingsItem.Observability.Traces.PropagationPolicy?

        public init(
            destinations: [String]? = nil,
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            persist: Bool? = nil,
            propagationPolicy: Cloudflare.WorkersScriptSettingsItem.Observability.Traces.PropagationPolicy? = nil
        ) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
            self.propagationPolicy = propagationPolicy
        }
    }
}

extension Cloudflare.WorkersScriptSettingsItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var headSamplingRate: Double?
        public var issues: Cloudflare.WorkersScriptSettingsItem.Observability.Issues?
        public var logs: Cloudflare.WorkersScriptSettingsItem.Observability.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.WorkersScriptSettingsItem.Observability.Traces?

        public init(
            enabled: Bool,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.WorkersScriptSettingsItem.Observability.Issues? = nil,
            logs: Cloudflare.WorkersScriptSettingsItem.Observability.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.WorkersScriptSettingsItem.Observability.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersAssets: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config4?
        public var jwt: String?

        public init(config: Cloudflare.Config4? = nil, jwt: String? = nil) {
            self.config = config
            self.jwt = jwt
        }
    }
}

extension Cloudflare.WorkersAssets: Swift.CustomReflectable {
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

extension Cloudflare {
    public enum WorkersPlacementInfoNoStatus: Hashable, Sendable, JSON.Coded {
        indirect case smart(Cloudflare.WorkersPlacementInfoNoStatus.Smart)
        indirect case object(Cloudflare.WorkersPlacementInfoNoStatus.Object)
        indirect case object2(Cloudflare.WorkersPlacementInfoNoStatus.Object2)
        indirect case object3(Cloudflare.WorkersPlacementInfoNoStatus.Object3)
        indirect case targeted(Cloudflare.WorkersPlacementInfoNoStatus.Targeted)
        indirect case targeted2(Cloudflare.WorkersPlacementInfoNoStatus.Targeted2)
        indirect case targeted3(Cloudflare.WorkersPlacementInfoNoStatus.Targeted3)
        indirect case target(Cloudflare.WorkersPlacementInfoNoStatus.Target)
        case other(JSON)
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Smart.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Smart {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smart
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Targeted.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Targeted {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Targeted2.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Targeted2 {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Targeted3.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Targeted3 {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Target.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersPlacementInfoNoStatus.Target {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targeted
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("targeted") {
                    do throws(JSON.Error) {
                        return .targeted(try Cloudflare.WorkersPlacementInfoNoStatus.Targeted.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["mode"] == .string("targeted") {
                    do throws(JSON.Error) {
                        return .targeted2(try Cloudflare.WorkersPlacementInfoNoStatus.Targeted2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["mode"] == .string("targeted") {
                    do throws(JSON.Error) {
                        return .targeted3(try Cloudflare.WorkersPlacementInfoNoStatus.Targeted3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["mode"] == .string("targeted") { return .target(try Cloudflare.WorkersPlacementInfoNoStatus.Target.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("smart") { return .smart(try Cloudflare.WorkersPlacementInfoNoStatus.Smart.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["region"]) { return .object(try Cloudflare.WorkersPlacementInfoNoStatus.Object.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["hostname"]) { return .object2(try Cloudflare.WorkersPlacementInfoNoStatus.Object2.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["host"]) { return .object3(try Cloudflare.WorkersPlacementInfoNoStatus.Object3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .smart(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Smart.coder.json(value)
                case .object(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Object.coder.json(value)
                case .object2(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Object2.coder.json(value)
                case .object3(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Object3.coder.json(value)
                case .targeted(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Targeted.coder.json(value)
                case .targeted2(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Targeted2.coder.json(value)
                case .targeted3(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Targeted3.coder.json(value)
                case .target(let value): try Cloudflare.WorkersPlacementInfoNoStatus.Target.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Smart: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersPlacementInfoNoStatus.Smart.Mode

        public init() {
            self.mode = .smart
        }

        private init(mode: Cloudflare.WorkersPlacementInfoNoStatus.Smart.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var region: String

        public init(region: String) {
            self.region = region
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var host: String

        public init(host: String) {
            self.host = host
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersPlacementInfoNoStatus.Targeted.Mode
        public var region: String

        public init(region: String) {
            self.region = region
            self.mode = .targeted
        }

        private init(mode: Cloudflare.WorkersPlacementInfoNoStatus.Targeted.Mode, region: String) {
            self.mode = mode
            self.region = region
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted2: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public let mode: Cloudflare.WorkersPlacementInfoNoStatus.Targeted2.Mode

        public init(hostname: String) {
            self.hostname = hostname
            self.mode = .targeted
        }

        private init(hostname: String, mode: Cloudflare.WorkersPlacementInfoNoStatus.Targeted2.Mode) {
            self.hostname = hostname
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted3: Hashable, Sendable, JSON.Coded {
        public var host: String
        public let mode: Cloudflare.WorkersPlacementInfoNoStatus.Targeted3.Mode

        public init(host: String) {
            self.host = host
            self.mode = .targeted
        }

        private init(host: String, mode: Cloudflare.WorkersPlacementInfoNoStatus.Targeted3.Mode) {
            self.host = host
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersPlacementInfoNoStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersPlacementInfoNoStatus.Target.Mode
        public var target: [Cloudflare.WorkersPlacementTarget]

        public init(target: [Cloudflare.WorkersPlacementTarget]) {
            self.target = target
            self.mode = .targeted
        }

        private init(mode: Cloudflare.WorkersPlacementInfoNoStatus.Target.Mode, target: [Cloudflare.WorkersPlacementTarget]) {
            self.mode = mode
            self.target = target
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersPreview: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: Cloudflare.WorkersPreview.Observability
        public var slug: String
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var urls: [String]
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: Cloudflare.WorkersPreview.Observability,
            slug: String,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            urls: [String],
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.slug = slug
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.urls = urls
            self.deployedOn = deployedOn
        }
    }
}

extension Cloudflare.WorkersPreview.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(destinations: [String]? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension Cloudflare.WorkersPreview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.WorkersPreview.Observability.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.WorkersPreview.Observability.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorCreateConcurrencyKeyReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.Result49
        public let success: Cloudflare.WorCreateConcurrencyKeyReply.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.Result49, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.Result49,
            success: Cloudflare.WorCreateConcurrencyKeyReply.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WorCreateConcurrencyKeyReply.Success {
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

extension Cloudflare.WorCreateConcurrencyKeyReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorDeleteConcurrencyKeyReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.WorDeleteConcurrencyKeyReply.Result
        public let success: Cloudflare.WorDeleteConcurrencyKeyReply.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.WorDeleteConcurrencyKeyReply.Result, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.WorDeleteConcurrencyKeyReply.Result,
            success: Cloudflare.WorDeleteConcurrencyKeyReply.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WorDeleteConcurrencyKeyReply.Result.Status {
    public var description: String { rawValue }
}

extension Cloudflare.WorDeleteConcurrencyKeyReply.Result {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}

extension Cloudflare.WorDeleteConcurrencyKeyReply.Success {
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

extension Cloudflare.WorDeleteConcurrencyKeyReply {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let status: Cloudflare.WorDeleteConcurrencyKeyReply.Result.Status
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
            self.status = .ok
        }

        private init(status: Cloudflare.WorDeleteConcurrencyKeyReply.Result.Status, success: Bool?) {
            self.status = status
            self.success = success
        }
    }
}

extension Cloudflare.WorDeleteConcurrencyKeyReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorGetWorkflowSettingsReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.WorGetWorkflowSettingsReply.Result
        public let success: Cloudflare.WorGetWorkflowSettingsReply.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.WorGetWorkflowSettingsReply.Result, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.WorGetWorkflowSettingsReply.Result,
            success: Cloudflare.WorGetWorkflowSettingsReply.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WorGetWorkflowSettingsReply.Success {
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

extension Cloudflare.WorGetWorkflowSettingsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var defaultRetention: Cloudflare.DefaultRetention?

        public init(defaultRetention: Cloudflare.DefaultRetention? = nil) {
            self.defaultRetention = defaultRetention
        }
    }
}

extension Cloudflare.WorGetWorkflowSettingsReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorDeleteWorkflowInstanceReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.WorDeleteWorkflowInstanceReply.Result
        public let success: Cloudflare.WorDeleteWorkflowInstanceReply.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.WorDeleteWorkflowInstanceReply.Result, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.WorDeleteWorkflowInstanceReply.Result,
            success: Cloudflare.WorDeleteWorkflowInstanceReply.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WorDeleteWorkflowInstanceReply.Success {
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

extension Cloudflare.WorDeleteWorkflowInstanceReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("instanceId")
        public var instanceId: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(instanceId: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.instanceId = instanceId
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.WorDeleteWorkflowInstanceReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
