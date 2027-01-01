public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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
    public struct DigitalExperienceMonitoringFleetStatusDevicesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DigitalExperienceMonitoringDevice]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DigitalExperienceMonitoringDevice]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DigitalExperienceMonitoringDevice]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse.Success {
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

extension Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringFleetStatusLiveResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Success
        public var result: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Success,
            result: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Success {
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

extension Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceStats: Hashable, Sendable, JSON.Coded {
        @Named("byColo")
        public var byColo: [Cloudflare.DigitalExperienceMonitoringLiveStat]?
        @Named("byMode")
        public var byMode: [Cloudflare.DigitalExperienceMonitoringLiveStat]?
        @Named("byPlatform")
        public var byPlatform: [Cloudflare.DigitalExperienceMonitoringLiveStat]?
        @Named("byStatus")
        public var byStatus: [Cloudflare.DigitalExperienceMonitoringLiveStat]?
        @Named("byVersion")
        public var byVersion: [Cloudflare.DigitalExperienceMonitoringLiveStat]?
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Double?

        public init(
            byColo: [Cloudflare.DigitalExperienceMonitoringLiveStat]? = nil,
            byMode: [Cloudflare.DigitalExperienceMonitoringLiveStat]? = nil,
            byPlatform: [Cloudflare.DigitalExperienceMonitoringLiveStat]? = nil,
            byStatus: [Cloudflare.DigitalExperienceMonitoringLiveStat]? = nil,
            byVersion: [Cloudflare.DigitalExperienceMonitoringLiveStat]? = nil,
            uniqueDevicesTotal: Double? = nil
        ) {
            self.byColo = byColo
            self.byMode = byMode
            self.byPlatform = byPlatform
            self.byStatus = byStatus
            self.byVersion = byVersion
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("deviceStats")
        public var deviceStats: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Result.DeviceStats?

        public init(deviceStats: Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse.Result.DeviceStats? = nil) {
            self.deviceStats = deviceStats
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringFleetStatusOverTimeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Success
        public var result: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Success,
            result: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Success {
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

extension Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceStats: Hashable, Sendable, JSON.Coded {
        @Named("byMode")
        public var byMode: [Cloudflare.DigitalExperienceMonitoringSchemasAggregateStat]?
        @Named("byStatus")
        public var byStatus: [Cloudflare.DigitalExperienceMonitoringSchemasAggregateStat]?
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Double?

        public init(
            byMode: [Cloudflare.DigitalExperienceMonitoringSchemasAggregateStat]? = nil,
            byStatus: [Cloudflare.DigitalExperienceMonitoringSchemasAggregateStat]? = nil,
            uniqueDevicesTotal: Double? = nil
        ) {
            self.byMode = byMode
            self.byStatus = byStatus
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("deviceStats")
        public var deviceStats: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Result.DeviceStats?

        public init(deviceStats: Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse.Result.DeviceStats? = nil) {
            self.deviceStats = deviceStats
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringGetNotificationsResponse: Hashable, Sendable, JSON.Coded {
        public var notifications: [Cloudflare.DigitalExperienceMonitoringClientNotification]

        public init(notifications: [Cloudflare.DigitalExperienceMonitoringClientNotification]) {
            self.notifications = notifications
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringListRulesResponse: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.DigitalExperienceMonitoringDexRule]?

        public init(rules: [Cloudflare.DigitalExperienceMonitoringDexRule]? = nil) {
            self.rules = rules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDatasetCreation: Hashable, Sendable, JSON.Coded {
        public var dataset: Cloudflare.DlpDataset
        public var encodingVersion: Int32
        public var maxCells: Int64
        public var version: Int64
        public var secret: String?

        public init(dataset: Cloudflare.DlpDataset, encodingVersion: Int32, maxCells: Int64, version: Int64, secret: String? = nil) {
            self.dataset = dataset
            self.encodingVersion = encodingVersion
            self.maxCells = maxCells
            self.version = version
            self.secret = secret
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpEmailRule: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.DlpEmailRule.Action
        public var conditions: [Cloudflare.DlpEmailRuleCondition]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var name: String
        public var priority: Int32
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            action: Cloudflare.DlpEmailRule.Action,
            conditions: [Cloudflare.DlpEmailRuleCondition],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            name: String,
            priority: Int32,
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.action = action
            self.conditions = conditions
            self.createdAt = createdAt
            self.enabled = enabled
            self.name = name
            self.priority = priority
            self.ruleId = ruleId
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare.DlpEmailRule.Action.ActionValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpEmailRule.Action {
    public enum ActionValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "Block"
    }
}

extension Cloudflare.DlpEmailRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.DlpEmailRule.Action.ActionValue
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
            self.action = .block
        }

        private init(action: Cloudflare.DlpEmailRule.Action.ActionValue, message: String?) {
            self.action = action
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpCustomProfile: Hashable, Sendable, JSON.Coded {
        public var allowedMatchCount: Int32
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var ocrEnabled: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var aiContextEnabled: Bool?
        public var confidenceThreshold: Cloudflare.DlpCustomProfile.ConfidenceThreshold?
        public var contextAwareness: Cloudflare.DlpContextAwareness?
        public var dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var entries: [Cloudflare.DlpEntry]?
        public var sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]?
        public var sharedEntries: [Cloudflare.DlpEntry]?

        public init(
            allowedMatchCount: Int32,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            ocrEnabled: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            aiContextEnabled: Bool? = nil,
            confidenceThreshold: Cloudflare.DlpCustomProfile.ConfidenceThreshold? = nil,
            contextAwareness: Cloudflare.DlpContextAwareness? = nil,
            dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            entries: [Cloudflare.DlpEntry]? = nil,
            sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil,
            sharedEntries: [Cloudflare.DlpEntry]? = nil
        ) {
            self.allowedMatchCount = allowedMatchCount
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ocrEnabled = ocrEnabled
            self.updatedAt = updatedAt
            self.aiContextEnabled = aiContextEnabled
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.dataClasses = dataClasses
            self.dataTags = dataTags
            self.description = description
            self.entries = entries
            self.sensitivityLevels = sensitivityLevels
            self.sharedEntries = sharedEntries
        }
    }
}

extension Cloudflare.DlpCustomProfile.ConfidenceThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "very_high": .veryHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .veryHigh: "very_high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpCustomProfile {
    public enum ConfidenceThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case veryHigh
        case other(String)
    }
}

extension Cloudflare {
    public enum DlpEntryOfNewProfile: Hashable, Sendable, JSON.Coded {
        indirect case dlpNewCustomEntry(Cloudflare.DlpNewCustomEntry)
        indirect case dlpNewWordListEntry(Cloudflare.DlpNewWordListEntry)
        case other(JSON)
    }
}

extension Cloudflare.DlpEntryOfNewProfile {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "pattern", "enabled"]) { return .dlpNewCustomEntry(try Cloudflare.DlpNewCustomEntry.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["name", "words", "enabled"]) { return .dlpNewWordListEntry(try Cloudflare.DlpNewWordListEntry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dlpNewCustomEntry(let value): try Cloudflare.DlpNewCustomEntry.coder.json(value)
                case .dlpNewWordListEntry(let value): try Cloudflare.DlpNewWordListEntry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum DlpProfile: Hashable, Sendable, JSON.Coded {
        indirect case customProfile(Cloudflare.DlpProfile.CustomProfile)
        indirect case predefinedProfile(Cloudflare.DlpProfile.PredefinedProfile)
        indirect case integrationProfile(Cloudflare.DlpProfile.IntegrationProfile)
        case other(JSON)
    }
}

extension Cloudflare.DlpProfile.CustomProfile.ConfidenceThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "very_high": .veryHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .veryHigh: "very_high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpProfile.CustomProfile.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpProfile.CustomProfile {
    public enum ConfidenceThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case veryHigh
        case other(String)
    }
}

extension Cloudflare.DlpProfile.CustomProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Cloudflare.DlpProfile.PredefinedProfile.ConfidenceThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "very_high": .veryHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .veryHigh: "very_high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpProfile.PredefinedProfile.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpProfile.PredefinedProfile {
    public enum ConfidenceThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case veryHigh
        case other(String)
    }
}

extension Cloudflare.DlpProfile.PredefinedProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextAwareness: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var skip: Cloudflare.DlpSkipConfig

        public init(enabled: Bool, skip: Cloudflare.DlpSkipConfig) {
            self.enabled = enabled
            self.skip = skip
        }
    }
}

extension Cloudflare.DlpProfile.PredefinedProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predefined
    }
}

extension Cloudflare.DlpProfile.IntegrationProfile.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpProfile.IntegrationProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Cloudflare.DlpProfile {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration") { return .integrationProfile(try Cloudflare.DlpProfile.IntegrationProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customProfile(try Cloudflare.DlpProfile.CustomProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("predefined") { return .predefinedProfile(try Cloudflare.DlpProfile.PredefinedProfile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customProfile(let value): try Cloudflare.DlpProfile.CustomProfile.coder.json(value)
                case .predefinedProfile(let value): try Cloudflare.DlpProfile.PredefinedProfile.coder.json(value)
                case .integrationProfile(let value): try Cloudflare.DlpProfile.IntegrationProfile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DlpProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProfile: Hashable, Sendable, JSON.Coded {
        public var allowedMatchCount: Int32
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var ocrEnabled: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpProfile.CustomProfile.TypeValue
        public var aiContextEnabled: Bool?
        public var confidenceThreshold: Cloudflare.DlpProfile.CustomProfile.ConfidenceThreshold?
        public var contextAwareness: Cloudflare.DlpContextAwareness?
        public var dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var entries: [Cloudflare.DlpEntry]?
        public var sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]?
        public var sharedEntries: [Cloudflare.DlpEntry]?

        public init(
            allowedMatchCount: Int32,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            ocrEnabled: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            aiContextEnabled: Bool? = nil,
            confidenceThreshold: Cloudflare.DlpProfile.CustomProfile.ConfidenceThreshold? = nil,
            contextAwareness: Cloudflare.DlpContextAwareness? = nil,
            dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            entries: [Cloudflare.DlpEntry]? = nil,
            sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil,
            sharedEntries: [Cloudflare.DlpEntry]? = nil
        ) {
            self.allowedMatchCount = allowedMatchCount
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ocrEnabled = ocrEnabled
            self.updatedAt = updatedAt
            self.aiContextEnabled = aiContextEnabled
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.dataClasses = dataClasses
            self.dataTags = dataTags
            self.description = description
            self.entries = entries
            self.sensitivityLevels = sensitivityLevels
            self.sharedEntries = sharedEntries
            self.type = .custom
        }

        private init(
            allowedMatchCount: Int32,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            ocrEnabled: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpProfile.CustomProfile.TypeValue,
            aiContextEnabled: Bool?,
            confidenceThreshold: Cloudflare.DlpProfile.CustomProfile.ConfidenceThreshold?,
            contextAwareness: Cloudflare.DlpContextAwareness?,
            dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?,
            dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?,
            description: String?,
            entries: [Cloudflare.DlpEntry]?,
            sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]?,
            sharedEntries: [Cloudflare.DlpEntry]?
        ) {
            self.allowedMatchCount = allowedMatchCount
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ocrEnabled = ocrEnabled
            self.updatedAt = updatedAt
            self.type = type
            self.aiContextEnabled = aiContextEnabled
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.dataClasses = dataClasses
            self.dataTags = dataTags
            self.description = description
            self.entries = entries
            self.sensitivityLevels = sensitivityLevels
            self.sharedEntries = sharedEntries
        }
    }
}

