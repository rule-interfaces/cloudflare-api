public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesClientCertificateV2InputRequest: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var checkPrivateKey: Bool
        public var operatingSystem: Cloudflare.TeamsDevicesClientCertificateV2InputRequest.OperatingSystem
        public var cn: String?
        public var extendedKeyUsage: [Cloudflare.TeamsDevicesClientCertificateV2InputRequest.ExtendedKeyUsage]?
        public var locations: Cloudflare.TeamsDevicesClientCertificateV2InputRequest.Locations?
        public var subjectAlternativeNames: [String]?

        public init(
            certificateId: String,
            checkPrivateKey: Bool,
            operatingSystem: Cloudflare.TeamsDevicesClientCertificateV2InputRequest.OperatingSystem,
            cn: String? = nil,
            extendedKeyUsage: [Cloudflare.TeamsDevicesClientCertificateV2InputRequest.ExtendedKeyUsage]? = nil,
            locations: Cloudflare.TeamsDevicesClientCertificateV2InputRequest.Locations? = nil,
            subjectAlternativeNames: [String]? = nil
        ) {
            self.certificateId = certificateId
            self.checkPrivateKey = checkPrivateKey
            self.operatingSystem = operatingSystem
            self.cn = cn
            self.extendedKeyUsage = extendedKeyUsage
            self.locations = locations
            self.subjectAlternativeNames = subjectAlternativeNames
        }
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest.ExtendedKeyUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clientAuth": .clientAuth
            case "emailProtection": .emailProtection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientAuth: "clientAuth"
        case .emailProtection: "emailProtection"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest.Locations.TrustStores {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest.Locations {
    public enum TrustStores: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "mac": .mac
            case "linux": .linux
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .mac: "mac"
        case .linux: "linux"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest {
    public enum ExtendedKeyUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientAuth
        case emailProtection
        case other(String)
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        public var paths: [String]?
        public var trustStores: [Cloudflare.TeamsDevicesClientCertificateV2InputRequest.Locations.TrustStores]?

        public init(paths: [String]? = nil, trustStores: [Cloudflare.TeamsDevicesClientCertificateV2InputRequest.Locations.TrustStores]? = nil) {
            self.paths = paths
            self.trustStores = trustStores
        }
    }
}

extension Cloudflare.TeamsDevicesClientCertificateV2InputRequest {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case mac
        case linux
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesAntivirusInputRequest: Hashable, Sendable, JSON.Coded {
        public var systemExtensions: [Cloudflare.TeamsDevicesAntivirusInputRequest.SystemExtensions]?
        public var updateWindowDays: Int64?

        public init(systemExtensions: [Cloudflare.TeamsDevicesAntivirusInputRequest.SystemExtensions]? = nil, updateWindowDays: Int64? = nil) {
            self.systemExtensions = systemExtensions
            self.updateWindowDays = updateWindowDays
        }
    }
}

extension Cloudflare.TeamsDevicesAntivirusInputRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemExtensions: Hashable, Sendable, JSON.Coded {
        public var bundleId: String
        public var teamId: String

        public init(bundleId: String, teamId: String) {
            self.bundleId = bundleId
            self.teamId = teamId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesCrowdstrikeInputRequest: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var lastSeen: String?
        public var `operator`: String?
        public var os: String?
        public var overall: String?
        public var sensorConfig: String?
        public var state: Cloudflare.TeamsDevicesCrowdstrikeInputRequest.State?
        public var version: String?
        @Named("versionOperator")
        public var versionOperator: String?

        public init(
            connectionId: String,
            lastSeen: String? = nil,
            operator: String? = nil,
            os: String? = nil,
            overall: String? = nil,
            sensorConfig: String? = nil,
            state: Cloudflare.TeamsDevicesCrowdstrikeInputRequest.State? = nil,
            version: String? = nil,
            versionOperator: String? = nil
        ) {
            self.connectionId = connectionId
            self.lastSeen = lastSeen
            self.`operator` = `operator`
            self.os = os
            self.overall = overall
            self.sensorConfig = sensorConfig
            self.state = state
            self.version = version
            self.versionOperator = versionOperator
        }
    }
}

extension Cloudflare.TeamsDevicesCrowdstrikeInputRequest.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "online": .online
            case "offline": .offline
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .online: "online"
        case .offline: "offline"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesCrowdstrikeInputRequest {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case online
        case offline
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesIntuneInputRequest: Hashable, Sendable, JSON.Coded {
        public var complianceStatus: Cloudflare.TeamsDevicesIntuneInputRequest.ComplianceStatus
        public var connectionId: String

        public init(complianceStatus: Cloudflare.TeamsDevicesIntuneInputRequest.ComplianceStatus, connectionId: String) {
            self.complianceStatus = complianceStatus
            self.connectionId = connectionId
        }
    }
}

extension Cloudflare.TeamsDevicesIntuneInputRequest.ComplianceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliant": .compliant
            case "noncompliant": .noncompliant
            case "unknown": .unknown
            case "notapplicable": .notapplicable
            case "ingraceperiod": .ingraceperiod
            case "error": .error
            case "conflict": .conflict
            case "configmanager": .configmanager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "compliant"
        case .noncompliant: "noncompliant"
        case .unknown: "unknown"
        case .notapplicable: "notapplicable"
        case .ingraceperiod: "ingraceperiod"
        case .error: "error"
        case .conflict: "conflict"
        case .configmanager: "configmanager"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesIntuneInputRequest {
    public enum ComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case noncompliant
        case unknown
        case notapplicable
        case ingraceperiod
        case error
        case conflict
        case configmanager
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesKolideInputRequest: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var authState: [Cloudflare.TeamsDevicesKolideInputRequest.AuthState]?
        @Named("countOperator")
        public var countOperator: String?
        public var issueCount: String?

        public init(connectionId: String, authState: [Cloudflare.TeamsDevicesKolideInputRequest.AuthState]? = nil, countOperator: String? = nil, issueCount: String? = nil) {
            self.connectionId = connectionId
            self.authState = authState
            self.countOperator = countOperator
            self.issueCount = issueCount
        }
    }
}

