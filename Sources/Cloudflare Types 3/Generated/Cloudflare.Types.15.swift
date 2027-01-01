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
    public struct OneOAuthAppIntegration: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var canRemediate: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(application: String, canRemediate: Bool, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.application = application
            self.canRemediate = canRemediate
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneOAuthPermissionType: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesSourceConfig: Hashable, Sendable, JSON.Coded {
        public var deploymentsEnabled: Bool
        public var owner: String
        public var ownerId: String
        public var pathExcludes: [String]
        public var pathIncludes: [String]
        public var prCommentsEnabled: Bool
        public var previewBranchExcludes: [String]
        public var previewBranchIncludes: [String]
        public var previewDeploymentSetting: Cloudflare.PagesSourceConfig.PreviewDeploymentSetting
        public var productionBranch: String
        public var productionDeploymentsEnabled: Bool
        public var repoId: String
        public var repoName: String

        public init(
            deploymentsEnabled: Bool,
            owner: String,
            ownerId: String,
            pathExcludes: [String],
            pathIncludes: [String],
            prCommentsEnabled: Bool,
            previewBranchExcludes: [String],
            previewBranchIncludes: [String],
            previewDeploymentSetting: Cloudflare.PagesSourceConfig.PreviewDeploymentSetting,
            productionBranch: String,
            productionDeploymentsEnabled: Bool,
            repoId: String,
            repoName: String
        ) {
            self.deploymentsEnabled = deploymentsEnabled
            self.owner = owner
            self.ownerId = ownerId
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.prCommentsEnabled = prCommentsEnabled
            self.previewBranchExcludes = previewBranchExcludes
            self.previewBranchIncludes = previewBranchIncludes
            self.previewDeploymentSetting = previewDeploymentSetting
            self.productionBranch = productionBranch
            self.productionDeploymentsEnabled = productionDeploymentsEnabled
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension Cloudflare.PagesSourceConfig.PreviewDeploymentSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesSourceConfig {
    public enum PreviewDeploymentSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64

        public init(cpuMs: Int64) {
            self.cpuMs = cpuMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Placement: Hashable, Sendable, JSON.Coded {
        public var mode: String

        public init(mode: String) {
            self.mode = mode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlSource: Hashable, Sendable, JSON.Coded {
        public var parameter: String?
        public var parameterValueIndex: Int64?
        public var pointer: [String]?

        public init(parameter: String? = nil, parameterValueIndex: Int64? = nil, pointer: [String]? = nil) {
            self.parameter = parameter
            self.parameterValueIndex = parameterValueIndex
            self.pointer = pointer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorUsageStatsDataPoint: Hashable, Sendable, JSON.Coded {
        public var agreementId: String
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var publisherId: String
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64

        public init(agreementId: String, periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, publisherId: String, totalPriceUsdMicrocents: Int64, unitCount: Int64, usageCount: Int64) {
            self.agreementId = agreementId
            self.periodStart = periodStart
            self.publisherId = publisherId
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorUsageStatsTotals: Hashable, Sendable, JSON.Coded {
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64

        public init(totalPriceUsdMicrocents: Int64, unitCount: Int64, usageCount: Int64) {
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUAgreement: Hashable, Sendable, JSON.Coded {
        public var agreementId: String
        public var labels: [String]
        public var status: Cloudflare.PayPerCrawlPPUAgreement.Status
        public var description: String?
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priceUsdMicrocents: Int64?
        public var suggestedUnit: String?

        public init(
            agreementId: String,
            labels: [String],
            status: Cloudflare.PayPerCrawlPPUAgreement.Status,
            description: String? = nil,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priceUsdMicrocents: Int64? = nil,
            suggestedUnit: String? = nil
        ) {
            self.agreementId = agreementId
            self.labels = labels
            self.status = status
            self.description = description
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
            self.priceUsdMicrocents = priceUsdMicrocents
            self.suggestedUnit = suggestedUnit
        }
    }
}

extension Cloudflare.PayPerCrawlPPUAgreement.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "proposed": .proposed
            case "accepted": .accepted
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proposed: "proposed"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUAgreement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proposed
        case accepted
        case rejected
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUPublisherBalanceAccumulated: Hashable, Sendable, JSON.Coded {
        public var amountUsdMicrocents: Int64
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(amountUsdMicrocents: Int64, since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.amountUsdMicrocents = amountUsdMicrocents
            self.since = since
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherBalanceAmount: Hashable, Sendable, JSON.Coded {
        public var amountUsdMicrocents: Int64

        public init(amountUsdMicrocents: Int64) {
            self.amountUsdMicrocents = amountUsdMicrocents
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUPublisherBalancePayout: Hashable, Sendable, JSON.Coded {
        public var amountUsdCents: Int64
        public var id: String
        public var state: Cloudflare.PayPerCrawlPPUPublisherBalancePayout.State
        public var billingMethod: Cloudflare.PayPerCrawlPPUPublisherBalancePayout.BillingMethod?
        public var paidAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            amountUsdCents: Int64,
            id: String,
            state: Cloudflare.PayPerCrawlPPUPublisherBalancePayout.State,
            billingMethod: Cloudflare.PayPerCrawlPPUPublisherBalancePayout.BillingMethod? = nil,
            paidAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amountUsdCents = amountUsdCents
            self.id = id
            self.state = state
            self.billingMethod = billingMethod
            self.paidAt = paidAt
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherBalancePayout.BillingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherBalancePayout.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processing": .processing
            case "paid": .paid
            case "reversed": .reversed
            case "void": .void
            case "non_billable": .nonBillable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .paid: "paid"
        case .reversed: "reversed"
        case .void: "void"
        case .nonBillable: "non_billable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherBalancePayout {
    public enum BillingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case stripe
        case other(String)
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherBalancePayout {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case paid
        case reversed
        case void
        case nonBillable
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUPublisherBalanceStatement: Hashable, Sendable, JSON.Coded {
        public var grossUsdMicrocents: Int64
        public var month: String
        public var netUsdMicrocents: Int64
        public var payoutId: String?

        public init(grossUsdMicrocents: Int64, month: String, netUsdMicrocents: Int64, payoutId: String? = nil) {
            self.grossUsdMicrocents = grossUsdMicrocents
            self.month = month
            self.netUsdMicrocents = netUsdMicrocents
            self.payoutId = payoutId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherUsageStatsDataPoint: Hashable, Sendable, JSON.Coded {
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64
        public var agreementId: String
        public var buyerId: String
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(totalPriceUsdMicrocents: Int64, unitCount: Int64, usageCount: Int64, agreementId: String, buyerId: String, periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
            self.agreementId = agreementId
            self.buyerId = buyerId
            self.periodStart = periodStart
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsFilterV1: Hashable, Sendable, JSON.Coded {
        public var destinationAddress: String?
        public var destinationPort: Int64?
        public var `protocol`: Int64?
        public var sourceAddress: String?
        public var sourcePort: Int64?

        public init(destinationAddress: String? = nil, destinationPort: Int64? = nil, protocol: Int64? = nil, sourceAddress: String? = nil, sourcePort: Int64? = nil) {
            self.destinationAddress = destinationAddress
            self.destinationPort = destinationPort
            self.`protocol` = `protocol`
            self.sourceAddress = sourceAddress
            self.sourcePort = sourcePort
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2ObjectSizeMetrics: Hashable, Sendable, JSON.Coded {
        @Named("metadataSize")
        public var metadataSize: Double?
        public var objects: Double?
        @Named("payloadSize")
        public var payloadSize: Double?

        public init(metadataSize: Double? = nil, objects: Double? = nil, payloadSize: Double? = nil) {
            self.metadataSize = metadataSize
            self.objects = objects
            self.payloadSize = payloadSize
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata2: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tld: String

        public init(name: String, tld: String) {
            self.name = name
            self.tld = tld
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsBulkOperationPendingOrRunning: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Cloudflare.ListsBulkOperationPendingOrRunning.Status

        public init(id: String, status: Cloudflare.ListsBulkOperationPendingOrRunning.Status) {
            self.id = id
            self.status = status
        }
    }
}

extension Cloudflare.ListsBulkOperationPendingOrRunning.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ListsBulkOperationPendingOrRunning {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsBulkOperationCompleted: Hashable, Sendable, JSON.Coded {
        public var completed: String
        public var id: String
        public let status: Cloudflare.ListsBulkOperationCompleted.Status

        public init(completed: String, id: String) {
            self.completed = completed
            self.id = id
            self.status = .completed
        }

        private init(completed: String, id: String, status: Cloudflare.ListsBulkOperationCompleted.Status) {
            self.completed = completed
            self.id = id
            self.status = status
        }
    }
}

extension Cloudflare.ListsBulkOperationCompleted.Status {
    public var description: String { rawValue }
}

extension Cloudflare.ListsBulkOperationCompleted {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsBulkOperationFailed: Hashable, Sendable, JSON.Coded {
        public var completed: String
        public var error: String
        public var id: String
        public let status: Cloudflare.ListsBulkOperationFailed.Status

        public init(completed: String, error: String, id: String) {
            self.completed = completed
            self.error = error
            self.id = id
            self.status = .failed
        }

        private init(completed: String, error: String, id: String, status: Cloudflare.ListsBulkOperationFailed.Status) {
            self.completed = completed
            self.error = error
            self.id = id
            self.status = status
        }
    }
}

extension Cloudflare.ListsBulkOperationFailed.Status {
    public var description: String { rawValue }
}

extension Cloudflare.ListsBulkOperationFailed {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemIpFull: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var createdOn: String
        public var id: String
        public var modifiedOn: String
        public var comment: String?

        public init(ip: String, createdOn: String, id: String, modifiedOn: String, comment: String? = nil) {
            self.ip = ip
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemAsnFull: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var createdOn: String
        public var id: String
        public var modifiedOn: String
        public var comment: String?

        public init(asn: Int64, createdOn: String, id: String, modifiedOn: String, comment: String? = nil) {
            self.asn = asn
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperGCSLikeCredsSchema: Hashable, Sendable, JSON.Coded {
        @Named("clientEmail")
        public var clientEmail: String
        @Named("privateKey")
        public var privateKey: String

        public init(clientEmail: String, privateKey: String) {
            self.clientEmail = clientEmail
            self.privateKey = privateKey
        }
    }
}

extension Cloudflare.R2SlurperGCSLikeCredsSchema: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientEmail": clientEmail as Any,
                "privateKey": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSsoConnectorVerificationInfo: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var status: Cloudflare.IamSsoConnectorVerificationInfo.Status?

        public init(code: String? = nil, status: Cloudflare.IamSsoConnectorVerificationInfo.Status? = nil) {
            self.code = code
            self.status = status
        }
    }
}

extension Cloudflare.IamSsoConnectorVerificationInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting": .awaiting
            case "pending": .pending
            case "failed": .failed
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaiting: "awaiting"
        case .pending: "pending"
        case .failed: "failed"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamSsoConnectorVerificationInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaiting
        case pending
        case failed
        case verified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSchemasAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Cloudflare.IamSchemasAccount.TypeValue
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var legacyFlags: Cloudflare.IamSchemasAccount.LegacyFlags?
        public var managedBy: Cloudflare.IamSchemasAccount.ManagedBy?
        public var settings: Cloudflare.IamSchemasAccount.Settings?

        public init(
            id: String,
            name: String,
            type: Cloudflare.IamSchemasAccount.TypeValue,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            legacyFlags: Cloudflare.IamSchemasAccount.LegacyFlags? = nil,
            managedBy: Cloudflare.IamSchemasAccount.ManagedBy? = nil,
            settings: Cloudflare.IamSchemasAccount.Settings? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.createdOn = createdOn
            self.legacyFlags = legacyFlags
            self.managedBy = managedBy
            self.settings = settings
        }
    }
}

extension Cloudflare.IamSchemasAccount.LegacyFlags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseZoneQuota: Hashable, Sendable, JSON.Coded {
        public var available: Int64?
        public var current: Int64?
        public var maximum: Int64?

        public init(available: Int64? = nil, current: Int64? = nil, maximum: Int64? = nil) {
            self.available = available
            self.current = current
            self.maximum = maximum
        }
    }
}

extension Cloudflare.IamSchemasAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamSchemasAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyFlags: Hashable, Sendable, JSON.Coded {
        public var enterpriseZoneQuota: Cloudflare.IamSchemasAccount.LegacyFlags.EnterpriseZoneQuota?

        public init(enterpriseZoneQuota: Cloudflare.IamSchemasAccount.LegacyFlags.EnterpriseZoneQuota? = nil) {
            self.enterpriseZoneQuota = enterpriseZoneQuota
        }
    }
}

extension Cloudflare.IamSchemasAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedBy: Hashable, Sendable, JSON.Coded {
        public var parentOrgId: String?
        public var parentOrgName: String?
        public var rootOrgId: String?
        public var shouldDisplayParentOrgs: Bool?

        public init(parentOrgId: String? = nil, parentOrgName: String? = nil, rootOrgId: String? = nil, shouldDisplayParentOrgs: Bool? = nil) {
            self.parentOrgId = parentOrgId
            self.parentOrgName = parentOrgName
            self.rootOrgId = rootOrgId
            self.shouldDisplayParentOrgs = shouldDisplayParentOrgs
        }
    }
}

extension Cloudflare.IamSchemasAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var abuseContactEmail: String?
        public var enforceTwofactor: Bool?

        public init(abuseContactEmail: String? = nil, enforceTwofactor: Bool? = nil) {
            self.abuseContactEmail = abuseContactEmail
            self.enforceTwofactor = enforceTwofactor
        }
    }
}

extension Cloudflare.IamSchemasAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enterprise
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyCoverage: Hashable, Sendable, JSON.Coded {
        public var applyingAccounts: Int64
        public var configuredAccounts: Int64
        public var excludedAccounts: Int64
        public var includedAccounts: Int64
        public var pendingReleases: Int64
        public var totalAccounts: Int64
        public var unknownAccounts: Int64

        public init(applyingAccounts: Int64, configuredAccounts: Int64, excludedAccounts: Int64, includedAccounts: Int64, pendingReleases: Int64, totalAccounts: Int64, unknownAccounts: Int64) {
            self.applyingAccounts = applyingAccounts
            self.configuredAccounts = configuredAccounts
            self.excludedAccounts = excludedAccounts
            self.includedAccounts = includedAccounts
            self.pendingReleases = pendingReleases
            self.totalAccounts = totalAccounts
            self.unknownAccounts = unknownAccounts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesLocalPolicy: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var state: Cloudflare.OrganizationPoliciesLocalPolicy.State

        public init(enabled: Bool, id: String, state: Cloudflare.OrganizationPoliciesLocalPolicy.State) {
            self.enabled = enabled
            self.id = id
            self.state = state
        }
    }
}

extension Cloudflare.OrganizationPoliciesLocalPolicy.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabling": .disabling
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabling: "disabling"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesLocalPolicy {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabling
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingOriginAnalytics: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var changed: Bool?
        public var enabled: Bool?
        public var failureReason: String?
        public var healthy: Bool?
        public var ip: String?
        public var name: String?

        public init(address: String? = nil, changed: Bool? = nil, enabled: Bool? = nil, failureReason: String? = nil, healthy: Bool? = nil, ip: String? = nil, name: String? = nil) {
            self.address = address
            self.changed = changed
            self.enabled = enabled
            self.failureReason = failureReason
            self.healthy = healthy
            self.ip = ip
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsFeature: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsTenantUnitMembership: Hashable, Sendable, JSON.Coded {
        public var memberMetadata: JSON
        public var memberStatus: String
        public var memberTag: String

        public init(memberMetadata: JSON, memberStatus: String, memberTag: String) {
            self.memberMetadata = memberMetadata
            self.memberStatus = memberStatus
            self.memberTag = memberTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryLighthouseReport: Hashable, Sendable, JSON.Coded {
        public var cls: Double?
        @Named("deviceType")
        public var deviceType: Cloudflare.ObservatoryLighthouseReport.DeviceType?
        public var error: Cloudflare.ObservatoryLighthouseReport.Error?
        public var fcp: Double?
        @Named("jsonReportUrl")
        public var jsonReportUrl: String?
        public var lcp: Double?
        @Named("performanceScore")
        public var performanceScore: Double?
        public var si: Double?
        public var state: Cloudflare.ObservatoryLighthouseReport.State?
        public var tbt: Double?
        public var ttfb: Double?
        public var tti: Double?

        public init(
            cls: Double? = nil,
            deviceType: Cloudflare.ObservatoryLighthouseReport.DeviceType? = nil,
            error: Cloudflare.ObservatoryLighthouseReport.Error? = nil,
            fcp: Double? = nil,
            jsonReportUrl: String? = nil,
            lcp: Double? = nil,
            performanceScore: Double? = nil,
            si: Double? = nil,
            state: Cloudflare.ObservatoryLighthouseReport.State? = nil,
            tbt: Double? = nil,
            ttfb: Double? = nil,
            tti: Double? = nil
        ) {
            self.cls = cls
            self.deviceType = deviceType
            self.error = error
            self.fcp = fcp
            self.jsonReportUrl = jsonReportUrl
            self.lcp = lcp
            self.performanceScore = performanceScore
            self.si = si
            self.state = state
            self.tbt = tbt
            self.ttfb = ttfb
            self.tti = tti
        }
    }
}

extension Cloudflare.ObservatoryLighthouseReport.DeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DESKTOP": .desktop
            case "MOBILE": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desktop: "DESKTOP"
        case .mobile: "MOBILE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatoryLighthouseReport.Error.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_REACHABLE": .notReachable
            case "DNS_FAILURE": .dnsFailure
            case "NOT_HTML": .notHtml
            case "LIGHTHOUSE_TIMEOUT": .lighthouseTimeout
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReachable: "NOT_REACHABLE"
        case .dnsFailure: "DNS_FAILURE"
        case .notHtml: "NOT_HTML"
        case .lighthouseTimeout: "LIGHTHOUSE_TIMEOUT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatoryLighthouseReport.Error {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReachable
        case dnsFailure
        case notHtml
        case lighthouseTimeout
        case unknown
        case other(String)
    }
}

extension Cloudflare.ObservatoryLighthouseReport.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "COMPLETE": .complete
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatoryLighthouseReport {
    public enum DeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case other(String)
    }
}

extension Cloudflare.ObservatoryLighthouseReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Cloudflare.ObservatoryLighthouseReport.Error.Code?
        public var detail: String?
        @Named("finalDisplayedUrl")
        public var finalDisplayedUrl: String?

        public init(code: Cloudflare.ObservatoryLighthouseReport.Error.Code? = nil, detail: String? = nil, finalDisplayedUrl: String? = nil) {
            self.code = code
            self.detail = detail
            self.finalDisplayedUrl = finalDisplayedUrl
        }
    }
}

extension Cloudflare.ObservatoryLighthouseReport {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case complete
        case failed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationJobAssetCategory: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var type: String
        public var vendor: Cloudflare.PostureRemediationJobAssetCategory.Vendor

        public init(service: String, type: String, vendor: Cloudflare.PostureRemediationJobAssetCategory.Vendor) {
            self.service = service
            self.type = type
            self.vendor = vendor
        }
    }
}

extension Cloudflare.PostureRemediationJobAssetCategory.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS": .aws
            case "Anthropic": .anthropic
            case "Bitbucket": .bitbucket
            case "Box": .box
            case "Confluence": .confluence
            case "Dropbox": .dropbox
            case "GitHub": .gitHub
            case "Google Cloud Platform": .googleCloudPlatform
            case "Google Workspace": .googleWorkspace
            case "Jira": .jira
            case "Microsoft": .microsoft
            case "Microsoft Internal": .microsoftInternal
            case "OpenAI": .openAi
            case "Slack": .slack
            case "Salesforce": .salesforce
            case "ServiceNow": .serviceNow
            case "Zoom": .zoom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "AWS"
        case .anthropic: "Anthropic"
        case .bitbucket: "Bitbucket"
        case .box: "Box"
        case .confluence: "Confluence"
        case .dropbox: "Dropbox"
        case .gitHub: "GitHub"
        case .googleCloudPlatform: "Google Cloud Platform"
        case .googleWorkspace: "Google Workspace"
        case .jira: "Jira"
        case .microsoft: "Microsoft"
        case .microsoftInternal: "Microsoft Internal"
        case .openAi: "OpenAI"
        case .slack: "Slack"
        case .salesforce: "Salesforce"
        case .serviceNow: "ServiceNow"
        case .zoom: "Zoom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureRemediationJobAssetCategory {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case anthropic
        case bitbucket
        case box
        case confluence
        case dropbox
        case gitHub
        case googleCloudPlatform
        case googleWorkspace
        case jira
        case microsoft
        case microsoftInternal
        case openAi
        case slack
        case salesforce
        case serviceNow
        case zoom
        case other(String)
    }
}
