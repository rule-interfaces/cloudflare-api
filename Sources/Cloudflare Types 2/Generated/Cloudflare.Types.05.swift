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
    public struct D1InsightsRecommendation: Hashable, Sendable, JSON.Coded {
        public var databaseId: String
        public var databaseName: String
        public var generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var impactedQueries: [Cloudflare.D1InsightsRecommendation.ImpactedQueries]
        public var priority: Cloudflare.D1InsightsRecommendation.Priority
        public var queryWindow: Cloudflare.D1InsightsRecommendation.QueryWindow
        public var reasoning: String
        public var suggestions: [Cloudflare.D1InsightsRecommendation.Suggestions]
        public var summary: String
        public let type: Cloudflare.D1InsightsRecommendation.TypeValue

        public init(
            databaseId: String,
            databaseName: String,
            generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            impactedQueries: [Cloudflare.D1InsightsRecommendation.ImpactedQueries],
            priority: Cloudflare.D1InsightsRecommendation.Priority,
            queryWindow: Cloudflare.D1InsightsRecommendation.QueryWindow,
            reasoning: String,
            suggestions: [Cloudflare.D1InsightsRecommendation.Suggestions],
            summary: String
        ) {
            self.databaseId = databaseId
            self.databaseName = databaseName
            self.generatedAt = generatedAt
            self.id = id
            self.impactedQueries = impactedQueries
            self.priority = priority
            self.queryWindow = queryWindow
            self.reasoning = reasoning
            self.suggestions = suggestions
            self.summary = summary
            self.type = .indexSuggestion
        }

        private init(
            databaseId: String,
            databaseName: String,
            generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            impactedQueries: [Cloudflare.D1InsightsRecommendation.ImpactedQueries],
            priority: Cloudflare.D1InsightsRecommendation.Priority,
            queryWindow: Cloudflare.D1InsightsRecommendation.QueryWindow,
            reasoning: String,
            suggestions: [Cloudflare.D1InsightsRecommendation.Suggestions],
            summary: String,
            type: Cloudflare.D1InsightsRecommendation.TypeValue
        ) {
            self.databaseId = databaseId
            self.databaseName = databaseName
            self.generatedAt = generatedAt
            self.id = id
            self.impactedQueries = impactedQueries
            self.priority = priority
            self.queryWindow = queryWindow
            self.reasoning = reasoning
            self.suggestions = suggestions
            self.summary = summary
            self.type = type
        }
    }
}

extension Cloudflare.D1InsightsRecommendation.ImpactedQueries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var executionCount: Double
        public var p95QueryDurationMs: Double
        public var totalRowsRead: Double
        public var totalRowsWritten: Double

        public init(executionCount: Double, p95QueryDurationMs: Double, totalRowsRead: Double, totalRowsWritten: Double) {
            self.executionCount = executionCount
            self.p95QueryDurationMs = p95QueryDurationMs
            self.totalRowsRead = totalRowsRead
            self.totalRowsWritten = totalRowsWritten
        }
    }
}

extension Cloudflare.D1InsightsRecommendation.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1InsightsRecommendation.Suggestions.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.D1InsightsRecommendation.Suggestions {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case indexCreation = "index_creation"
    }
}

extension Cloudflare.D1InsightsRecommendation.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.D1InsightsRecommendation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactedQueries: Hashable, Sendable, JSON.Coded {
        public var metrics: Cloudflare.D1InsightsRecommendation.ImpactedQueries.Metrics
        public var query: String

        public init(metrics: Cloudflare.D1InsightsRecommendation.ImpactedQueries.Metrics, query: String) {
            self.metrics = metrics
            self.query = query
        }
    }
}

extension Cloudflare.D1InsightsRecommendation {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension Cloudflare.D1InsightsRecommendation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryWindow: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare.D1InsightsRecommendation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suggestions: Hashable, Sendable, JSON.Coded {
        public let kind: Cloudflare.D1InsightsRecommendation.Suggestions.Kind
        public var sql: String

        public init(sql: String) {
            self.sql = sql
            self.kind = .indexCreation
        }

        private init(kind: Cloudflare.D1InsightsRecommendation.Suggestions.Kind, sql: String) {
            self.kind = kind
            self.sql = sql
        }
    }
}

extension Cloudflare.D1InsightsRecommendation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case indexSuggestion = "index_suggestion"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringCommandsDevicesResponse: Hashable, Sendable, JSON.Coded {
        public var devices: [Cloudflare.DigitalExperienceMonitoringCommandsDevicesResponse.Devices]?

