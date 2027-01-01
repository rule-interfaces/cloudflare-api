public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    public struct Result44: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.Result44.Configuration
        public var enabled: Bool
        public var name: String
        public var scripts: [String]
        public var slug: String

        public init(configuration: Cloudflare.Result44.Configuration, enabled: Bool, name: String, scripts: [String], slug: String) {
            self.configuration = configuration
            self.enabled = enabled
            self.name = name
            self.scripts = scripts
            self.slug = slug
        }
    }
}

extension Cloudflare.Result44.Configuration.LogpushDataset {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("opentelemetry-traces")].contains(json) { return .opentelemetryTraces(try String.coder.parse(json: json)) }
                if json.isString && [.string("opentelemetry-logs")].contains(json) { return .opentelemetryLogs(try String.coder.parse(json: json)) }
                if json.isString && [.string("opentelemetry-metrics")].contains(json) { return .opentelemetryMetrics(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .opentelemetryTraces(let value): try String.coder.json(value)
                case .opentelemetryLogs(let value): try String.coder.json(value)
                case .opentelemetryMetrics(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Result44.Configuration.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Result44.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatus: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String
        public var lastComplete: String
        public var lastError: String

        public init(errorMessage: String, lastComplete: String, lastError: String) {
            self.errorMessage = errorMessage
            self.lastComplete = lastComplete
            self.lastError = lastError
        }
    }
}

extension Cloudflare.Result44.Configuration {
    public enum LogpushDataset: Hashable, Sendable, JSON.Coded {
        indirect case opentelemetryTraces(String)
        indirect case opentelemetryLogs(String)
        indirect case opentelemetryMetrics(String)
        case other(JSON)
    }
}

extension Cloudflare.Result44.Configuration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logpush
    }
}

extension Cloudflare.Result44 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String?]
        @Named("jobStatus")
        public var jobStatus: Cloudflare.Result44.Configuration.JobStatus
        @Named("logpushDataset")
        public var logpushDataset: Cloudflare.Result44.Configuration.LogpushDataset
        public let type: Cloudflare.Result44.Configuration.TypeValue
        public var url: String

        public init(headers: [String: String?], jobStatus: Cloudflare.Result44.Configuration.JobStatus, logpushDataset: Cloudflare.Result44.Configuration.LogpushDataset, url: String) {
            self.headers = headers
            self.jobStatus = jobStatus
            self.logpushDataset = logpushDataset
            self.url = url
            self.type = .logpush
        }

        private init(
            headers: [String: String?],
            jobStatus: Cloudflare.Result44.Configuration.JobStatus,
            logpushDataset: Cloudflare.Result44.Configuration.LogpushDataset,
            type: Cloudflare.Result44.Configuration.TypeValue,
            url: String
        ) {
            self.headers = headers
            self.jobStatus = jobStatus
            self.logpushDataset = logpushDataset
            self.type = type
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result46: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var destinations: [String]
        @Named("resourceId")
        public var resourceId: String
        @Named("resourceType")
        public var resourceType: Cloudflare.Result46.ResourceType
        @Named("updatedAt")
        public var updatedAt: String

        public init(createdAt: String, destinations: [String], resourceId: String, resourceType: Cloudflare.Result46.ResourceType, updatedAt: String) {
            self.createdAt = createdAt
            self.destinations = destinations
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.Result46.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "d1": .d1
            case "r2": .r2
            case "containers": .containers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .d1: "d1"
        case .r2: "r2"
        case .containers: "containers"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result46 {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case d1
        case r2
        case containers
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result18: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result49: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var grouped: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var limit: Int64
        public var name: String

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, grouped: Bool, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, limit: Int64, name: String) {
            self.createdOn = createdOn
            self.grouped = grouped
            self.id = id
            self.limit = limit
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result50: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Cloudflare.Result50.Status
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var triggerSource: Cloudflare.Result50.TriggerSource?

        public init(
            id: String,
            status: Cloudflare.Result50.Status,
            versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            triggerSource: Cloudflare.Result50.TriggerSource? = nil
        ) {
            self.id = id
            self.status = status
            self.versionId = versionId
            self.workflowId = workflowId
            self.triggerSource = triggerSource
        }
    }
}

extension Cloudflare.Result50.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "paused": .paused
            case "errored": .errored
            case "terminated": .terminated
            case "complete": .complete
            case "waitingForPause": .waitingForPause
            case "waiting": .waiting
            case "rollingBack": .rollingBack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .paused: "paused"
        case .errored: "errored"
        case .terminated: "terminated"
        case .complete: "complete"
        case .waitingForPause: "waitingForPause"
        case .waiting: "waiting"
        case .rollingBack: "rollingBack"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result50.TriggerSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "api": .api
            case "binding": .binding
            case "event": .event
            case "cron": .cron
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .api: "api"
        case .binding: "binding"
        case .event: "event"
        case .cron: "cron"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result50 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case paused
        case errored
        case terminated
        case complete
        case waitingForPause
        case waiting
        case rollingBack
        case other(String)
    }
}

