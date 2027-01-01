public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsWorkload: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var filter: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var tags: [String: String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            filter: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            tags: [String: String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.filter = filter
            self.id = id
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1ReadReplicationDetailsForResponse: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.D1ReadReplicationDetailsForResponse.Mode

        public init(mode: Cloudflare.D1ReadReplicationDetailsForResponse.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.D1ReadReplicationDetailsForResponse.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1ReadReplicationDetailsForResponse {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1SingleQuery: Hashable, Sendable, JSON.Coded {
        public var sql: String
        public var params: [String]?

        public init(sql: String, params: [String]? = nil) {
            self.sql = sql
            self.params = params
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringCpuPctByApp: Hashable, Sendable, JSON.Coded {
        public var cpuPct: Double?
        public var name: String?

        public init(cpuPct: Double? = nil, name: String? = nil) {
            self.cpuPct = cpuPct
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringRamUsedPctByApp: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ramUsedPct: Double?

        public init(name: String? = nil, ramUsedPct: Double? = nil) {
            self.name = name
            self.ramUsedPct = ramUsedPct
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDeviceStateTopNetworksSummary: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var name: String

        public init(count: Int64, name: String) {
            self.count = count
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringLiveStat: Hashable, Sendable, JSON.Coded {
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Double?
        public var value: String?

        public init(uniqueDevicesTotal: Double? = nil, value: String? = nil) {
            self.uniqueDevicesTotal = uniqueDevicesTotal
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringSchemasAggregateStat: Hashable, Sendable, JSON.Coded {
        public var timestamp: String?
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Double?
        public var value: String?

        public init(timestamp: String? = nil, uniqueDevicesTotal: Double? = nil, value: String? = nil) {
            self.timestamp = timestamp
            self.uniqueDevicesTotal = uniqueDevicesTotal
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringPercentiles: Hashable, Sendable, JSON.Coded {
        public var p50: Double?
        public var p90: Double?
        public var p95: Double?
        public var p99: Double?

        public init(p50: Double? = nil, p90: Double? = nil, p95: Double? = nil, p99: Double? = nil) {
            self.p50 = p50
            self.p90 = p90
            self.p95 = p95
            self.p99 = p99
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTestStatPctOverTime: Hashable, Sendable, JSON.Coded {
        public var slots: [Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime.Slots]
        public var avg: Double?
        public var max: Double?
        public var min: Double?

        public init(slots: [Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime.Slots], avg: Double? = nil, max: Double? = nil, min: Double? = nil) {
            self.slots = slots
            self.avg = avg
            self.max = max
            self.min = min
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: Double

        public init(timestamp: String, value: Double) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTestStatOverTime: Hashable, Sendable, JSON.Coded {
        public var slots: [Cloudflare.DigitalExperienceMonitoringTestStatOverTime.Slots]
        public var avg: Int64?
        public var max: Int64?
        public var min: Int64?

        public init(slots: [Cloudflare.DigitalExperienceMonitoringTestStatOverTime.Slots], avg: Int64? = nil, max: Int64? = nil, min: Int64? = nil) {
            self.slots = slots
            self.avg = avg
            self.max = max
            self.min = min
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestStatOverTime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var value: Int64

        public init(timestamp: String, value: Int64) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpStatusCode: Hashable, Sendable, JSON.Coded {
        public var status200: Int64
        public var status300: Int64
        public var status400: Int64
        public var status500: Int64
        public var timestamp: String

        public init(status200: Int64, status300: Int64, status400: Int64, status500: Int64, timestamp: String) {
            self.status200 = status200
            self.status300 = status300
            self.status400 = status400
            self.status500 = status500
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringNotificationOutcome: Hashable, Sendable, JSON.Coded {
        public var durationMs: Int64
        public var registrationId: String
        public var status: Cloudflare.DigitalExperienceMonitoringNotificationOutcome.Status
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(durationMs: Int64, registrationId: String, status: Cloudflare.DigitalExperienceMonitoringNotificationOutcome.Status, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.durationMs = durationMs
            self.registrationId = registrationId
            self.status = status
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringNotificationOutcome.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delivered": .delivered
            case "failed": .failed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivered: "delivered"
        case .failed: "failed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringNotificationOutcome {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivered
        case failed
        case expired
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringNotificationOutcomeCounts: Hashable, Sendable, JSON.Coded {
        public var delivered: Int64
        public var expired: Int64
        public var failed: Int64

        public init(delivered: Int64, expired: Int64, failed: Int64) {
            self.delivered = delivered
            self.expired = expired
            self.failed = failed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDexTargetedTest: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.DigitalExperienceMonitoringDexTargetedTest.Data
        public var enabled: Bool
        public var name: String
        public var testId: String

        public init(data: Cloudflare.DigitalExperienceMonitoringDexTargetedTest.Data, enabled: Bool, name: String, testId: String) {
            self.data = data
            self.enabled = enabled
            self.name = name
            self.testId = testId
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexTargetedTest.Data.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "traceroute": .traceroute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .traceroute: "traceroute"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexTargetedTest.Data {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case traceroute
        case other(String)
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexTargetedTest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var kind: Cloudflare.DigitalExperienceMonitoringDexTargetedTest.Data.Kind
        public var method: String?

        public init(host: String, kind: Cloudflare.DigitalExperienceMonitoringDexTargetedTest.Data.Kind, method: String? = nil) {
            self.host = host
            self.kind = kind
            self.method = method
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringWarpConfigDetails: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var accountTag: String?
        public var configName: String?

        public init(accountName: String? = nil, accountTag: String? = nil, configName: String? = nil) {
            self.accountName = accountName
            self.accountTag = accountTag
            self.configName = configName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataTagTemplate: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDatasetUpload: Hashable, Sendable, JSON.Coded {
        public var numCells: Int64
        public var status: Cloudflare.DlpDatasetUpload.Status
        public var version: Int64

        public init(numCells: Int64, status: Cloudflare.DlpDatasetUpload.Status, version: Int64) {
            self.numCells = numCells
            self.status = status
            self.version = version
        }
    }
}

extension Cloudflare.DlpDatasetUpload.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "empty": .empty
            case "uploading": .uploading
            case "pending": .pending
            case "processing": .processing
            case "failed": .failed
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "empty"
        case .uploading: "uploading"
        case .pending: "pending"
        case .processing: "processing"
        case .failed: "failed"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpDatasetUpload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case uploading
        case pending
        case processing
        case failed
        case complete
        case other(String)
    }
}

extension Cloudflare {
    public enum DlpEmailRuleValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.DlpEmailRuleValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpEntryConfidence: Hashable, Sendable, JSON.Coded {
        public var aiContextAvailable: Bool
        public var available: Bool

        public init(aiContextAvailable: Bool, available: Bool) {
            self.aiContextAvailable = aiContextAvailable
            self.available = available
        }
    }
}

extension Cloudflare {
    public enum DlpPredefinedEntryVariant: Hashable, Sendable, JSON.Coded {
        indirect case promptTopic(Cloudflare.DlpPredefinedEntryVariant.PromptTopic)
        indirect case general(Cloudflare.DlpPredefinedEntryVariant.General)
        case other(JSON)
    }
}

extension Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TopicType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Intent": .intent
            case "Content": .content
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .intent: "Intent"
        case .content: "Content"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpPredefinedEntryVariant.PromptTopic {
    public enum TopicType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case intent
        case content
        case other(String)
    }
}

extension Cloudflare.DlpPredefinedEntryVariant.PromptTopic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTopic = "PromptTopic"
    }
}

extension Cloudflare.DlpPredefinedEntryVariant.General.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpPredefinedEntryVariant.General {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case general = "General"
    }
}

extension Cloudflare.DlpPredefinedEntryVariant {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("PromptTopic") { return .promptTopic(try Cloudflare.DlpPredefinedEntryVariant.PromptTopic.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("General") { return .general(try Cloudflare.DlpPredefinedEntryVariant.General.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .promptTopic(let value): try Cloudflare.DlpPredefinedEntryVariant.PromptTopic.coder.json(value)
                case .general(let value): try Cloudflare.DlpPredefinedEntryVariant.General.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DlpPredefinedEntryVariant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTopic: Hashable, Sendable, JSON.Coded {
        public var topicType: Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TopicType
        public let type: Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TypeValue
        public var description: String?

        public init(topicType: Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TopicType, description: String? = nil) {
            self.topicType = topicType
            self.description = description
            self.type = .promptTopic
        }

        private init(topicType: Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TopicType, type: Cloudflare.DlpPredefinedEntryVariant.PromptTopic.TypeValue, description: String?) {
            self.topicType = topicType
            self.type = type
            self.description = description
        }
    }
}

extension Cloudflare.DlpPredefinedEntryVariant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct General: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.DlpPredefinedEntryVariant.General.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.type = .general
        }

        private init(type: Cloudflare.DlpPredefinedEntryVariant.General.TypeValue, description: String?) {
            self.type = type
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpEntryProfile: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewWordListEntry: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var words: [String]

        public init(enabled: Bool, name: String, words: [String]) {
            self.enabled = enabled
            self.name = name
            self.words = words
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct DlpReferencingDataClass: Hashable, Sendable, JSON.Coded {
        public var currentExpression: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var resultingExpression: String?

        public init(currentExpression: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, resultingExpression: String? = nil) {
            self.currentExpression = currentExpression
            self.id = id
            self.name = name
            self.resultingExpression = resultingExpression
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityLevelTemplate: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpAttachedEntry: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var type: Cloudflare.DlpAttachedEntry.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, type: Cloudflare.DlpAttachedEntry.TypeValue) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.DlpAttachedEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "custom_prompt_topic": .customPromptTopic
            case "predefined": .predefined
            case "integration": .integration
            case "exact_data": .exactData
            case "document_fingerprint": .documentFingerprint
            case "word_list": .wordList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .customPromptTopic: "custom_prompt_topic"
        case .predefined: "predefined"
        case .integration: "integration"
        case .exactData: "exact_data"
        case .documentFingerprint: "document_fingerprint"
        case .wordList: "word_list"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpAttachedEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case customPromptTopic
        case predefined
        case integration
        case exactData
        case documentFingerprint
        case wordList
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsCodedMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var errorChain: [Cloudflare.DlsCodedMessage]?

        public init(code: Int64, message: String, errorChain: [Cloudflare.DlsCodedMessage]? = nil) {
            self.code = code
            self.message = message
            self.errorChain = errorChain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsPrefixBinding: Hashable, Sendable, JSON.Coded {
        public var cidr: String
        public var id: String
        public var prefixId: String
        public var regionKey: String

        public init(cidr: String, id: String, prefixId: String, regionKey: String) {
            self.cidr = cidr
            self.id = id
            self.prefixId = prefixId
            self.regionKey = regionKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsRegionPublic: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var regionKey: String
        public var version: Int64
        public var versionCreatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            regionKey: String,
            version: Int64,
            versionCreatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.regionKey = regionKey
            self.version = version
            self.versionCreatedOn = versionCreatedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsAnalyticsQuery: Hashable, Sendable, JSON.Coded {
        public var dimensions: [String]
        public var limit: Int64
        public var metrics: [String]
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var filters: String?
        public var sort: [String]?

        public init(
            dimensions: [String],
            limit: Int64,
            metrics: [String],
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            filters: String? = nil,
            sort: [String]? = nil
        ) {
            self.dimensions = dimensions
            self.limit = limit
            self.metrics = metrics
            self.since = since
            self.until = until
            self.filters = filters
            self.sort = sort
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsFirewallDnsFirewallReverseDnsResponseWithPtr: Hashable, Sendable, JSON.Coded {
        public var ptr: [String: String]

        public init(ptr: [String: String]) {
            self.ptr = ptr
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsViewResponse: Hashable, Sendable, JSON.Coded {
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var zones: [String]
        public var id: String

        public init(createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, zones: [String], id: String) {
            self.createdTime = createdTime
            self.modifiedTime = modifiedTime
            self.name = name
            self.zones = zones
            self.id = id
        }
    }
}

extension Cloudflare {
    public enum EmailSecurityBulkMessageActionParams: Hashable, Sendable, JSON.Coded {
        indirect case move(Cloudflare.EmailSecurityBulkMessageActionParams.Move)
        indirect case release(Cloudflare.EmailSecurityBulkMessageActionParams.Release)
        case other(JSON)
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Move.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Inbox": .inbox
            case "JunkEmail": .junkEmail
            case "DeletedItems": .deletedItems
            case "RecoverableItemsDeletions": .recoverableItemsDeletions
            case "RecoverableItemsPurges": .recoverableItemsPurges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbox: "Inbox"
        case .junkEmail: "JunkEmail"
        case .deletedItems: "DeletedItems"
        case .recoverableItemsDeletions: "RecoverableItemsDeletions"
        case .recoverableItemsPurges: "RecoverableItemsPurges"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Move.ExpectedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Move.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Move {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case junkEmail
        case deletedItems
        case recoverableItemsDeletions
        case recoverableItemsPurges
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Move {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Move {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case move = "MOVE"
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Release.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams.Release {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case release = "RELEASE"
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("MOVE") { return .move(try Cloudflare.EmailSecurityBulkMessageActionParams.Move.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("RELEASE") { return .release(try Cloudflare.EmailSecurityBulkMessageActionParams.Release.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .move(let value): try Cloudflare.EmailSecurityBulkMessageActionParams.Move.coder.json(value)
                case .release(let value): try Cloudflare.EmailSecurityBulkMessageActionParams.Release.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var clientRecipient: String
        public var destination: Cloudflare.EmailSecurityBulkMessageActionParams.Move.Destination
        public let type: Cloudflare.EmailSecurityBulkMessageActionParams.Move.TypeValue
        public var expectedDisposition: Cloudflare.EmailSecurityBulkMessageActionParams.Move.ExpectedDisposition?

        public init(
            clientRecipient: String,
            destination: Cloudflare.EmailSecurityBulkMessageActionParams.Move.Destination,
            expectedDisposition: Cloudflare.EmailSecurityBulkMessageActionParams.Move.ExpectedDisposition? = nil
        ) {
            self.clientRecipient = clientRecipient
            self.destination = destination
            self.expectedDisposition = expectedDisposition
            self.type = .move
        }

        private init(
            clientRecipient: String,
            destination: Cloudflare.EmailSecurityBulkMessageActionParams.Move.Destination,
            type: Cloudflare.EmailSecurityBulkMessageActionParams.Move.TypeValue,
            expectedDisposition: Cloudflare.EmailSecurityBulkMessageActionParams.Move.ExpectedDisposition?
        ) {
            self.clientRecipient = clientRecipient
            self.destination = destination
            self.type = type
            self.expectedDisposition = expectedDisposition
        }
    }
}

extension Cloudflare.EmailSecurityBulkMessageActionParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public var clientRecipient: String
        public let type: Cloudflare.EmailSecurityBulkMessageActionParams.Release.TypeValue

        public init(clientRecipient: String) {
            self.clientRecipient = clientRecipient
            self.type = .release
        }

        private init(clientRecipient: String, type: Cloudflare.EmailSecurityBulkMessageActionParams.Release.TypeValue) {
            self.clientRecipient = clientRecipient
            self.type = type
        }
    }
}
