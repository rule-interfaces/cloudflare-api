public import Cloudflare_Namespace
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
    public struct Result35: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var data: JSON
        public var id: String
        public var updatedAt: String

        public init(createdAt: String, data: JSON, id: String, updatedAt: String) {
            self.createdAt = createdAt
            self.data = data
            self.id = id
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result34: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var createdBy: String
        public var id: String
        public var itemCount: Double
        public var name: String
        public var status: String
        public var updatedAt: String
        public var metadata: JSON?

        public init(createdAt: String, createdBy: String, id: String, itemCount: Double, name: String, status: String, updatedAt: String, metadata: JSON? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.itemCount = itemCount
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.metadata = metadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo4: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(hasMore: Bool, page: Int64, perPage: Int64, totalCount: Int64) {
            self.hasMore = hasMore
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Tags4: Hashable, Sendable, JSON.Coded {
        public var appliedBy: Cloudflare.Tags4.AppliedBy
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var value: String
        @Named("categoryId")
        public var categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(appliedBy: Cloudflare.Tags4.AppliedBy, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, value: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.appliedBy = appliedBy
            self.uuid = uuid
            self.value = value
            self.categoryId = categoryId
        }
    }
}

extension Cloudflare.Tags4.AppliedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "analyst": .analyst
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .analyst: "analyst"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Tags4 {
    public enum AppliedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case analyst
        case system
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relevance: Hashable, Sendable, JSON.Coded {
        public var band: Cloudflare.Relevance.Band
        public var pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var pirs: [Cloudflare.Relevance.Pirs]

        public init(band: Cloudflare.Relevance.Band, pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, pirs: [Cloudflare.Relevance.Pirs]) {
            self.band = band
            self.pirId = pirId
            self.pirs = pirs
        }
    }
}

extension Cloudflare.Relevance.Band {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Relevance.Pirs.Band {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Relevance.Pirs.RequirementBasis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current": .current
            case "saved": .saved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "current"
        case .saved: "saved"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Relevance.Pirs {
    public enum Band: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare.Relevance.Pirs {
    public enum RequirementBasis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case saved
        case other(String)
    }
}

extension Cloudflare.Relevance {
    public enum Band: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare.Relevance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pirs: Hashable, Sendable, JSON.Coded {
        public var band: Cloudflare.Relevance.Pirs.Band
        public var pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var requirementBasis: Cloudflare.Relevance.Pirs.RequirementBasis

        public init(band: Cloudflare.Relevance.Pirs.Band, pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, requirementBasis: Cloudflare.Relevance.Pirs.RequirementBasis) {
            self.band = band
            self.pirId = pirId
            self.requirementBasis = requirementBasis
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Skills: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var isActive: Int64
        public var name: String
        public var prompt: String
        public var source: Cloudflare.Skills.Source
        public var type: String
        public var updatedAt: String
        public var config: String?
        public var outputSchema: String?

        public init(
            createdAt: String,
            id: String,
            isActive: Int64,
            name: String,
            prompt: String,
            source: Cloudflare.Skills.Source,
            type: String,
            updatedAt: String,
            config: String? = nil,
            outputSchema: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.isActive = isActive
            self.name = name
            self.prompt = prompt
            self.source = source
            self.type = type
            self.updatedAt = updatedAt
            self.config = config
            self.outputSchema = outputSchema
        }
    }
}

extension Cloudflare.Skills.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Skills {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo3: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var pointer: String?

        public init(pointer: String? = nil) {
            self.pointer = pointer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesV4ResponseMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesTargetEnvironmentInfo: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var targetEnvironment: String

        public init(displayName: String, targetEnvironment: String) {
            self.displayName = displayName
            self.targetEnvironment = targetEnvironment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesClientVersion: Hashable, Sendable, JSON.Coded {
        public var releaseDate: String
        public var version: String
        public var packageSize: Int64?
        public var packageUrl: String?
        public var releaseNotes: String?

        public init(releaseDate: String, version: String, packageSize: Int64? = nil, packageUrl: String? = nil, releaseNotes: String? = nil) {
            self.releaseDate = releaseDate
            self.version = version
            self.packageSize = packageSize
            self.packageUrl = packageUrl
            self.releaseNotes = releaseNotes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesPaginationInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64?

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TeamsDevicesVersionConfig: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var targetEnvironment: String?

        public init(version: String, targetEnvironment: String? = nil) {
            self.version = version
            self.targetEnvironment = targetEnvironment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TeamsDevicesIpProfile: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var enabled: Bool
        public var id: String
        public var match: String
        public var name: String
        public var precedence: Int64
        public var subnetId: String
        public var updatedAt: String
        public var description: String?

        public init(createdAt: String, enabled: Bool, id: String, match: String, name: String, precedence: Int64, subnetId: String, updatedAt: String, description: String? = nil) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.match = match
            self.name = name
            self.precedence = precedence
            self.subnetId = subnetId
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicePostureLog: Hashable, Sendable, JSON.Coded {
        public var device: Cloudflare.TeamsDevicesDevicePostureLog.Device
        public var id: String
        public var posture: Cloudflare.TeamsDevicesDevicePostureLog.Posture
        public var registrationId: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Cloudflare.TeamsDevicesDevicePostureLog.User

        public init(
            device: Cloudflare.TeamsDevicesDevicePostureLog.Device,
            id: String,
            posture: Cloudflare.TeamsDevicesDevicePostureLog.Posture,
            registrationId: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: Cloudflare.TeamsDevicesDevicePostureLog.User
        ) {
            self.device = device
            self.id = id
            self.posture = posture
            self.registrationId = registrationId
            self.timestamp = timestamp
            self.user = user
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Device: Hashable, Sendable, JSON.Coded {
        public var deviceType: String
        public var id: String
        public var manufacturer: String
        public var model: String
        public var name: String
        public var osVersion: String
        public var serialNumber: String
        public var version: String

        public init(deviceType: String, id: String, manufacturer: String, model: String, name: String, osVersion: String, serialNumber: String, version: String) {
            self.deviceType = deviceType
            self.id = id
            self.manufacturer = manufacturer
            self.model = model
            self.name = name
            self.osVersion = osVersion
            self.serialNumber = serialNumber
            self.version = version
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureLog {
    @Coded(keys: .snake)
    public struct Posture: Hashable, Sendable, JSON.Coded {
        public var accessApps: [String: [String]]
        public var gatewayPolicies: [String]
        public var id: String
        public var input: JSON
        public var name: String
        public var success: Bool
        public var type: String
        public var check: JSON?

        public init(accessApps: [String: [String]], gatewayPolicies: [String], id: String, input: JSON, name: String, success: Bool, type: String, check: JSON? = nil) {
            self.accessApps = accessApps
            self.gatewayPolicies = gatewayPolicies
            self.id = id
            self.input = input
            self.name = name
            self.success = success
            self.type = type
            self.check = check
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var name: String

        public init(email: String, id: String, name: String) {
            self.email = email
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicePostureLogResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesTlsConfigRequest: Hashable, Sendable, JSON.Coded {
        public var tlsSockaddr: String
        public var sha256: String?

        public init(tlsSockaddr: String, sha256: String? = nil) {
            self.tlsSockaddr = tlsSockaddr
            self.sha256 = sha256
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesOverrideCode: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension Cloudflare.TeamsDevicesOverrideCode: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "code": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicePostureCheck: Hashable, Sendable, JSON.Coded {
        public var deviceId: String
        public var registrationId: String
        public var ruleId: String
        public var ruleName: String
        public var success: Bool
        public var type: String
        public var userEmail: String
        public var access: [String]?
        public var check: JSON?
        public var description: String?
        public var error: String?
        public var gateway: [String]?
        public var input: JSON?
        public var schedule: String?
        public var timestamp: String?

        public init(
            deviceId: String,
            registrationId: String,
            ruleId: String,
            ruleName: String,
            success: Bool,
            type: String,
            userEmail: String,
            access: [String]? = nil,
            check: JSON? = nil,
            description: String? = nil,
            error: String? = nil,
            gateway: [String]? = nil,
            input: JSON? = nil,
            schedule: String? = nil,
            timestamp: String? = nil
        ) {
            self.deviceId = deviceId
            self.registrationId = registrationId
            self.ruleId = ruleId
            self.ruleName = ruleName
            self.success = success
            self.type = type
            self.userEmail = userEmail
            self.access = access
            self.check = check
            self.description = description
            self.error = error
            self.gateway = gateway
            self.input = input
            self.schedule = schedule
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicePostureCheckResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesPhysicalDevice: Hashable, Sendable, JSON.Coded {
        public var activeRegistrations: Int64
        public var createdAt: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var updatedAt: String
        public var clientVersion: String?
        public var deletedAt: String?
        public var deviceType: String?
        public var hardwareId: String?
        public var lastSeenAt: String?
        public var lastSeenRegistration: Cloudflare.TeamsDevicesPhysicalDevice.LastSeenRegistration?
        public var lastSeenUser: Cloudflare.TeamsDevicesPhysicalDevice.LastSeenUser?
        public var macAddress: String?
        public var manufacturer: String?
        public var model: String?
        public var multiuser: Bool?
        public var osVersion: String?
        public var osVersionExtra: String?
        public var publicIp: String?
        public var serialNumber: String?

        public init(
            activeRegistrations: Int64,
            createdAt: String,
            id: String,
            name: String,
            tags: [String: String],
            updatedAt: String,
            clientVersion: String? = nil,
            deletedAt: String? = nil,
            deviceType: String? = nil,
            hardwareId: String? = nil,
            lastSeenAt: String? = nil,
            lastSeenRegistration: Cloudflare.TeamsDevicesPhysicalDevice.LastSeenRegistration? = nil,
            lastSeenUser: Cloudflare.TeamsDevicesPhysicalDevice.LastSeenUser? = nil,
            macAddress: String? = nil,
            manufacturer: String? = nil,
            model: String? = nil,
            multiuser: Bool? = nil,
            osVersion: String? = nil,
            osVersionExtra: String? = nil,
            publicIp: String? = nil,
            serialNumber: String? = nil
        ) {
            self.activeRegistrations = activeRegistrations
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.clientVersion = clientVersion
            self.deletedAt = deletedAt
            self.deviceType = deviceType
            self.hardwareId = hardwareId
            self.lastSeenAt = lastSeenAt
            self.lastSeenRegistration = lastSeenRegistration
            self.lastSeenUser = lastSeenUser
            self.macAddress = macAddress
            self.manufacturer = manufacturer
            self.model = model
            self.multiuser = multiuser
            self.osVersion = osVersion
            self.osVersionExtra = osVersionExtra
            self.publicIp = publicIp
            self.serialNumber = serialNumber
        }
    }
}

extension Cloudflare.TeamsDevicesPhysicalDevice.LastSeenRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool
        public var deleted: Bool
        public var id: String
        public var name: String
        public var updatedAt: String

        public init(default: Bool, deleted: Bool, id: String, name: String, updatedAt: String) {
            self.`default` = `default`
            self.deleted = deleted
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TeamsDevicesPhysicalDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastSeenRegistration: Hashable, Sendable, JSON.Coded {
        public var policy: Cloudflare.TeamsDevicesPhysicalDevice.LastSeenRegistration.Policy?

        public init(policy: Cloudflare.TeamsDevicesPhysicalDevice.LastSeenRegistration.Policy? = nil) {
            self.policy = policy
        }
    }
}

extension Cloudflare.TeamsDevicesPhysicalDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastSeenUser: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: String?
        public var name: String?

        public init(email: String? = nil, id: String? = nil, name: String? = nil) {
            self.email = email
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesCursorResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String
        public var perPage: Int64
        public var totalCount: Int64?

        public init(count: Int64, cursor: String, perPage: Int64, totalCount: Int64? = nil) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSplitTunnelRequest: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var description: String?
        public var host: String?
        @Rest
        public var additional: [String: JSON]

        public init(address: String? = nil, description: String? = nil, host: String? = nil, additional: [String: JSON] = [:]) {
            self.address = address
            self.description = description
            self.host = host
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSplitTunnelIncludeRequest: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var description: String?
        public var host: String?
        @Rest
        public var additional: [String: JSON]

        public init(address: String? = nil, description: String? = nil, host: String? = nil, additional: [String: JSON] = [:]) {
            self.address = address
            self.description = description
            self.host = host
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesBrowserExtensionConfig: Hashable, Sendable, JSON.Coded {
        public var proxyControl: Cloudflare.TeamsDevicesBrowserExtensionConfig.ProxyControl
        public var proxyEnabled: Bool

        public init(proxyControl: Cloudflare.TeamsDevicesBrowserExtensionConfig.ProxyControl, proxyEnabled: Bool) {
            self.proxyControl = proxyControl
            self.proxyEnabled = proxyEnabled
        }
    }
}

extension Cloudflare.TeamsDevicesBrowserExtensionConfig.ProxyControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unlocked": .unlocked
            case "locked": .locked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unlocked: "unlocked"
        case .locked: "locked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesBrowserExtensionConfig {
    public enum ProxyControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDnsSearchSuffix: Hashable, Sendable, JSON.Coded {
        public var suffix: String
        public var description: String?

        public init(suffix: String, description: String? = nil) {
            self.suffix = suffix
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesGlobalAcceleration: Hashable, Sendable, JSON.Coded {
        public var apiEndpoints: [String]
        public var enabled: Bool
        public var masqueEndpoints: [String]
        public var wireguardEndpoints: [String]
        public var allowManualOverride: Bool?
        public var autoswitch: Bool?

        public init(apiEndpoints: [String], enabled: Bool, masqueEndpoints: [String], wireguardEndpoints: [String], allowManualOverride: Bool? = nil, autoswitch: Bool? = nil) {
            self.apiEndpoints = apiEndpoints
            self.enabled = enabled
            self.masqueEndpoints = masqueEndpoints
            self.wireguardEndpoints = wireguardEndpoints
            self.allowManualOverride = allowManualOverride
            self.autoswitch = autoswitch
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesServiceModeV2: Hashable, Sendable, JSON.Coded {
        public var mode: String?
        public var port: Int64?

        public init(mode: String? = nil, port: Int64? = nil) {
            self.mode = mode
            self.port = port
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesVirtualNetworks: Hashable, Sendable, JSON.Coded {
        public var allowed: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var `default`: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(allowed: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], default: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.allowed = allowed
            self.`default` = `default`
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesVirtualNetworksUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var allowed: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var `default`: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(allowed: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, default: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.allowed = allowed
            self.`default` = `default`
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesWorkspaceOneConfigRequest: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String
        public var authUrl: String
        public var clientId: String
        public var clientSecret: String

        public init(apiUrl: String, authUrl: String, clientId: String, clientSecret: String) {
            self.apiUrl = apiUrl
            self.authUrl = authUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.TeamsDevicesWorkspaceOneConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiUrl": apiUrl as Any,
                "authUrl": authUrl as Any,
                "clientId": clientId as Any,
                "clientSecret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesCrowdstrikeConfigRequest: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String
        public var clientId: String
        public var clientSecret: String
        public var customerId: String

        public init(apiUrl: String, clientId: String, clientSecret: String, customerId: String) {
            self.apiUrl = apiUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.customerId = customerId
        }
    }
}

extension Cloudflare.TeamsDevicesCrowdstrikeConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiUrl": apiUrl as Any,
                "clientId": clientId as Any,
                "clientSecret": "hidden",
                "customerId": customerId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesUptycsConfigRequest: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String
        public var clientKey: String
        public var clientSecret: String
        public var customerId: String

        public init(apiUrl: String, clientKey: String, clientSecret: String, customerId: String) {
            self.apiUrl = apiUrl
            self.clientKey = clientKey
            self.clientSecret = clientSecret
            self.customerId = customerId
        }
    }
}

extension Cloudflare.TeamsDevicesUptycsConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiUrl": apiUrl as Any,
                "clientKey": "hidden",
                "clientSecret": "hidden",
                "customerId": customerId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesIntuneConfigRequest: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public var customerId: String

        public init(clientId: String, clientSecret: String, customerId: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.customerId = customerId
        }
    }
}

extension Cloudflare.TeamsDevicesIntuneConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": "hidden",
                "customerId": customerId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesKolideConfigRequest: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String

        public init(clientId: String, clientSecret: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.TeamsDevicesKolideConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesTaniumConfigRequest: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String
        public var clientSecret: String
        public var accessClientId: String?
        public var accessClientSecret: String?

        public init(apiUrl: String, clientSecret: String, accessClientId: String? = nil, accessClientSecret: String? = nil) {
            self.apiUrl = apiUrl
            self.clientSecret = clientSecret
            self.accessClientId = accessClientId
            self.accessClientSecret = accessClientSecret
        }
    }
}

extension Cloudflare.TeamsDevicesTaniumConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiUrl": apiUrl as Any,
                "clientSecret": "hidden",
                "accessClientId": accessClientId as Any,
                "accessClientSecret": accessClientSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSentineloneS2sConfigRequest: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String
        public var clientSecret: String

        public init(apiUrl: String, clientSecret: String) {
            self.apiUrl = apiUrl
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.TeamsDevicesSentineloneS2sConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiUrl": apiUrl as Any,
                "clientSecret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