extension Cloudflare.TeamsDevicesKolideInputRequest.AuthState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Good": .good
            case "Notified": .notified
            case "Will Block": .willBlock
            case "Blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "Good"
        case .notified: "Notified"
        case .willBlock: "Will Block"
        case .blocked: "Blocked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesKolideInputRequest {
    public enum AuthState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case notified
        case willBlock
        case blocked
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesTaniumInputRequest: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var eidLastSeen: String?
        public var `operator`: String?
        public var riskLevel: Cloudflare.TeamsDevicesTaniumInputRequest.RiskLevel?
        @Named("scoreOperator")
        public var scoreOperator: String?
        public var totalScore: Double?

        public init(
            connectionId: String,
            eidLastSeen: String? = nil,
            operator: String? = nil,
            riskLevel: Cloudflare.TeamsDevicesTaniumInputRequest.RiskLevel? = nil,
            scoreOperator: String? = nil,
            totalScore: Double? = nil
        ) {
            self.connectionId = connectionId
            self.eidLastSeen = eidLastSeen
            self.`operator` = `operator`
            self.riskLevel = riskLevel
            self.scoreOperator = scoreOperator
            self.totalScore = totalScore
        }
    }
}

extension Cloudflare.TeamsDevicesTaniumInputRequest.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesTaniumInputRequest {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSentineloneS2sInputRequest: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var activeThreats: Int64?
        public var infected: Bool?
        public var isActive: Bool?
        public var networkStatus: Cloudflare.TeamsDevicesSentineloneS2sInputRequest.NetworkStatus?
        public var operationalState: Cloudflare.TeamsDevicesSentineloneS2sInputRequest.OperationalState?
        public var `operator`: String?

        public init(
            connectionId: String,
            activeThreats: Int64? = nil,
            infected: Bool? = nil,
            isActive: Bool? = nil,
            networkStatus: Cloudflare.TeamsDevicesSentineloneS2sInputRequest.NetworkStatus? = nil,
            operationalState: Cloudflare.TeamsDevicesSentineloneS2sInputRequest.OperationalState? = nil,
            operator: String? = nil
        ) {
            self.connectionId = connectionId
            self.activeThreats = activeThreats
            self.infected = infected
            self.isActive = isActive
            self.networkStatus = networkStatus
            self.operationalState = operationalState
            self.`operator` = `operator`
        }
    }
}

extension Cloudflare.TeamsDevicesSentineloneS2sInputRequest.NetworkStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "disconnected": .disconnected
            case "disconnecting": .disconnecting
            case "connecting": .connecting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .disconnected: "disconnected"
        case .disconnecting: "disconnecting"
        case .connecting: "connecting"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesSentineloneS2sInputRequest.OperationalState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "na": .na
            case "partially_disabled": .partiallyDisabled
            case "auto_fully_disabled": .autoFullyDisabled
            case "fully_disabled": .fullyDisabled
            case "auto_partially_disabled": .autoPartiallyDisabled
            case "disabled_error": .disabledError
            case "db_corruption": .dbCorruption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .na: "na"
        case .partiallyDisabled: "partially_disabled"
        case .autoFullyDisabled: "auto_fully_disabled"
        case .fullyDisabled: "fully_disabled"
        case .autoPartiallyDisabled: "auto_partially_disabled"
        case .disabledError: "disabled_error"
        case .dbCorruption: "db_corruption"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesSentineloneS2sInputRequest {
    public enum NetworkStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case disconnected
        case disconnecting
        case connecting
        case other(String)
    }
}

