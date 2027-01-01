public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersQueryById: Hashable, Sendable, JSON.Coded {
        public var durableObjectId: String
        public var queries: [Cloudflare.WorkersQuery]

        public init(durableObjectId: String, queries: [Cloudflare.WorkersQuery]) {
            self.durableObjectId = durableObjectId
            self.queries = queries
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersQueryByName: Hashable, Sendable, JSON.Coded {
        public var durableObjectName: String
        public var jurisdiction: Cloudflare.WorkersQueryByName.Jurisdiction
        public var queries: [Cloudflare.WorkersQuery]

        public init(durableObjectName: String, jurisdiction: Cloudflare.WorkersQueryByName.Jurisdiction, queries: [Cloudflare.WorkersQuery]) {
            self.durableObjectName = durableObjectName
            self.jurisdiction = jurisdiction
            self.queries = queries
        }
    }
}

extension Cloudflare.WorkersQueryByName.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fedramp": .fedramp
            case "eu": .eu
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fedramp: "fedramp"
        case .eu: "eu"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersQueryByName {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fedramp
        case eu
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersPlacementRegionsResponse: Hashable, Sendable, JSON.Coded {
        public var providers: [Cloudflare.WorkersPlacementProvider]

        public init(providers: [Cloudflare.WorkersPlacementProvider]) {
            self.providers = providers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersScriptSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersScriptSettingsResponse.Success
        public var result: Cloudflare.WorkersScriptSettingsItem

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersScriptSettingsItem) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersScriptSettingsResponse.Success, result: Cloudflare.WorkersScriptSettingsItem) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersScriptSettingsResponse.Success {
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

extension Cloudflare.WorkersScriptSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersUsageModelResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersUsageModelResponse.Success
        public var result: Cloudflare.WorkersUsageModelResponse.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersUsageModelResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersUsageModelResponse.Success, result: Cloudflare.WorkersUsageModelResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersUsageModelResponse.Success {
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

extension Cloudflare.WorkersUsageModelResponse.Result.UsageModel {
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

extension Cloudflare.WorkersUsageModelResponse.Result {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension Cloudflare.WorkersUsageModelResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.WorkersUsageModelResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var usageModel: Cloudflare.WorkersUsageModelResponse.Result.UsageModel?
        public var userLimits: Cloudflare.WorkersUserLimits?

        public init(usageModel: Cloudflare.WorkersUsageModelResponse.Result.UsageModel? = nil, userLimits: Cloudflare.WorkersUserLimits? = nil) {
            self.usageModel = usageModel
            self.userLimits = userLimits
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersVersionsListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersVersionsListResponse.Success
        public var result: Cloudflare.WorkersVersionsListResponse.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersVersionsListResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersVersionsListResponse.Success, result: Cloudflare.WorkersVersionsListResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersVersionsListResponse.Success {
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

extension Cloudflare.WorkersVersionsListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.WorkersVersionsListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var items: [Cloudflare.WorkersVersionItemShort]?

        public init(items: [Cloudflare.WorkersVersionItemShort]? = nil) {
            self.items = items
        }
    }
}

extension Cloudflare {
    public enum WorkersExportConfig: Hashable, Sendable, JSON.Coded {
        indirect case workersWorkerExport(Cloudflare.WorkersWorkerExport)
        indirect case workersDurableObjectExportVariants(Cloudflare.WorkersDurableObjectExportVariants)
        case other(JSON)
    }
}

extension Cloudflare.WorkersExportConfig {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") && json["state"] == .string("created") {
                    return .workersWorkerExport(try Cloudflare.WorkersWorkerExport.coder.parse(json: json))
                }
                if json.isObject { return .workersDurableObjectExportVariants(try Cloudflare.WorkersDurableObjectExportVariants.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersWorkerExport(let value): try Cloudflare.WorkersWorkerExport.coder.json(value)
                case .workersDurableObjectExportVariants(let value): try Cloudflare.WorkersDurableObjectExportVariants.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersWorker: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: Cloudflare.WorkersWorker.Observability
        public var references: Cloudflare.WorkersWorker.References
        public var subdomain: Cloudflare.WorkersWorker.Subdomain
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewsBaseConfig: Cloudflare.WorkersWorker.PreviewsBaseConfig?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: Cloudflare.WorkersWorker.Observability,
            references: Cloudflare.WorkersWorker.References,
            subdomain: Cloudflare.WorkersWorker.Subdomain,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewsBaseConfig: Cloudflare.WorkersWorker.PreviewsBaseConfig? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.references = references
            self.subdomain = subdomain
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.deployedOn = deployedOn
            self.previewsBaseConfig = previewsBaseConfig
        }
    }
}

extension Cloudflare.WorkersWorker.PreviewsBaseConfig {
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

extension Cloudflare.WorkersWorker.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var hostname: String
        public var id: String
        public var zoneId: String
        public var zoneName: String

        public init(certificateId: String, hostname: String, id: String, zoneId: String, zoneName: String) {
            self.certificateId = certificateId
            self.hostname = hostname
            self.id = id
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare.WorkersWorker.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queues: Hashable, Sendable, JSON.Coded {
        public var queueConsumerId: String
        public var queueId: String
        public var queueName: String

        public init(queueConsumerId: String, queueId: String, queueName: String) {
            self.queueConsumerId = queueConsumerId
            self.queueId = queueId
            self.queueName = queueName
        }
    }
}

extension Cloudflare.WorkersWorker {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare.WorkersWorker {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewsBaseConfig: Hashable, Sendable, JSON.Coded {
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var limits: Cloudflare.WorkersWorker.PreviewsBaseConfig.Limits?
        public var logpush: Bool?
        public var observability: Cloudflare.WorkersObservability?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var tailConsumers: [Cloudflare.QueueProducers]?

        public init(
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            limits: Cloudflare.WorkersWorker.PreviewsBaseConfig.Limits? = nil,
            logpush: Bool? = nil,
            observability: Cloudflare.WorkersObservability? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            tailConsumers: [Cloudflare.QueueProducers]? = nil
        ) {
            self.cacheOptions = cacheOptions
            self.env = env
            self.limits = limits
            self.logpush = logpush
            self.observability = observability
            self.placement = placement
            self.tailConsumers = tailConsumers
        }
    }
}

extension Cloudflare.WorkersWorker {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds]
        public var domains: [Cloudflare.WorkersWorker.References.Domains]
        public var durableObjects: [Cloudflare.DispatchNamespaceOutbounds]
        public var queues: [Cloudflare.WorkersWorker.References.Queues]
        public var workers: [Cloudflare.Votes]

        public init(
            dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds],
            domains: [Cloudflare.WorkersWorker.References.Domains],
            durableObjects: [Cloudflare.DispatchNamespaceOutbounds],
            queues: [Cloudflare.WorkersWorker.References.Queues],
            workers: [Cloudflare.Votes]
        ) {
            self.dispatchNamespaceOutbounds = dispatchNamespaceOutbounds
            self.domains = domains
            self.durableObjects = durableObjects
            self.queues = queues
            self.workers = workers
        }
    }
}

extension Cloudflare.WorkersWorker {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subdomain: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var previewUrlSuffix: String?
        public var previewsEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enabled: Bool? = nil, previewUrlSuffix: String? = nil, previewsEnabled: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enabled = enabled
            self.previewUrlSuffix = previewUrlSuffix
            self.previewsEnabled = previewsEnabled
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRouteResolutionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelHostnameRouteResolutionResponse.Errors]
        public var messages: [Cloudflare.TunnelHostnameRouteResolutionResponse.Messages]
        public var result: Cloudflare.TunnelHostnameRouteResolution
        public let success: Cloudflare.TunnelHostnameRouteResolutionResponse.Success

        public init(
            errors: [Cloudflare.TunnelHostnameRouteResolutionResponse.Errors],
            messages: [Cloudflare.TunnelHostnameRouteResolutionResponse.Messages],
            result: Cloudflare.TunnelHostnameRouteResolution
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelHostnameRouteResolutionResponse.Errors],
            messages: [Cloudflare.TunnelHostnameRouteResolutionResponse.Messages],
            result: Cloudflare.TunnelHostnameRouteResolution,
            success: Cloudflare.TunnelHostnameRouteResolutionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelHostnameRouteResolutionResponse.Success {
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

extension Cloudflare.TunnelHostnameRouteResolutionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelHostnameRouteResolutionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelHostnameRouteResolutionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSubnetResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelSubnetResponseSingle.Errors]
        public var messages: [Cloudflare.TunnelSubnetResponseSingle.Messages]
        public var result: Cloudflare.TunnelSubnet
        public let success: Cloudflare.TunnelSubnetResponseSingle.Success

        public init(errors: [Cloudflare.TunnelSubnetResponseSingle.Errors], messages: [Cloudflare.TunnelSubnetResponseSingle.Messages], result: Cloudflare.TunnelSubnet) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelSubnetResponseSingle.Errors],
            messages: [Cloudflare.TunnelSubnetResponseSingle.Messages],
            result: Cloudflare.TunnelSubnet,
            success: Cloudflare.TunnelSubnetResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelSubnetResponseSingle.Success {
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

extension Cloudflare.TunnelSubnetResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelSubnetResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelSubnetResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSubnetResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelSubnetResponseCollection.Errors]
        public var messages: [Cloudflare.TunnelSubnetResponseCollection.Messages]
        public var result: [Cloudflare.TunnelSubnet]
        public let success: Cloudflare.TunnelSubnetResponseCollection.Success
        public var resultInfo: Cloudflare.TunnelResultInfo?

        public init(
            errors: [Cloudflare.TunnelSubnetResponseCollection.Errors],
            messages: [Cloudflare.TunnelSubnetResponseCollection.Messages],
            result: [Cloudflare.TunnelSubnet],
            resultInfo: Cloudflare.TunnelResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelSubnetResponseCollection.Errors],
            messages: [Cloudflare.TunnelSubnetResponseCollection.Messages],
            result: [Cloudflare.TunnelSubnet],
            success: Cloudflare.TunnelSubnetResponseCollection.Success,
            resultInfo: Cloudflare.TunnelResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TunnelSubnetResponseCollection.Success {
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

extension Cloudflare.TunnelSubnetResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelSubnetResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelSubnetResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringHighDlpBehaviorResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringHighDlpBehaviorResponse.Success
        public var result: Cloudflare.RiskScoringHighDlpBehavior?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.RiskScoringHighDlpBehavior? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.RiskScoringHighDlpBehaviorResponse.Success, result: Cloudflare.RiskScoringHighDlpBehavior?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RiskScoringHighDlpBehaviorResponse.Success {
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

extension Cloudflare.RiskScoringHighDlpBehaviorResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringBehaviorsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringBehaviorsResponse.Success
        public var result: Cloudflare.RiskScoringBehaviors?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.RiskScoringBehaviors? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.RiskScoringBehaviorsResponse.Success, result: Cloudflare.RiskScoringBehaviors?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RiskScoringBehaviorsResponse.Success {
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

extension Cloudflare.RiskScoringBehaviorsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringBehaviorResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringBehaviorResponse.Success
        public var result: Cloudflare.RiskScoringBehavior?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.RiskScoringBehavior? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.RiskScoringBehaviorResponse.Success, result: Cloudflare.RiskScoringBehavior?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RiskScoringBehaviorResponse.Success {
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

extension Cloudflare.RiskScoringBehaviorResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringRiskSummaryResponse.Success
        public var result: Cloudflare.RiskScoringRiskSummary?
        public var resultInfo: Cloudflare.RiskScoringResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.RiskScoringRiskSummary? = nil, resultInfo: Cloudflare.RiskScoringResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.RiskScoringRiskSummaryResponse.Success,
            result: Cloudflare.RiskScoringRiskSummary?,
            resultInfo: Cloudflare.RiskScoringResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RiskScoringRiskSummaryResponse.Success {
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

extension Cloudflare.RiskScoringRiskSummaryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskEventsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringRiskEventsResponse.Success
        public var result: Cloudflare.RiskScoringRiskEvents?
        public var resultInfo: Cloudflare.RiskScoringResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.RiskScoringRiskEvents? = nil, resultInfo: Cloudflare.RiskScoringResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.RiskScoringRiskEventsResponse.Success,
            result: Cloudflare.RiskScoringRiskEvents?,
            resultInfo: Cloudflare.RiskScoringResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RiskScoringRiskEventsResponse.Success {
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

extension Cloudflare.RiskScoringRiskEventsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringEmptyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringEmptyResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.RiskScoringEmptyResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.RiskScoringEmptyResponse.Success {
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

extension Cloudflare.RiskScoringEmptyResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseCollection2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCertificates]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesCertificates]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesCertificates]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