extension Cloudflare.DlpProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredefinedProfile: Hashable, Sendable, JSON.Coded {
        public var allowedMatchCount: Int32
        public var entries: [Cloudflare.DlpEntry]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public let type: Cloudflare.DlpProfile.PredefinedProfile.TypeValue
        public var aiContextEnabled: Bool?
        public var confidenceThreshold: Cloudflare.DlpProfile.PredefinedProfile.ConfidenceThreshold?
        public var contextAwareness: Cloudflare.DlpProfile.PredefinedProfile.ContextAwareness?
        public var ocrEnabled: Bool?
        public var openAccess: Bool?

        public init(
            allowedMatchCount: Int32,
            entries: [Cloudflare.DlpEntry],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            aiContextEnabled: Bool? = nil,
            confidenceThreshold: Cloudflare.DlpProfile.PredefinedProfile.ConfidenceThreshold? = nil,
            contextAwareness: Cloudflare.DlpProfile.PredefinedProfile.ContextAwareness? = nil,
            ocrEnabled: Bool? = nil,
            openAccess: Bool? = nil
        ) {
            self.allowedMatchCount = allowedMatchCount
            self.entries = entries
            self.id = id
            self.name = name
            self.aiContextEnabled = aiContextEnabled
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.ocrEnabled = ocrEnabled
            self.openAccess = openAccess
            self.type = .predefined
        }