extension Cloudflare.TeamsDevicesSentineloneS2sInputRequest {
    public enum OperationalState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case na
        case partiallyDisabled
        case autoFullyDisabled
        case fullyDisabled
        case autoPartiallyDisabled
        case disabledError
        case dbCorruption
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesCustomS2sInputRequest: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var `operator`: String
        public var score: Double

        public init(connectionId: String, operator: String, score: Double) {
            self.connectionId = connectionId
            self.`operator` = `operator`
            self.score = score
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesRegistrationDeviceDetails: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var clientVersion: String?

        public init(id: String, name: String, clientVersion: String? = nil) {
            self.id = id
            self.name = name
            self.clientVersion = clientVersion
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesPolicySummary: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesUser: Hashable, Sendable, JSON.Coded {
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
    public struct TeamsDevicesGlobalWarpOverride: Hashable, Sendable, JSON.Coded {
        public var disconnect: Bool?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(disconnect: Bool? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.disconnect = disconnect
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetPolicies: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool
        public var id: String
        public var name: String

        public init(default: Bool, id: String, name: String) {
            self.`default` = `default`
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo6: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String
        public var perPage: Int64

        public init(count: Int64, cursor: String, perPage: Int64) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var percentage: Double
        public var attribute: String?

        public init(percentage: Double, attribute: String? = nil) {
            self.percentage = percentage
            self.attribute = attribute
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterIssue: Hashable, Sendable, JSON.Coded {
        public var dismissed: Bool?
        public var hasExtendedContext: Bool?
        public var id: String?
        public var issueClass: String?
        public var issueType: Cloudflare.SecurityCenterIssue.IssueType?
        public var payload: Cloudflare.SecurityCenterIssue.Payload?
        public var resolveLink: String?
        public var resolveText: String?
        public var severity: Cloudflare.SecurityCenterIssue.Severity?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: Cloudflare.SecurityCenterIssue.Source?
        public var status: Cloudflare.SecurityCenterIssue.Status?
        public var subject: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userClassification: Cloudflare.SecurityCenterIssue.UserClassification?

        public init(
            dismissed: Bool? = nil,
            hasExtendedContext: Bool? = nil,
            id: String? = nil,
            issueClass: String? = nil,
            issueType: Cloudflare.SecurityCenterIssue.IssueType? = nil,
            payload: Cloudflare.SecurityCenterIssue.Payload? = nil,
            resolveLink: String? = nil,
            resolveText: String? = nil,
            severity: Cloudflare.SecurityCenterIssue.Severity? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: Cloudflare.SecurityCenterIssue.Source? = nil,
            status: Cloudflare.SecurityCenterIssue.Status? = nil,
            subject: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userClassification: Cloudflare.SecurityCenterIssue.UserClassification? = nil
        ) {
            self.dismissed = dismissed
            self.hasExtendedContext = hasExtendedContext
            self.id = id
            self.issueClass = issueClass
            self.issueType = issueType
            self.payload = payload
            self.resolveLink = resolveLink
            self.resolveText = resolveText
            self.severity = severity
            self.since = since
            self.source = source
            self.status = status
            self.subject = subject
            self.timestamp = timestamp
            self.userClassification = userClassification
        }
    }
}

extension Cloudflare.SecurityCenterIssue.IssueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliance_violation": .complianceViolation
            case "email_security": .emailSecurity
            case "exposed_infrastructure": .exposedInfrastructure
            case "insecure_configuration": .insecureConfiguration
            case "weak_authentication": .weakAuthentication
            case "configuration_suggestion": .configurationSuggestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complianceViolation: "compliance_violation"
        case .emailSecurity: "email_security"
        case .exposedInfrastructure: "exposed_infrastructure"
        case .insecureConfiguration: "insecure_configuration"
        case .weakAuthentication: "weak_authentication"
        case .configurationSuggestion: "configuration_suggestion"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterIssue.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Low": .low
            case "Moderate": .moderate
            case "Critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "Low"
        case .moderate: "Moderate"
        case .critical: "Critical"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterIssue.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare": .cloudflare
            case "riskrecon": .riskrecon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflare: "cloudflare"
        case .riskrecon: "riskrecon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterIssue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterIssue.UserClassification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "accept_risk": .acceptRisk
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .falsePositive: "false_positive"
        case .acceptRisk: "accept_risk"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterIssue {
    public enum IssueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complianceViolation
        case emailSecurity
        case exposedInfrastructure
        case insecureConfiguration
        case weakAuthentication
        case configurationSuggestion
        case other(String)
    }
}

extension Cloudflare.SecurityCenterIssue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var detectionMethod: String?
        public var zoneTag: String?

        public init(detectionMethod: String? = nil, zoneTag: String? = nil) {
            self.detectionMethod = detectionMethod
            self.zoneTag = zoneTag
        }
    }
}

extension Cloudflare.SecurityCenterIssue {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case moderate
        case critical
        case other(String)
    }
}

extension Cloudflare.SecurityCenterIssue {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflare
        case riskrecon
        case other(String)
    }
}

extension Cloudflare.SecurityCenterIssue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case resolved
        case other(String)
    }
}