extension Cloudflare.Result50 {
    public enum TriggerSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case api
        case binding
        case event
        case cron
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result48: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var instances: [String: Double]
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var scriptName: String
        public var jurisdiction: Cloudflare.Result48.Jurisdiction?
        public var schedules: [Cloudflare.Result48.Schedules]?
        public var scriptDeleted: Bool?
        public var triggeredOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            className: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            instances: [String: Double],
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            scriptName: String,
            jurisdiction: Cloudflare.Result48.Jurisdiction? = nil,
            schedules: [Cloudflare.Result48.Schedules]? = nil,
            scriptDeleted: Bool? = nil,
            triggeredOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.className = className
            self.createdOn = createdOn
            self.id = id
            self.instances = instances
            self.modifiedOn = modifiedOn
            self.name = name
            self.scriptName = scriptName
            self.jurisdiction = jurisdiction
            self.schedules = schedules
            self.scriptDeleted = scriptDeleted
            self.triggeredOn = triggeredOn
        }
    }
}

extension Cloudflare.Result48.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result48 {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension Cloudflare.Result48 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedules: Hashable, Sendable, JSON.Coded {
        public var cron: String
        public var nextInstance: String

        public init(cron: String, nextInstance: String) {
            self.cron = cron
            self.nextInstance = nextInstance
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringUpdateBehavior: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var points: Int64?
        public var riskLevel: Cloudflare.RiskScoringUpdateBehavior.RiskLevel?

        public init(enabled: Bool, points: Int64? = nil, riskLevel: Cloudflare.RiskScoringUpdateBehavior.RiskLevel? = nil) {
            self.enabled = enabled
            self.points = points
            self.riskLevel = riskLevel
        }
    }
}

extension Cloudflare.RiskScoringUpdateBehavior.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringUpdateBehavior {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        @Rest
        public var additional: [String: [String]]

