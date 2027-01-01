public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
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
    public struct WorkersScriptResponse: Hashable, Sendable, JSON.Coded {
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var handlers: [String]?
        public var hasAssets: Bool?
        public var hasModules: Bool?
        public var id: String?
        public var lastDeployedFrom: String?
        public var logpush: Bool?
        public var migrationTag: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var namedHandlers: [Cloudflare.WorkersScriptResponse.NamedHandlers]?
        public var observability: Cloudflare.WorkersObservability2?
        public var placement: Cloudflare.WorkersPlacementInfo?
        public var placementMode: Cloudflare.WorkersScriptResponse.PlacementMode?
        public var placementStatus: Cloudflare.WorkersScriptResponse.PlacementStatus?
        public var tag: String?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?
        public var usageModel: Cloudflare.WorkersScriptResponse.UsageModel?

        public init(
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            handlers: [String]? = nil,
            hasAssets: Bool? = nil,
            hasModules: Bool? = nil,
            id: String? = nil,
            lastDeployedFrom: String? = nil,
            logpush: Bool? = nil,
            migrationTag: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            namedHandlers: [Cloudflare.WorkersScriptResponse.NamedHandlers]? = nil,
            observability: Cloudflare.WorkersObservability2? = nil,
            placement: Cloudflare.WorkersPlacementInfo? = nil,
            placementMode: Cloudflare.WorkersScriptResponse.PlacementMode? = nil,
            placementStatus: Cloudflare.WorkersScriptResponse.PlacementStatus? = nil,
            tag: String? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil,
            usageModel: Cloudflare.WorkersScriptResponse.UsageModel? = nil
        ) {
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.createdOn = createdOn
            self.etag = etag
            self.exports = exports
            self.handlers = handlers
            self.hasAssets = hasAssets
            self.hasModules = hasModules
            self.id = id
            self.lastDeployedFrom = lastDeployedFrom
            self.logpush = logpush
            self.migrationTag = migrationTag
            self.modifiedOn = modifiedOn
            self.namedHandlers = namedHandlers
            self.observability = observability
            self.placement = placement
            self.placementMode = placementMode
            self.placementStatus = placementStatus
            self.tag = tag
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.usageModel = usageModel
        }
    }
}

