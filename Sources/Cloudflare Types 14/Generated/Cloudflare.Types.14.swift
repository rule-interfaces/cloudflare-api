public import Cloudflare_Namespace
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlan: Hashable, Sendable, JSON.Coded {
        public var zones: [Cloudflare.EmailAccountRulesPlanZone]?

        public init(zones: [Cloudflare.EmailAccountRulesPlanZone]? = nil) {
            self.zones = zones
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerSnapshotsLatestGetResult: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var items: [Cloudflare.MconnTelemetrySnapshot]

        public init(count: Int64, items: [Cloudflare.MconnTelemetrySnapshot]) {
            self.count = count
            self.items = items
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryCuratedReportResult: Hashable, Sendable, JSON.Coded {
        public var publication: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportPublication
        public var report: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport
        public var repositoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var scanId: String

        public init(
            publication: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportPublication,
            report: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport,
            repositoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            scanId: String
        ) {
            self.publication = publication
            self.report = report
            self.repositoryId = repositoryId
            self.scanId = scanId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult: Hashable, Sendable, JSON.Coded {
        public var repositories: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository]
        public var scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var publication: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Publication?
        public var report: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Report?

        public init(
            repositories: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository],
            scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            publication: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Publication? = nil,
            report: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Report? = nil
        ) {
            self.repositories = repositories
            self.scanId = scanId
            self.publication = publication
            self.report = report
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Report.OverallSeverity {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Report {
    public enum OverallSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publication: Hashable, Sendable, JSON.Coded {
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var revisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var version: Int64

        public init(publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, revisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, version: Int64) {
            self.publishedAt = publishedAt
            self.revisionId = revisionId
            self.version = version
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        public var executiveSummary: String
        public var generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var overallSeverity: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Report.OverallSeverity
        public var repositories: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport]
        public var schemaVersion: Int64
        public var title: String

        public init(
            executiveSummary: String,
            generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            overallSeverity: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult.Report.OverallSeverity,
            repositories: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryReport],
            schemaVersion: Int64,
            title: String
        ) {
            self.executiveSummary = executiveSummary
            self.generatedAt = generatedAt
            self.overallSeverity = overallSeverity
            self.repositories = repositories
            self.schemaVersion = schemaVersion
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamMemberWithPolicies: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: String?
        public var policies: [Cloudflare.IamListMemberPolicy]?
        public var roles: [Cloudflare.IamRole]?
        public var status: Cloudflare.IamMemberWithPolicies.Status?
        public var user: Cloudflare.User?

        public init(
            email: String? = nil,
            id: String? = nil,
            policies: [Cloudflare.IamListMemberPolicy]? = nil,
            roles: [Cloudflare.IamRole]? = nil,
            status: Cloudflare.IamMemberWithPolicies.Status? = nil,
            user: Cloudflare.User? = nil
        ) {
            self.email = email
            self.id = id
            self.policies = policies
            self.roles = roles
            self.status = status
            self.user = user
        }
    }
}

extension Cloudflare.IamMemberWithPolicies.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamMemberWithPolicies {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case other(String)
    }
}