        private init(
            allowedMatchCount: Int32,
            entries: [Cloudflare.DlpEntry],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            type: Cloudflare.DlpProfile.PredefinedProfile.TypeValue,
            aiContextEnabled: Bool?,
            confidenceThreshold: Cloudflare.DlpProfile.PredefinedProfile.ConfidenceThreshold?,
            contextAwareness: Cloudflare.DlpProfile.PredefinedProfile.ContextAwareness?,
            ocrEnabled: Bool?,
            openAccess: Bool?
        ) {
            self.allowedMatchCount = allowedMatchCount
            self.entries = entries
            self.id = id
            self.name = name
            self.type = type
            self.aiContextEnabled = aiContextEnabled
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.ocrEnabled = ocrEnabled
            self.openAccess = openAccess
        }
    }
}

extension Cloudflare.DlpProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationProfile: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entries: [Cloudflare.DlpEntry]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var sharedEntries: [Cloudflare.DlpEntry]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.DlpProfile.IntegrationProfile.TypeValue
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entries: [Cloudflare.DlpEntry],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            sharedEntries: [Cloudflare.DlpEntry],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.entries = entries
            self.id = id
            self.integrationId = integrationId
            self.name = name
            self.sharedEntries = sharedEntries
            self.updatedAt = updatedAt
            self.description = description
            self.type = .integration
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entries: [Cloudflare.DlpEntry],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            sharedEntries: [Cloudflare.DlpEntry],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Cloudflare.DlpProfile.IntegrationProfile.TypeValue,
            description: String?
        ) {
            self.createdAt = createdAt
            self.entries = entries
            self.id = id
            self.integrationId = integrationId
            self.name = name
            self.sharedEntries = sharedEntries
            self.updatedAt = updatedAt
            self.type = type
            self.description = description
        }
    }
}

