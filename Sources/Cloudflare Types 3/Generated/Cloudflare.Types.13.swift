public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4291
public import IETF_RFC_791
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationRuleInputOriginControlled: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var expression: String
        public let scheme: Cloudflare.MonetizationMonetizationRuleInputOriginControlled.Scheme
        public var description: String?
        public var enabled: Bool?
        public var id: String?

        public init(address: String, expression: String, description: String? = nil, enabled: Bool? = nil, id: String? = nil) {
            self.address = address
            self.expression = expression
            self.description = description
            self.enabled = enabled
            self.id = id
            self.scheme = .originControlled
        }

        private init(address: String, expression: String, scheme: Cloudflare.MonetizationMonetizationRuleInputOriginControlled.Scheme, description: String?, enabled: Bool?, id: String?) {
            self.address = address
            self.expression = expression
            self.scheme = scheme
            self.description = description
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare.MonetizationMonetizationRuleInputOriginControlled.Scheme {
    public var description: String { rawValue }
}

extension Cloudflare.MonetizationMonetizationRuleInputOriginControlled {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originControlled = "origin_controlled"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var address: String
        public var enabled: Bool
        public var expression: String
        public var scheme: Cloudflare.MonetizationMonetizationRule.Scheme
        public var description: String?
        public var price: String?

        public init(id: String, address: String, enabled: Bool, expression: String, scheme: Cloudflare.MonetizationMonetizationRule.Scheme, description: String? = nil, price: String? = nil) {
            self.id = id
            self.address = address
            self.enabled = enabled
            self.expression = expression
            self.scheme = scheme
            self.description = description
            self.price = price
        }
    }
}