        public init(timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>], additional: [String: [String]] = [:]) {
            self.timestamps = timestamps
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result52: Hashable, Sendable, JSON.Coded {
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        public var values: [String]

        public init(timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>], values: [String]) {
            self.timestamps = timestamps
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var authors: [String]?
        public var publication: String?
        public var publisher: String?
        public var section: String?
        public var url: String?
        public var year: String?

        public init(id: String, title: String, authors: [String]? = nil, publication: String? = nil, publisher: String? = nil, section: String? = nil, url: String? = nil, year: String? = nil) {
            self.id = id
            self.title = title
            self.authors = authors
            self.publication = publication
            self.publisher = publisher
            self.section = section
            self.url = url
            self.year = year
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxonomyMappings: Hashable, Sendable, JSON.Coded {
        public var taxonomy: String
        public var fit: String?
        public var id: String?
        public var name: String?

        public init(taxonomy: String, fit: String? = nil, id: String? = nil, name: String? = nil) {
            self.taxonomy = taxonomy
            self.fit = fit
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedWeaknesses: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var nature: String
        public var view: String?

        public init(id: String, nature: String, view: String? = nil) {
            self.id = id
            self.nature = nature
            self.view = view
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Related: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var name: String
        public var aka: String?
        public var category: Cloudflare.Related.Category?
        @Named("estimatedUsers")
        public var estimatedUsers: Int64?

        public init(asn: Int64, name: String, aka: String? = nil, category: Cloudflare.Related.Category? = nil, estimatedUsers: Int64? = nil) {
            self.asn = asn
            self.name = name
            self.aka = aka
            self.category = category
            self.estimatedUsers = estimatedUsers
        }
    }
}

extension Cloudflare.Related.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_ISP": .accessIsp
            case "HOSTING_CLOUD_CONTENT": .hostingCloudContent
            case "ORGANIZATION": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessIsp: "ACCESS_ISP"
        case .hostingCloudContent: "HOSTING_CLOUD_CONTENT"
        case .organization: "ORGANIZATION"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Related {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessIsp
        case hostingCloudContent
        case organization
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result53: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result54: Hashable, Sendable, JSON.Coded {
        public var hold: Bool?
        public var holdAfter: String?
        public var includeSubdomains: Bool?

        public init(hold: Bool? = nil, holdAfter: String? = nil, includeSubdomains: Bool? = nil) {
            self.hold = hold
            self.holdAfter = holdAfter
            self.includeSubdomains = includeSubdomains
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.Rules.Action
        public var actionParameters: Cloudflare.Rules.ActionParameters
        public var description: String
        public var enabled: Bool
        public var expression: String

        public init(actionParameters: Cloudflare.Rules.ActionParameters, description: String, enabled: Bool, expression: String) {
            self.actionParameters = actionParameters
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.action = .setTraceSettings
        }

        private init(action: Cloudflare.Rules.Action, actionParameters: Cloudflare.Rules.ActionParameters, description: String, enabled: Bool, expression: String) {
            self.action = action
            self.actionParameters = actionParameters
            self.description = description
            self.enabled = enabled
            self.expression = expression
        }
    }
}

extension Cloudflare.Rules.Action {
    public var description: String { rawValue }
}

extension Cloudflare.Rules {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setTraceSettings = "set_trace_settings"
    }
}

extension Cloudflare.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
        public var samplingRatio: Double

        public init(samplingRatio: Double) {
            self.samplingRatio = samplingRatio
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterSecurityTxt: Hashable, Sendable, JSON.Coded {
        public var contact: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acknowledgments: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var canonical: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var enabled: Bool?
        public var encryption: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var hiring: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var policy: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var preferredLanguages: String?

        public init(
            contact: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acknowledgments: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            canonical: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            enabled: Bool? = nil,
            encryption: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            hiring: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            policy: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            preferredLanguages: String? = nil
        ) {
            self.contact = contact
            self.expires = expires
            self.acknowledgments = acknowledgments
            self.canonical = canonical
            self.enabled = enabled
            self.encryption = encryption
            self.hiring = hiring
            self.policy = policy
            self.preferredLanguages = preferredLanguages
        }
    }
}

extension Cloudflare {
    public enum SpeedAutomaticPlatformOptimizationPatchValue: Hashable, Sendable, JSON.Coded {
        indirect case off(String)
        indirect case object(Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue.Object)
        case other(JSON)
    }
}

extension Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("off")].contains(json) { return .off(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try String.coder.json(value)
                case .object(let value): try Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var cacheByDeviceType: Bool?
        public var cf: Bool?
        public var enabled: Bool?
        public var hostnames: [String]?
        public var recheck: Bool?
        public var wordpress: Bool?
        public var wpPlugin: Bool?

        public init(cacheByDeviceType: Bool? = nil, cf: Bool? = nil, enabled: Bool? = nil, hostnames: [String]? = nil, recheck: Bool? = nil, wordpress: Bool? = nil, wpPlugin: Bool? = nil) {
            self.cacheByDeviceType = cacheByDeviceType
            self.cf = cf
            self.enabled = enabled
            self.hostnames = hostnames
            self.recheck = recheck
            self.wordpress = wordpress
            self.wpPlugin = wpPlugin
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedBinaryAstResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedBinaryAstResponse.Value?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedBinaryAstResponse.Value? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.SpeedBinaryAstResponse.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedBinaryAstResponse {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case latest
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedCloudflareFonts: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedCloudflareFonts.Value?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedCloudflareFonts.Value? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.SpeedCloudflareFonts.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedCloudflareFonts {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedH2PrioritizationResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedH2PrioritizationResponse.Value?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedH2PrioritizationResponse.Value? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.SpeedH2PrioritizationResponse.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedH2PrioritizationResponse {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedImageResizingResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedImageResizingResponse.Value?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedImageResizingResponse.Value? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.SpeedImageResizingResponse.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "open": .open
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .open: "open"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedImageResizingResponse {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case open
        case latest
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedCloudflareSpeedBrainResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: String? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedTransformationsAllowedOriginsResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: String? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedTransformationsC2paResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedTransformationsC2paResponse.Value?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedTransformationsC2paResponse.Value? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.SpeedTransformationsC2paResponse.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedTransformationsC2paResponse {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedTransformationsConfigValue: Hashable, Sendable, JSON.Coded {
        public var allowedOrigins: String?
        public var c2pa: Cloudflare.SpeedTransformationsConfigValue.C2pa?
        public var transformations: Cloudflare.SpeedTransformationsConfigValue.Transformations?

        public init(allowedOrigins: String? = nil, c2pa: Cloudflare.SpeedTransformationsConfigValue.C2pa? = nil, transformations: Cloudflare.SpeedTransformationsConfigValue.Transformations? = nil) {
            self.allowedOrigins = allowedOrigins
            self.c2pa = c2pa
            self.transformations = transformations
        }
    }
}

extension Cloudflare.SpeedTransformationsConfigValue.C2pa {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedTransformationsConfigValue.Transformations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "open": .open
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .open: "open"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpeedTransformationsConfigValue {
    public enum C2pa: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.SpeedTransformationsConfigValue {
    public enum Transformations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case open
        case latest
        case other(String)
    }
}