extension Cloudflare.WorkersScriptResponse.PlacementMode {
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

extension Cloudflare.WorkersScriptResponse.PlacementStatus {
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

extension Cloudflare.WorkersScriptResponse.UsageModel {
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

extension Cloudflare.WorkersScriptResponse {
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

extension Cloudflare.WorkersScriptResponse {
    public enum PlacementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smart
        case targeted
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponse {
    public enum PlacementStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case unsupportedApplication
        case insufficientInvocations
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponse {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiDashboard: Hashable, Sendable, JSON.Coded {
        public var timeseries: [Cloudflare.ZoneAnalyticsApiDashboard.Timeseries]?
        public var totals: Cloudflare.ZoneAnalyticsApiTotals?

        public init(timeseries: [Cloudflare.ZoneAnalyticsApiDashboard.Timeseries]? = nil, totals: Cloudflare.ZoneAnalyticsApiTotals? = nil) {
            self.timeseries = timeseries
            self.totals = totals
        }
    }
}

extension Cloudflare.ZoneAnalyticsApiDashboard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeseries: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Cloudflare.ZoneAnalyticsApiBandwidth?
        public var pageviews: Cloudflare.ZoneAnalyticsApiPageviews?
        public var requests: Cloudflare.ZoneAnalyticsApiRequests?
        public var since: Cloudflare.ZoneAnalyticsApiSince?
        public var threats: Cloudflare.ZoneAnalyticsApiThreats?
        public var uniques: Cloudflare.ZoneAnalyticsApiUniques?
        public var until: Cloudflare.ZoneAnalyticsApiUntil?

        public init(
            bandwidth: Cloudflare.ZoneAnalyticsApiBandwidth? = nil,
            pageviews: Cloudflare.ZoneAnalyticsApiPageviews? = nil,
            requests: Cloudflare.ZoneAnalyticsApiRequests? = nil,
            since: Cloudflare.ZoneAnalyticsApiSince? = nil,
            threats: Cloudflare.ZoneAnalyticsApiThreats? = nil,
            uniques: Cloudflare.ZoneAnalyticsApiUniques? = nil,
            until: Cloudflare.ZoneAnalyticsApiUntil? = nil
        ) {
            self.bandwidth = bandwidth
            self.pageviews = pageviews
            self.requests = requests
            self.since = since
            self.threats = threats
            self.uniques = uniques
            self.until = until
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RlanalyticsRateLimitAnalyticsTimeseriesPoint: Hashable, Sendable, JSON.Coded {
        public var rules: [String: Cloudflare.RlanalyticsRateLimitAnalyticsRuleRollup]
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(rules: [String: Cloudflare.RlanalyticsRateLimitAnalyticsRuleRollup], since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.rules = rules
            self.since = since
            self.until = until
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSessionIdentifier: Hashable, Sendable, JSON.Coded {
        public var fields: [Cloudflare.ApiShieldSessionIdentifierField]

        public init(fields: [Cloudflare.ApiShieldSessionIdentifierField]) {
            self.fields = fields
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanZone: Hashable, Sendable, JSON.Coded {
        public var changes: [Cloudflare.EmailAccountRulesPlanChange]?
        public var zoneId: String?
        public var zoneName: String?

        public init(changes: [Cloudflare.EmailAccountRulesPlanChange]? = nil, zoneId: String? = nil, zoneName: String? = nil) {
            self.changes = changes
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryRepositoryReport: Hashable, Sendable, JSON.Coded {
        public var findings: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding]
        public var overallSeverity: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport.OverallSeverity
        public var repositoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var repositoryName: String
        public var summary: String
        public var trafficContext: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext
        public var externalLinks: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportExternalLink]?
        public var limitations: [String]?

        public init(
            findings: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding],
            overallSeverity: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport.OverallSeverity,
            repositoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            repositoryName: String,
            summary: String,
            trafficContext: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext,
            externalLinks: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportExternalLink]? = nil,
            limitations: [String]? = nil
        ) {
            self.findings = findings
            self.overallSeverity = overallSeverity
            self.repositoryId = repositoryId
            self.repositoryName = repositoryName
            self.summary = summary
            self.trafficContext = trafficContext
            self.externalLinks = externalLinks
            self.limitations = limitations
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport.OverallSeverity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport {
    public enum OverallSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamListMemberPolicy: Hashable, Sendable, JSON.Coded {
        public var access: Cloudflare.IamListMemberPolicy.Access?
        public var id: String?
        public var permissionGroups: [Cloudflare.IamPermissionGroup]?
        public var resourceGroups: [Cloudflare.IamResourceGroup]?

        public init(
            access: Cloudflare.IamListMemberPolicy.Access? = nil,
            id: String? = nil,
            permissionGroups: [Cloudflare.IamPermissionGroup]? = nil,
            resourceGroups: [Cloudflare.IamResourceGroup]? = nil
        ) {
            self.access = access
            self.id = id
            self.permissionGroups = permissionGroups
            self.resourceGroups = resourceGroups
        }
    }
}

extension Cloudflare.IamListMemberPolicy.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamListMemberPolicy {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaTest: Hashable, Sendable, JSON.Coded {
        public var steps: [Cloudflare.VulnScannerBolaTestStep]
        public var verdict: Cloudflare.VulnScannerBolaTest.Verdict
        public var preflightErrors: [Cloudflare.VulnScannerBolaTestError]?

        public init(steps: [Cloudflare.VulnScannerBolaTestStep], verdict: Cloudflare.VulnScannerBolaTest.Verdict, preflightErrors: [Cloudflare.VulnScannerBolaTestError]? = nil) {
            self.steps = steps
            self.verdict = verdict
            self.preflightErrors = preflightErrors
        }
    }
}

extension Cloudflare.VulnScannerBolaTest.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "warning": .warning
            case "inconclusive": .inconclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .warning: "warning"
        case .inconclusive: "inconclusive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerBolaTest {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case warning
        case inconclusive
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityQueryRun: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var dry: Bool
        public var granularity: Double
        public var id: String
        public var query: Cloudflare.WorkersObservabilityQueryRun.Query
        public var status: Cloudflare.WorkersObservabilityQueryRun.Status
        public var timeframe: Cloudflare.Timeframe
        @Named("userId")
        public var userId: String
        public var created: String?
        public var statistics: Cloudflare.WorkersObservabilityQueryRun.Statistics?
        public var updated: String?

        public init(
            accountId: String,
            dry: Bool,
            granularity: Double,
            id: String,
            query: Cloudflare.WorkersObservabilityQueryRun.Query,
            status: Cloudflare.WorkersObservabilityQueryRun.Status,
            timeframe: Cloudflare.Timeframe,
            userId: String,
            created: String? = nil,
            statistics: Cloudflare.WorkersObservabilityQueryRun.Statistics? = nil,
            updated: String? = nil
        ) {
            self.accountId = accountId
            self.dry = dry
            self.granularity = granularity
            self.id = id
            self.query = query
            self.status = status
            self.timeframe = timeframe
            self.userId = userId
            self.created = created
            self.statistics = statistics
            self.updated = updated
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryRun.Query.Created {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityQueryRun.Query.Updated {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityQueryRun.Query {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(JSON)
    }
}

extension Cloudflare.WorkersObservabilityQueryRun.Query {
    public enum Updated: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(JSON)
    }
}

extension Cloudflare.WorkersObservabilityQueryRun.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryRun {
    @Coded(keys: .snake)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var adhoc: Bool
        public var created: Cloudflare.WorkersObservabilityQueryRun.Query.Created
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var name: String
        public var parameters: Cloudflare.Parameters
        public var updated: Cloudflare.WorkersObservabilityQueryRun.Query.Updated
        @Named("updatedBy")
        public var updatedBy: String
        public var description: String?

        public init(
            adhoc: Bool,
            created: Cloudflare.WorkersObservabilityQueryRun.Query.Created,
            createdBy: String,
            id: String,
            name: String,
            parameters: Cloudflare.Parameters,
            updated: Cloudflare.WorkersObservabilityQueryRun.Query.Updated,
            updatedBy: String,
            description: String? = nil
        ) {
            self.adhoc = adhoc
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.name = name
            self.parameters = parameters
            self.updated = updated
            self.updatedBy = updatedBy
            self.description = description
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statistics: Hashable, Sendable, JSON.Coded {
        public var bytesRead: Double
        public var elapsed: Double
        public var rowsRead: Double
        public var abrLevel: Double?

        public init(bytesRead: Double, elapsed: Double, rowsRead: Double, abrLevel: Double? = nil) {
            self.bytesRead = bytesRead
            self.elapsed = elapsed
            self.rowsRead = rowsRead
            self.abrLevel = abrLevel
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryRun {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case completed
        case other(String)
    }
}

extension Cloudflare {
    public enum FlagshipCondition4: Hashable, Sendable, JSON.Coded {
        indirect case flagshipBaseCondition(Cloudflare.FlagshipBaseCondition)
        indirect case flagshipLogicalCondition4(Cloudflare.FlagshipLogicalCondition4)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipCondition4 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["attribute", "operator", "value"]) { return .flagshipBaseCondition(try Cloudflare.FlagshipBaseCondition.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["logical_operator", "clauses"]) { return .flagshipLogicalCondition4(try Cloudflare.FlagshipLogicalCondition4.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flagshipBaseCondition(let value): try Cloudflare.FlagshipBaseCondition.coder.json(value)
                case .flagshipLogicalCondition4(let value): try Cloudflare.FlagshipLogicalCondition4.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