extension Cloudflare.MonetizationMonetizationRule.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "upto": .upto
            case "origin_controlled": .originControlled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .upto: "upto"
        case .originControlled: "origin_controlled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MonetizationMonetizationRule {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case upto
        case originControlled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlDaricZoneCanBeEnabled: Hashable, Sendable, JSON.Coded {
        public var canBeEnabled: Bool?
        public var enabled: Bool?
        public var id: String?

        public init(canBeEnabled: Bool? = nil, enabled: Bool? = nil, id: String? = nil) {
            self.canBeEnabled = canBeEnabled
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlDaricConfig: Hashable, Sendable, JSON.Coded {
        public var botOverrides: [String: Cloudflare.PayPerCrawlDaricConfig.BotOverrides]?
        public var enabled: Bool?
        public var priceUsdMicrocents: Int64?

        public init(botOverrides: [String: Cloudflare.PayPerCrawlDaricConfig.BotOverrides]? = nil, enabled: Bool? = nil, priceUsdMicrocents: Int64? = nil) {
            self.botOverrides = botOverrides
            self.enabled = enabled
            self.priceUsdMicrocents = priceUsdMicrocents
        }
    }
}

extension Cloudflare.PayPerCrawlDaricConfig.BotOverrides {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge": .charge
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charge: "charge"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlDaricConfig {
    public enum BotOverrides: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charge
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NelConfigApiMessage: Hashable, Sendable, JSON.Coded {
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
    public struct OhttpGatewayApiError: Hashable, Sendable, JSON.Coded {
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
    public struct OhttpGatewayApiMessage: Hashable, Sendable, JSON.Coded {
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
    public struct ObservatoryResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct ObservatoryTrend: Hashable, Sendable, JSON.Coded {
        public var cls: [Double?]?
        public var fcp: [Double?]?
        public var lcp: [Double?]?
        @Named("performanceScore")
        public var performanceScore: [Double?]?
        public var si: [Double?]?
        public var tbt: [Double?]?
        public var ttfb: [Double?]?
        public var tti: [Double?]?

        public init(
            cls: [Double?]? = nil,
            fcp: [Double?]? = nil,
            lcp: [Double?]? = nil,
            performanceScore: [Double?]? = nil,
            si: [Double?]? = nil,
            tbt: [Double?]? = nil,
            ttfb: [Double?]? = nil,
            tti: [Double?]? = nil
        ) {
            self.cls = cls
            self.fcp = fcp
            self.lcp = lcp
            self.performanceScore = performanceScore
            self.si = si
            self.tbt = tbt
            self.ttfb = ttfb
            self.tti = tti
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryLabeledRegion: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: Cloudflare.ObservatoryLabeledRegion.Value?

        public init(label: String? = nil, value: Cloudflare.ObservatoryLabeledRegion.Value? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension Cloudflare.ObservatoryLabeledRegion.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asia-east1": .asiaEast1
            case "asia-northeast1": .asiaNortheast1
            case "asia-northeast2": .asiaNortheast2
            case "asia-south1": .asiaSouth1
            case "asia-southeast1": .asiaSoutheast1
            case "australia-southeast1": .australiaSoutheast1
            case "europe-north1": .europeNorth1
            case "europe-southwest1": .europeSouthwest1
            case "europe-west1": .europeWest1
            case "europe-west2": .europeWest2
            case "europe-west3": .europeWest3
            case "europe-west4": .europeWest4
            case "europe-west8": .europeWest8
            case "europe-west9": .europeWest9
            case "me-west1": .meWest1
            case "southamerica-east1": .southamericaEast1
            case "us-central1": .usCentral1
            case "us-east1": .usEast1
            case "us-east4": .usEast4
            case "us-south1": .usSouth1
            case "us-west1": .usWest1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asiaEast1: "asia-east1"
        case .asiaNortheast1: "asia-northeast1"
        case .asiaNortheast2: "asia-northeast2"
        case .asiaSouth1: "asia-south1"
        case .asiaSoutheast1: "asia-southeast1"
        case .australiaSoutheast1: "australia-southeast1"
        case .europeNorth1: "europe-north1"
        case .europeSouthwest1: "europe-southwest1"
        case .europeWest1: "europe-west1"
        case .europeWest2: "europe-west2"
        case .europeWest3: "europe-west3"
        case .europeWest4: "europe-west4"
        case .europeWest8: "europe-west8"
        case .europeWest9: "europe-west9"
        case .meWest1: "me-west1"
        case .southamericaEast1: "southamerica-east1"
        case .usCentral1: "us-central1"
        case .usEast1: "us-east1"
        case .usEast4: "us-east4"
        case .usSouth1: "us-south1"
        case .usWest1: "us-west1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatoryLabeledRegion {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asiaEast1
        case asiaNortheast1
        case asiaNortheast2
        case asiaSouth1
        case asiaSoutheast1
        case australiaSoutheast1
        case europeNorth1
        case europeSouthwest1
        case europeWest1
        case europeWest2
        case europeWest3
        case europeWest4
        case europeWest8
        case europeWest9
        case meWest1
        case southamericaEast1
        case usCentral1
        case usEast1
        case usEast4
        case usSouth1
        case usWest1
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatorySchedule: Hashable, Sendable, JSON.Coded {
        public var frequency: Cloudflare.ObservatorySchedule.Frequency?
        public var region: Cloudflare.ObservatorySchedule.Region?
        public var url: String?

        public init(frequency: Cloudflare.ObservatorySchedule.Frequency? = nil, region: Cloudflare.ObservatorySchedule.Region? = nil, url: String? = nil) {
            self.frequency = frequency
            self.region = region
            self.url = url
        }
    }
}

extension Cloudflare.ObservatorySchedule.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "WEEKLY": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatorySchedule.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asia-east1": .asiaEast1
            case "asia-northeast1": .asiaNortheast1
            case "asia-northeast2": .asiaNortheast2
            case "asia-south1": .asiaSouth1
            case "asia-southeast1": .asiaSoutheast1
            case "australia-southeast1": .australiaSoutheast1
            case "europe-north1": .europeNorth1
            case "europe-southwest1": .europeSouthwest1
            case "europe-west1": .europeWest1
            case "europe-west2": .europeWest2
            case "europe-west3": .europeWest3
            case "europe-west4": .europeWest4
            case "europe-west8": .europeWest8
            case "europe-west9": .europeWest9
            case "me-west1": .meWest1
            case "southamerica-east1": .southamericaEast1
            case "us-central1": .usCentral1
            case "us-east1": .usEast1
            case "us-east4": .usEast4
            case "us-south1": .usSouth1
            case "us-west1": .usWest1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asiaEast1: "asia-east1"
        case .asiaNortheast1: "asia-northeast1"
        case .asiaNortheast2: "asia-northeast2"
        case .asiaSouth1: "asia-south1"
        case .asiaSoutheast1: "asia-southeast1"
        case .australiaSoutheast1: "australia-southeast1"
        case .europeNorth1: "europe-north1"
        case .europeSouthwest1: "europe-southwest1"
        case .europeWest1: "europe-west1"
        case .europeWest2: "europe-west2"
        case .europeWest3: "europe-west3"
        case .europeWest4: "europe-west4"
        case .europeWest8: "europe-west8"
        case .europeWest9: "europe-west9"
        case .meWest1: "me-west1"
        case .southamericaEast1: "southamerica-east1"
        case .usCentral1: "us-central1"
        case .usEast1: "us-east1"
        case .usEast4: "us-east4"
        case .usSouth1: "us-south1"
        case .usWest1: "us-west1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatorySchedule {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case other(String)
    }
}

extension Cloudflare.ObservatorySchedule {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asiaEast1
        case asiaNortheast1
        case asiaNortheast2
        case asiaSouth1
        case asiaSoutheast1
        case australiaSoutheast1
        case europeNorth1
        case europeSouthwest1
        case europeWest1
        case europeWest2
        case europeWest3
        case europeWest4
        case europeWest8
        case europeWest9
        case meWest1
        case southamericaEast1
        case usCentral1
        case usEast1
        case usEast4
        case usSouth1
        case usWest1
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogMaintenanceRunOperation: Hashable, Sendable, JSON.Coded {
        public var durationMs: Int64
        public var operation: Cloudflare.R2DataCatalogMaintenanceRunOperation.Operation
        public var status: Cloudflare.R2DataCatalogMaintenanceRunOperation.Status
        public var errorCode: Int32?
        public var metrics: JSON?

        public init(
            durationMs: Int64,
            operation: Cloudflare.R2DataCatalogMaintenanceRunOperation.Operation,
            status: Cloudflare.R2DataCatalogMaintenanceRunOperation.Status,
            errorCode: Int32? = nil,
            metrics: JSON? = nil
        ) {
            self.durationMs = durationMs
            self.operation = operation
            self.status = status
            self.errorCode = errorCode
            self.metrics = metrics
        }
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunOperation.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rewrite_manifests": .rewriteManifests
            case "compaction": .compaction
            case "snapshot_expiration": .snapshotExpiration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rewriteManifests: "rewrite_manifests"
        case .compaction: "compaction"
        case .snapshotExpiration: "snapshot_expiration"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunOperation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "failed": .failed
            case "skipped": .skipped
            case "not_run": .notRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .skipped: "skipped"
        case .notRun: "not_run"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunOperation {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rewriteManifests
        case compaction
        case snapshotExpiration
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunOperation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case failed
        case skipped
        case notRun
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetSchemaSummary: Hashable, Sendable, JSON.Coded {
        public var assetClass: String
        public var origin: Cloudflare.PostureAssetSchemaSummary.Origin
        public var displayName: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var version: Int64?

        public init(assetClass: String, origin: Cloudflare.PostureAssetSchemaSummary.Origin, displayName: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, version: Int64? = nil) {
            self.assetClass = assetClass
            self.origin = origin
            self.displayName = displayName
            self.id = id
            self.version = version
        }
    }
}

extension Cloudflare.PostureAssetSchemaSummary.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "cloudflare": .cloudflare
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .cloudflare: "cloudflare"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureAssetSchemaSummary {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case cloudflare
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureDlpContext: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entryIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var matchContextMaxExtent: Int64?
        public var matchContextMinExtent: Int64?
        public var matchContextPayload: JSON?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entryIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            matchContextMaxExtent: Int64? = nil,
            matchContextMinExtent: Int64? = nil,
            matchContextPayload: JSON? = nil
        ) {
            self.created = created
            self.entryIds = entryIds
            self.profileId = profileId
            self.updated = updated
            self.deleted = deleted
            self.id = id
            self.matchContextMaxExtent = matchContextMaxExtent
            self.matchContextMinExtent = matchContextMinExtent
            self.matchContextPayload = matchContextPayload
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingTypeValidationError: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var message: String
        public var code: String?
        public var column: Int64?
        public var field: String?
        public var line: Int64?

        public init(detail: String, message: String, code: String? = nil, column: Int64? = nil, field: String? = nil, line: Int64? = nil) {
            self.detail = detail
            self.message = message
            self.code = code
            self.column = column
            self.field = field
            self.line = line
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingSeverityOverride: Hashable, Sendable, JSON.Coded {
        public var createdBy: String
        public var severity: Cloudflare.PostureFindingSeverityOverride.Severity

        public init(createdBy: String, severity: Cloudflare.PostureFindingSeverityOverride.Severity) {
            self.createdBy = createdBy
            self.severity = severity
        }
    }
}

extension Cloudflare.PostureFindingSeverityOverride.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Critical": .critical
            case "High": .high
            case "Medium": .medium
            case "Low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "Critical"
        case .high: "High"
        case .medium: "Medium"
        case .low: "Low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingSeverityOverride {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationJobSummary: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var stale: Bool
        public var status: Cloudflare.PostureRemediationJobSummary.Status

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, stale: Bool, status: Cloudflare.PostureRemediationJobSummary.Status) {
            self.createdAt = createdAt
            self.id = id
            self.stale = stale
            self.status = status
        }
    }
}

extension Cloudflare.PostureRemediationJobSummary.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            case "validating": .validating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .validating: "validating"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureRemediationJobSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case validating
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookInvocationSummary: Hashable, Sendable, JSON.Coded {
        public var latestJob: Cloudflare.PostureWebhookInvocationSummary.LatestJob
        public var webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var webhookLabel: String

        public init(latestJob: Cloudflare.PostureWebhookInvocationSummary.LatestJob, webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, webhookLabel: String) {
            self.latestJob = latestJob
            self.webhookId = webhookId
            self.webhookLabel = webhookLabel
        }
    }
}

extension Cloudflare.PostureWebhookInvocationSummary.LatestJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureWebhookInvocationSummary.LatestJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case other(String)
    }
}

extension Cloudflare.PostureWebhookInvocationSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestJob: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var stale: Bool
        public var status: Cloudflare.PostureWebhookInvocationSummary.LatestJob.Status

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            stale: Bool,
            status: Cloudflare.PostureWebhookInvocationSummary.LatestJob.Status
        ) {
            self.createdAt = createdAt
            self.id = id
            self.stale = stale
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyRemediationTypeResponse: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var remediationType: String
        public var remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(displayName: String, remediationType: String, remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.displayName = displayName
            self.remediationType = remediationType
            self.remediationTypeId = remediationTypeId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyWebhookConfigResponse: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var webhookConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(displayName: String, webhookConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.displayName = displayName
            self.webhookConfigId = webhookConfigId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyLogRemediationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var url: String

        public init(id: String, type: String, url: String) {
            self.id = id
            self.type = type
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyLogWebhookResponse: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public var url: String

        public init(nickname: String, url: String) {
            self.nickname = nickname
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookJobParameters: Hashable, Sendable, JSON.Coded {
        public var findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.findingInstanceId = findingInstanceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScopeObject: Hashable, Sendable, JSON.Coded {
        public var key: JSON

        public init(key: JSON) {
            self.key = key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageKeys: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesStatsCount: Hashable, Sendable, JSON.Coded {
        public var allowed: Double?
        public var current: Double?

        public init(allowed: Double? = nil, current: Double? = nil) {
            self.allowed = allowed
            self.current = current
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelResolvesToRef: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare {
    public enum IntelIp: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(JSON)
    }
}

extension Cloudflare.IntelIp {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelUrlIntelligenceCategoryWithSource: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var sourceId: Int64?
        public var superCategoryId: Int64?

        public init(id: Int64? = nil, name: String? = nil, sourceId: Int64? = nil, superCategoryId: Int64? = nil) {
            self.id = id
            self.name = name
            self.sourceId = sourceId
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingTopologyMatch: Hashable, Sendable, JSON.Coded {
        public var countries: [String]?
        public var pops: [String]?
        public var regions: [String]?

        public init(countries: [String]? = nil, pops: [String]? = nil, regions: [String]? = nil) {
            self.countries = countries
            self.pops = pops
            self.regions = regions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerJobRef: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var objectTag: String?
        public var objectType: Cloudflare.LogpushTransformerJobRef.ObjectType?

        public init(id: Int64? = nil, name: String? = nil, objectTag: String? = nil, objectType: Cloudflare.LogpushTransformerJobRef.ObjectType? = nil) {
            self.id = id
            self.name = name
            self.objectTag = objectTag
            self.objectType = objectType
        }
    }
}

extension Cloudflare.LogpushTransformerJobRef.ObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zone": .zone
            case "account": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zone: "zone"
        case .account: "account"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushTransformerJobRef {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case account
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicManagedApp: Hashable, Sendable, JSON.Coded {
        public var managedAppId: String
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var name: String?
        public var sourceSubnets: [String]?
        public var type: String?

        public init(managedAppId: String, hostnames: [String]? = nil, ipSubnets: [String]? = nil, name: String? = nil, sourceSubnets: [String]? = nil, type: String? = nil) {
            self.managedAppId = managedAppId
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.name = name
            self.sourceSubnets = sourceSubnets
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicBgpRedistributeSources: Hashable, Sendable, JSON.Coded {
        @Named("static:wan")
        public var staticWan: Bool

        public init(staticWan: Bool) {
            self.staticWan = staticWan
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteManagedRamp: Hashable, Sendable, JSON.Coded {
        public var managedBy: String?

        public init(managedBy: String? = nil) {
            self.managedBy = managedBy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryEventMetadata: Hashable, Sendable, JSON.Coded {
        public var a: Double
        public var k: String
        public var n: Double
        public var t: Double

        public init(a: Double, k: String, n: Double, t: Double) {
            self.a = a
            self.k = k
            self.n = n
            self.t = t
        }
    }
}