        public init(devices: [Cloudflare.DigitalExperienceMonitoringCommandsDevicesResponse.Devices]? = nil) {
            self.devices = devices
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringCommandsDevicesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Devices: Hashable, Sendable, JSON.Coded {
        @Named("deviceId")
        public var deviceId: String?
        @Named("deviceName")
        public var deviceName: String?
        public var eligible: Bool?
        @Named("ineligibleReason")
        public var ineligibleReason: String?
        @Named("personEmail")
        public var personEmail: String?
        public var platform: String?
        @Named("registrationId")
        public var registrationId: String?
        public var status: String?
        public var timestamp: String?
        public var version: String?

        public init(
            deviceId: String? = nil,
            deviceName: String? = nil,
            eligible: Bool? = nil,
            ineligibleReason: String? = nil,
            personEmail: String? = nil,
            platform: String? = nil,
            registrationId: String? = nil,
            status: String? = nil,
            timestamp: String? = nil,
            version: String? = nil
        ) {
            self.deviceId = deviceId
            self.deviceName = deviceName
            self.eligible = eligible
            self.ineligibleReason = ineligibleReason
            self.personEmail = personEmail
            self.platform = platform
            self.registrationId = registrationId
            self.status = status
            self.timestamp = timestamp
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringGetCommandsQuotaResponse: Hashable, Sendable, JSON.Coded {
        public var quota: Double
        public var quotaUsage: Double
        public var resetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(quota: Double, quotaUsage: Double, resetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.quota = quota
            self.quotaUsage = quotaUsage
            self.resetTime = resetTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringGetCommandsResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [Cloudflare.DigitalExperienceMonitoringGetCommandsResponse.Commands]?

        public init(commands: [Cloudflare.DigitalExperienceMonitoringGetCommandsResponse.Commands]? = nil) {
            self.commands = commands
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringGetCommandsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deviceId: String?
        public var filename: String?
        public var id: String?
        public var registrationId: String?
        public var status: String?
        public var type: String?
        public var userEmail: String?

        public init(
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceId: String? = nil,
            filename: String? = nil,
            id: String? = nil,
            registrationId: String? = nil,
            status: String? = nil,
            type: String? = nil,
            userEmail: String? = nil
        ) {
            self.completedDate = completedDate
            self.createdDate = createdDate
            self.deviceId = deviceId
            self.filename = filename
            self.id = id
            self.registrationId = registrationId
            self.status = status
            self.type = type
            self.userEmail = userEmail
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringPostCommandsResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [Cloudflare.DigitalExperienceMonitoringPostCommandsResponse.Commands]?

        public init(commands: [Cloudflare.DigitalExperienceMonitoringPostCommandsResponse.Commands]? = nil) {
            self.commands = commands
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringPostCommandsResponse.Commands.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_EXEC": .pendingExec
            case "PENDING_UPLOAD": .pendingUpload
            case "SUCCESS": .success
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingExec: "PENDING_EXEC"
        case .pendingUpload: "PENDING_UPLOAD"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringPostCommandsResponse.Commands {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingExec
        case pendingUpload
        case success
        case failed
        case other(String)
    }
}

extension Cloudflare.DigitalExperienceMonitoringPostCommandsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var args: [String: String]?
        public var deviceId: String?
        public var id: String?
        public var registrationId: String?
        public var status: Cloudflare.DigitalExperienceMonitoringPostCommandsResponse.Commands.Status?
        public var type: String?

        public init(
            args: [String: String]? = nil,
            deviceId: String? = nil,
            id: String? = nil,
            registrationId: String? = nil,
            status: Cloudflare.DigitalExperienceMonitoringPostCommandsResponse.Commands.Status? = nil,
            type: String? = nil
        ) {
            self.args = args
            self.deviceId = deviceId
            self.id = id
            self.registrationId = registrationId
            self.status = status
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDeviceDexTestSchemasData: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var kind: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData.Kind
        public var method: String?

        public init(host: String, kind: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData.Kind, method: String? = nil) {
            self.host = host
            self.kind = kind
            self.method = method
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData.Kind {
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

extension Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case traceroute
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDexTargetPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var `default`: Bool?
        public var name: String?

        public init(id: String, default: Bool? = nil, name: String? = nil) {
            self.id = id
            self.`default` = `default`
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringUniqueDevicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Int64

        public init(uniqueDevicesTotal: Int64) {
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse: Hashable, Sendable, JSON.Coded {
        public var hops: [Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops]
        @Named("resultId")
        public var resultId: String
        public var colo: String?
        @Named("deviceName")
        public var deviceName: String?
        public var executionContext: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.ExecutionContext?
        @Named("testId")
        public var testId: String?
        @Named("testName")
        public var testName: String?
        public var timeStart: String?
        public var tunnelType: String?

        public init(
            hops: [Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops],
            resultId: String,
            colo: String? = nil,
            deviceName: String? = nil,
            executionContext: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.ExecutionContext? = nil,
            testId: String? = nil,
            testName: String? = nil,
            timeStart: String? = nil,
            tunnelType: String? = nil
        ) {
            self.hops = hops
            self.resultId = resultId
            self.colo = colo
            self.deviceName = deviceName
            self.executionContext = executionContext
            self.testId = testId
            self.testName = testName
            self.timeStart = timeStart
            self.tunnelType = tunnelType
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.ExecutionContext {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXECUTION_CONTEXT_INVALID": .executionContextInvalid
            case "OUT_OF_TUNNEL": .outOfTunnel
            case "IN_TUNNEL": .inTunnel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .executionContextInvalid: "EXECUTION_CONTEXT_INVALID"
        case .outOfTunnel: "OUT_OF_TUNNEL"
        case .inTunnel: "IN_TUNNEL"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops.Mile {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client-to-app": .clientToApp
            case "client-to-cf-egress": .clientToCfEgress
            case "client-to-cf-ingress": .clientToCfIngress
            case "client-to-isp": .clientToIsp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientToApp: "client-to-app"
        case .clientToCfEgress: "client-to-cf-egress"
        case .clientToCfIngress: "client-to-cf-ingress"
        case .clientToIsp: "client-to-isp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var state: String?
        public var zip: String?

        public init(city: String? = nil, state: String? = nil, zip: String? = nil) {
            self.city = city
            self.state = state
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops {
    public enum Mile: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientToApp
        case clientToCfEgress
        case clientToCfIngress
        case clientToIsp
        case other(String)
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse {
    public enum ExecutionContext: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case executionContextInvalid
        case outOfTunnel
        case inTunnel
        case other(String)
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hops: Hashable, Sendable, JSON.Coded {
        public var ttl: Int64
        public var asn: Int64?
        public var aso: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var location: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops.Location?
        public var mile: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops.Mile?
        public var name: String?
        @Named("packetLossPct")
        public var packetLossPct: Double?
        @Named("rttMs")
        public var rttMs: Int64?

        public init(
            ttl: Int64,
            asn: Int64? = nil,
            aso: String? = nil,
            ipAddress: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops.Location? = nil,
            mile: Cloudflare.DigitalExperienceMonitoringTracerouteTestResultNetworkPathResponse.Hops.Mile? = nil,
            name: String? = nil,
            packetLossPct: Double? = nil,
            rttMs: Int64? = nil
        ) {
            self.ttl = ttl
            self.asn = asn
            self.aso = aso
            self.ipAddress = ipAddress
            self.location = location
            self.mile = mile
            self.name = name
            self.packetLossPct = packetLossPct
            self.rttMs = rttMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTracerouteTestNetworkPathResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("deviceName")
        public var deviceName: String?
        public var interval: String?
        public var kind: String?
        public var name: String?
        @Named("networkPath")
        public var networkPath: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath?
        public var url: String?

        public init(
            id: String,
            deviceName: String? = nil,
            interval: String? = nil,
            kind: String? = nil,
            name: String? = nil,
            networkPath: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.deviceName = deviceName
            self.interval = interval
            self.kind = kind
            self.name = name
            self.networkPath = networkPath
            self.url = url
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Sampling.Unit {
    public var description: String { rawValue }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Sampling {
    public enum Unit: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hours
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public let unit: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Sampling.Unit
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.unit = .hours
        }

        private init(unit: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Sampling.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slots: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var timestamp: String
        @Named("clientToAppRttMs")
        public var clientToAppRttMs: Int64?
        @Named("clientToCfEgressRttMs")
        public var clientToCfEgressRttMs: Int64?
        @Named("clientToCfIngressRttMs")
        public var clientToCfIngressRttMs: Int64?
        @Named("clientToIspRttMs")
        public var clientToIspRttMs: Int64?

        public init(id: String, timestamp: String, clientToAppRttMs: Int64? = nil, clientToCfEgressRttMs: Int64? = nil, clientToCfIngressRttMs: Int64? = nil, clientToIspRttMs: Int64? = nil) {
            self.id = id
            self.timestamp = timestamp
            self.clientToAppRttMs = clientToAppRttMs
            self.clientToCfEgressRttMs = clientToCfEgressRttMs
            self.clientToCfIngressRttMs = clientToCfIngressRttMs
            self.clientToIspRttMs = clientToIspRttMs
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPath: Hashable, Sendable, JSON.Coded {
        public var slots: [Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Slots]
        public var sampling: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Sampling?

        public init(
            slots: [Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Slots],
            sampling: Cloudflare.DigitalExperienceMonitoringTracerouteTestNetworkPathResponse.NetworkPath.Sampling? = nil
        ) {
            self.slots = slots
            self.sampling = sampling
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringWarpToggleChangeEvent: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var accountTag: String?
        public var deviceId: String?
        public var deviceRegistration: String?
        public var hostname: String?
        public var registrationId: String?
        public var serialNumber: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var toggle: Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent.Toggle?
        public var userEmail: String?

        public init(
            accountName: String? = nil,
            accountTag: String? = nil,
            deviceId: String? = nil,
            deviceRegistration: String? = nil,
            hostname: String? = nil,
            registrationId: String? = nil,
            serialNumber: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toggle: Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent.Toggle? = nil,
            userEmail: String? = nil
        ) {
            self.accountName = accountName
            self.accountTag = accountTag
            self.deviceId = deviceId
            self.deviceRegistration = deviceRegistration
            self.hostname = hostname
            self.registrationId = registrationId
            self.serialNumber = serialNumber
            self.timestamp = timestamp
            self.toggle = toggle
            self.userEmail = userEmail
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent.Toggle {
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

extension Cloudflare.DigitalExperienceMonitoringWarpToggleChangeEvent {
    public enum Toggle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpCustomPromptTopic: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var topic: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            topic: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.topic = topic
            self.updatedAt = updatedAt
            self.description = description
            self.profileId = profileId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityLevelRef: Hashable, Sendable, JSON.Coded {
        public var groupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var levelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(groupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, levelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.groupId = groupId
            self.levelId = levelId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataTag: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewDataTag: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataTagCategoryTagUpdate: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(description: String? = nil, name: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.description = description
            self.name = name
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDatasetColumn: Hashable, Sendable, JSON.Coded {
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var headerName: String
        public var numCells: Int64
        public var uploadStatus: Cloudflare.DlpDatasetColumn.UploadStatus

        public init(entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, headerName: String, numCells: Int64, uploadStatus: Cloudflare.DlpDatasetColumn.UploadStatus) {
            self.entryId = entryId
            self.headerName = headerName
            self.numCells = numCells
            self.uploadStatus = uploadStatus
        }
    }
}

extension Cloudflare.DlpDatasetColumn.UploadStatus {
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

extension Cloudflare.DlpDatasetColumn {
    public enum UploadStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewDatasetColumn: Hashable, Sendable, JSON.Coded {
        public var headerName: String
        public var numCells: Int64
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var entryName: String?

        public init(headerName: String, numCells: Int64, entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, entryName: String? = nil) {
            self.headerName = headerName
            self.numCells = numCells
            self.entryId = entryId
            self.entryName = entryName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDocumentFingerprint: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var matchPercent: Int32
        public var name: String
        public var status: Cloudflare.DlpDocumentFingerprint.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fileName: String?
        public var version: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            matchPercent: Int32,
            name: String,
            status: Cloudflare.DlpDocumentFingerprint.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fileName: String? = nil,
            version: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.entryId = entryId
            self.id = id
            self.matchPercent = matchPercent
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.fileName = fileName
            self.version = version
        }
    }
}

extension Cloudflare.DlpDocumentFingerprint.Status {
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

extension Cloudflare.DlpDocumentFingerprint {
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDocumentFingerprintUpload: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var fileName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var matchPercent: Int32
        public var name: String
        public var status: Cloudflare.DlpDocumentFingerprintUpload.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: Int64

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            fileName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            matchPercent: Int32,
            name: String,
            status: Cloudflare.DlpDocumentFingerprintUpload.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: Int64
        ) {
            self.createdAt = createdAt
            self.description = description
            self.entryId = entryId
            self.fileName = fileName
            self.id = id
            self.matchPercent = matchPercent
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension Cloudflare.DlpDocumentFingerprintUpload.Status {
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

extension Cloudflare.DlpDocumentFingerprintUpload {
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