extension Cloudflare.SecurityCenterIssue {
    public enum UserClassification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case acceptRisk
        case other
        case otherValue(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result6: Hashable, Sendable, JSON.Coded {
        public var referenceType: Cloudflare.Result6.ReferenceType?
        public var resourceId: String?
        public var resourceName: String?
        public var resourceType: String?

        public init(referenceType: Cloudflare.Result6.ReferenceType? = nil, resourceId: String? = nil, resourceName: String? = nil, resourceType: String? = nil) {
            self.referenceType = referenceType
            self.resourceId = resourceId
            self.resourceName = resourceName
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare.Result6.ReferenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "referral": .referral
            case "referrer": .referrer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .referral: "referral"
        case .referrer: "referrer"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result6 {
    public enum ReferenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case referral
        case referrer
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamWatermarks: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("downloadedFrom")
        public var downloadedFrom: String?
        public var height: Int64?
        public var name: String?
        public var opacity: Double?
        public var padding: Double?
        public var position: String?
        public var scale: Double?
        public var size: Double?
        public var uid: String?
        public var width: Int64?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            downloadedFrom: String? = nil,
            height: Int64? = nil,
            name: String? = nil,
            opacity: Double? = nil,
            padding: Double? = nil,
            position: String? = nil,
            scale: Double? = nil,
            size: Double? = nil,
            uid: String? = nil,
            width: Int64? = nil
        ) {
            self.created = created
            self.downloadedFrom = downloadedFrom
            self.height = height
            self.name = name
            self.opacity = opacity
            self.padding = padding
            self.position = position
            self.scale = scale
            self.size = size
            self.uid = uid
            self.width = width
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamKeys: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var jwk: String?
        public var pem: String?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, jwk: String? = nil, pem: String? = nil) {
            self.created = created
            self.id = id
            self.jwk = jwk
            self.pem = pem
        }
    }
}

extension Cloudflare.StreamKeys: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "created": created as Any,
                "id": id as Any,
                "jwk": jwk.map { _ in "hidden" } as Any,
                "pem": pem.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOutput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("streamKey")
        public var streamKey: String?
        public var uid: String?
        public var url: String?

        public init(enabled: Bool? = nil, streamKey: String? = nil, uid: String? = nil, url: String? = nil) {
            self.enabled = enabled
            self.streamKey = streamKey
            self.uid = uid
            self.url = url
        }
    }
}

extension Cloudflare.StreamOutput: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "enabled": enabled as Any,
                "streamKey": streamKey.map { _ in "hidden" } as Any,
                "uid": uid as Any,
                "url": url.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLiveInputObjectWithoutUrl: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deleteRecordingAfterDays")
        public var deleteRecordingAfterDays: Int64?
        public var enabled: Bool?
        public var meta: JSON?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uid: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleteRecordingAfterDays: Int64? = nil,
            enabled: Bool? = nil,
            meta: JSON? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uid: String? = nil
        ) {
            self.created = created
            self.deleteRecordingAfterDays = deleteRecordingAfterDays
            self.enabled = enabled
            self.meta = meta
            self.modified = modified
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamAdditionalAudio: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var label: String?
        public var status: Cloudflare.StreamAdditionalAudio.Status?
        public var uid: String?

        public init(default: Bool? = nil, label: String? = nil, status: Cloudflare.StreamAdditionalAudio.Status? = nil, uid: String? = nil) {
            self.`default` = `default`
            self.label = label
            self.status = status
            self.uid = uid
        }
    }
}

extension Cloudflare.StreamAdditionalAudio.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "ready": .ready
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .ready: "ready"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamAdditionalAudio {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case ready
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamCaptions: Hashable, Sendable, JSON.Coded {
        public var generated: Bool?
        public var label: String?
        public var language: String?
        public var status: Cloudflare.StreamCaptions.Status?

        public init(generated: Bool? = nil, label: String? = nil, language: String? = nil, status: Cloudflare.StreamCaptions.Status? = nil) {
            self.generated = generated
            self.label = label
            self.language = language
            self.status = status
        }
    }
}

extension Cloudflare.StreamCaptions.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "inprogress": .inprogress
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .inprogress: "inprogress"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamCaptions {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case inprogress
        case error
        case other(String)
    }
}