extension Cloudflare {
    public enum DlpProfileEntryUpdate: Hashable, Sendable, JSON.Coded {
        indirect case dlpNewCustomEntryWithId(Cloudflare.DlpNewCustomEntryWithId)
        indirect case dlpNewCustomEntry(Cloudflare.DlpNewCustomEntry)
        case other(JSON)
    }
}

extension Cloudflare.DlpProfileEntryUpdate {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "pattern", "enabled", "entry_id"]) {
                    return .dlpNewCustomEntryWithId(try Cloudflare.DlpNewCustomEntryWithId.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["name", "pattern", "enabled"]) { return .dlpNewCustomEntry(try Cloudflare.DlpNewCustomEntry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dlpNewCustomEntryWithId(let value): try Cloudflare.DlpNewCustomEntryWithId.coder.json(value)
                case .dlpNewCustomEntry(let value): try Cloudflare.DlpNewCustomEntry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpIntegrationProfileReferences: Hashable, Sendable, JSON.Coded {
        public var dataClasses: [Cloudflare.DlpReferencingDataClass]
        public var entries: [Cloudflare.DlpReferencedIntegrationEntry]
        public var integrationExists: Bool

        public init(dataClasses: [Cloudflare.DlpReferencingDataClass], entries: [Cloudflare.DlpReferencedIntegrationEntry], integrationExists: Bool) {
            self.dataClasses = dataClasses
            self.entries = entries
            self.integrationExists = integrationExists
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpPredefinedProfileConfig: Hashable, Sendable, JSON.Coded {
        public var allowedMatchCount: Int32
        public var enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var entries: [Cloudflare.DlpEntry]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var aiContextEnabled: Bool?
        public var confidenceThreshold: String?
        public var ocrEnabled: Bool?
        public var openAccess: Bool?

        public init(
            allowedMatchCount: Int32,
            enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            entries: [Cloudflare.DlpEntry],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            aiContextEnabled: Bool? = nil,
            confidenceThreshold: String? = nil,
            ocrEnabled: Bool? = nil,
            openAccess: Bool? = nil
        ) {
            self.allowedMatchCount = allowedMatchCount
            self.enabledEntries = enabledEntries
            self.entries = entries
            self.id = id
            self.name = name
            self.aiContextEnabled = aiContextEnabled
            self.confidenceThreshold = confidenceThreshold
            self.ocrEnabled = ocrEnabled
            self.openAccess = openAccess
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsFirewallDnsFirewallReverseDnsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.Success
        public var result: Cloudflare.DnsFirewallDnsFirewallReverseDnsResponseWithPtr?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsFirewallDnsFirewallReverseDnsResponseWithPtr? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.Success,
            result: Cloudflare.DnsFirewallDnsFirewallReverseDnsResponseWithPtr?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse.Success {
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

extension Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsFirewallDnsFirewallResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsFirewallDnsFirewallResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DnsFirewallDnsFirewallClusterResponse]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DnsFirewallDnsFirewallClusterResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsFirewallDnsFirewallResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DnsFirewallDnsFirewallClusterResponse]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsFirewallDnsFirewallResponseCollection.Success {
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

extension Cloudflare.DnsFirewallDnsFirewallResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
