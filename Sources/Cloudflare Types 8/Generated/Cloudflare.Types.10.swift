public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlZonesCanBeEnabledPayload: Hashable, Sendable, JSON.Coded {
        public var zones: [Cloudflare.PayPerCrawlDaricZoneCanBeEnabled]?

        public init(zones: [Cloudflare.PayPerCrawlDaricZoneCanBeEnabled]? = nil) {
            self.zones = zones
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUDeal: Hashable, Sendable, JSON.Coded {
        public var buyerId: String
        public var buyerName: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var labels: [String]
        public var prices: [Cloudflare.PayPerCrawlPPUAgreement]
        public var proposer: Cloudflare.PayPerCrawlPPUDeal.Proposer
        public var publisherId: String
        public var publisherName: String
        public var status: Cloudflare.PayPerCrawlPPUDeal.Status
        public var cfPercentageCut: Int64?
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nonBillableSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            buyerId: String,
            buyerName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            labels: [String],
            prices: [Cloudflare.PayPerCrawlPPUAgreement],
            proposer: Cloudflare.PayPerCrawlPPUDeal.Proposer,
            publisherId: String,
            publisherName: String,
            status: Cloudflare.PayPerCrawlPPUDeal.Status,
            cfPercentageCut: Int64? = nil,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nonBillableSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.buyerId = buyerId
            self.buyerName = buyerName
            self.createdAt = createdAt
            self.id = id
            self.labels = labels
            self.prices = prices
            self.proposer = proposer
            self.publisherId = publisherId
            self.publisherName = publisherName
            self.status = status
            self.cfPercentageCut = cfPercentageCut
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
            self.nonBillableSince = nonBillableSince
        }
    }
}

extension Cloudflare.PayPerCrawlPPUDeal.Proposer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buyer": .buyer
            case "publisher": .publisher
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyer: "buyer"
        case .publisher: "publisher"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUDeal.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_cf": .awaitingCf
            case "awaiting_pub": .awaitingPub
            case "accepted": .accepted
            case "rejected_cf": .rejectedCf
            case "rejected_pub": .rejectedPub
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingCf: "awaiting_cf"
        case .awaitingPub: "awaiting_pub"
        case .accepted: "accepted"
        case .rejectedCf: "rejected_cf"
        case .rejectedPub: "rejected_pub"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUDeal {
    public enum Proposer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyer
        case publisher
        case other(String)
    }
}

extension Cloudflare.PayPerCrawlPPUDeal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingCf
        case awaitingPub
        case accepted
        case rejectedCf
        case rejectedPub
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherBalance: Hashable, Sendable, JSON.Coded {
        public var accumulated: Cloudflare.PayPerCrawlPPUPublisherBalanceAccumulated
        public var incoming: Cloudflare.PayPerCrawlPPUPublisherBalanceAmount
        public var minimumPayoutUsdMicrocents: Int64
        public var nextPayoutAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var payouts: [Cloudflare.PayPerCrawlPPUPublisherBalancePayout]
        public var statements: [Cloudflare.PayPerCrawlPPUPublisherBalanceStatement]

        public init(
            accumulated: Cloudflare.PayPerCrawlPPUPublisherBalanceAccumulated,
            incoming: Cloudflare.PayPerCrawlPPUPublisherBalanceAmount,
            minimumPayoutUsdMicrocents: Int64,
            nextPayoutAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payouts: [Cloudflare.PayPerCrawlPPUPublisherBalancePayout],
            statements: [Cloudflare.PayPerCrawlPPUPublisherBalanceStatement]
        ) {
            self.accumulated = accumulated
            self.incoming = incoming
            self.minimumPayoutUsdMicrocents = minimumPayoutUsdMicrocents
            self.nextPayoutAt = nextPayoutAt
            self.payouts = payouts
            self.statements = statements
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUPublisherConfiguration: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var domains: [String]
        public var enabled: Bool
        public var id: String
        public var labels: [String]
        public var suggestedPrices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]
        public var description: String?

        public init(
            displayName: String,
            domains: [String],
            enabled: Bool,
            id: String,
            labels: [String],
            suggestedPrices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice],
            description: String? = nil
        ) {
            self.displayName = displayName
            self.domains = domains
            self.enabled = enabled
            self.id = id
            self.labels = labels
            self.suggestedPrices = suggestedPrices
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherSuggestedPricing: Hashable, Sendable, JSON.Coded {
        public var prices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]

        public init(prices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]) {
            self.prices = prices
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUCatalogPublisher: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        public var labels: [String]
        public var publisherId: String
        public var publisherName: String
        public var suggestedPrices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]
        public var description: String?

        public init(domains: [String], labels: [String], publisherId: String, publisherName: String, suggestedPrices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice], description: String? = nil) {
            self.domains = domains
            self.labels = labels
            self.publisherId = publisherId
            self.publisherName = publisherName
            self.suggestedPrices = suggestedPrices
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqWorkerConsumerResponse: Hashable, Sendable, JSON.Coded {
        public var consumerId: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deadLetterQueue: String?
        public var queueName: String?
        public var scriptName: String?
        public var settings: Cloudflare.Settings2?
        public var type: String?

        public init(
            consumerId: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deadLetterQueue: String? = nil,
            queueName: String? = nil,
            scriptName: String? = nil,
            settings: Cloudflare.Settings2? = nil,
            type: String? = nil
        ) {
            self.consumerId = consumerId
            self.createdOn = createdOn
            self.deadLetterQueue = deadLetterQueue
            self.queueName = queueName
            self.scriptName = scriptName
            self.settings = settings
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqHttpConsumerResponse: Hashable, Sendable, JSON.Coded {
        public var consumerId: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deadLetterQueue: String?
        public var queueName: String?
        public var settings: Cloudflare.Settings?
        public var type: String?

        public init(
            consumerId: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deadLetterQueue: String? = nil,
            queueName: String? = nil,
            settings: Cloudflare.Settings? = nil,
            type: String? = nil
        ) {
            self.consumerId = consumerId
            self.createdOn = createdOn
            self.deadLetterQueue = deadLetterQueue
            self.queueName = queueName
            self.settings = settings
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqWorkerConsumerRequest: Hashable, Sendable, JSON.Coded {
        public var scriptName: String
        public let type: Cloudflare.MqWorkerConsumerRequest.TypeValue
        public var deadLetterQueue: String?
        public var settings: Cloudflare.Settings2?

        public init(scriptName: String, deadLetterQueue: String? = nil, settings: Cloudflare.Settings2? = nil) {
            self.scriptName = scriptName
            self.deadLetterQueue = deadLetterQueue
            self.settings = settings
            self.type = .worker
        }

        private init(scriptName: String, type: Cloudflare.MqWorkerConsumerRequest.TypeValue, deadLetterQueue: String?, settings: Cloudflare.Settings2?) {
            self.scriptName = scriptName
            self.type = type
            self.deadLetterQueue = deadLetterQueue
            self.settings = settings
        }
    }
}

extension Cloudflare.MqWorkerConsumerRequest.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.MqWorkerConsumerRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqHttpConsumerRequest: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.MqHttpConsumerRequest.TypeValue
        public var deadLetterQueue: String?
        public var settings: Cloudflare.Settings?

        public init(deadLetterQueue: String? = nil, settings: Cloudflare.Settings? = nil) {
            self.deadLetterQueue = deadLetterQueue
            self.settings = settings
            self.type = .httpPull
        }

        private init(type: Cloudflare.MqHttpConsumerRequest.TypeValue, deadLetterQueue: String?, settings: Cloudflare.Settings?) {
            self.type = type
            self.deadLetterQueue = deadLetterQueue
            self.settings = settings
        }
    }
}

extension Cloudflare.MqHttpConsumerRequest.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.MqHttpConsumerRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpPull = "http_pull"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LifecycleStorageTransition: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.R2LifecycleStorageTransition.Condition
        @Named("storageClass")
        public let storageClass: Cloudflare.R2LifecycleStorageTransition.StorageClass

        public init(condition: Cloudflare.R2LifecycleStorageTransition.Condition) {
            self.condition = condition
            self.storageClass = .infrequentAccess
        }

        private init(condition: Cloudflare.R2LifecycleStorageTransition.Condition, storageClass: Cloudflare.R2LifecycleStorageTransition.StorageClass) {
            self.condition = condition
            self.storageClass = storageClass
        }
    }
}

extension Cloudflare.R2LifecycleStorageTransition.Condition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("Age") { return .r2LifecycleAgeCondition(try Cloudflare.R2LifecycleAgeCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Date") { return .r2LifecycleDateCondition(try Cloudflare.R2LifecycleDateCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .r2LifecycleAgeCondition(let value): try Cloudflare.R2LifecycleAgeCondition.coder.json(value)
                case .r2LifecycleDateCondition(let value): try Cloudflare.R2LifecycleDateCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.R2LifecycleStorageTransition.StorageClass {
    public var description: String { rawValue }
}

extension Cloudflare.R2LifecycleStorageTransition {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case r2LifecycleAgeCondition(Cloudflare.R2LifecycleAgeCondition)
        indirect case r2LifecycleDateCondition(Cloudflare.R2LifecycleDateCondition)
        case other(JSON)
    }
}

extension Cloudflare.R2LifecycleStorageTransition {
    public enum StorageClass: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case infrequentAccess = "InfrequentAccess"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2ClassBasedMetrics: Hashable, Sendable, JSON.Coded {
        public var published: Cloudflare.R2ObjectSizeMetrics?
        public var uploaded: Cloudflare.R2ObjectSizeMetrics?

        public init(published: Cloudflare.R2ObjectSizeMetrics? = nil, uploaded: Cloudflare.R2ObjectSizeMetrics? = nil) {
            self.published = published
            self.uploaded = uploaded
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxMessages2: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var source: Cloudflare.Source4?

        public init(code: Int64, message: String, source: Cloudflare.Source4? = nil) {
            self.code = code
            self.message = message
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxDomainCheckResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var registrable: Bool
        public var pricing: Cloudflare.RegistrarSandboxPricingRegistration?
        public var reason: Cloudflare.RegistrarSandboxDomainCheckResult.Reason?
        public var tier: Cloudflare.RegistrarSandboxDomainCheckResult.Tier?

        public init(
            name: String,
            registrable: Bool,
            pricing: Cloudflare.RegistrarSandboxPricingRegistration? = nil,
            reason: Cloudflare.RegistrarSandboxDomainCheckResult.Reason? = nil,
            tier: Cloudflare.RegistrarSandboxDomainCheckResult.Tier? = nil
        ) {
            self.name = name
            self.registrable = registrable
            self.pricing = pricing
            self.reason = reason
            self.tier = tier
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainCheckResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extension_not_supported_via_api": .extensionNotSupportedViaApi
            case "extension_not_supported": .extensionNotSupported
            case "extension_disallows_registration": .extensionDisallowsRegistration
            case "domain_premium": .domainPremium
            case "domain_unavailable": .domainUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extensionNotSupportedViaApi: "extension_not_supported_via_api"
        case .extensionNotSupported: "extension_not_supported"
        case .extensionDisallowsRegistration: "extension_disallows_registration"
        case .domainPremium: "domain_premium"
        case .domainUnavailable: "domain_unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainCheckResult.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "premium": .premium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .premium: "premium"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainCheckResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extensionNotSupportedViaApi
        case extensionNotSupported
        case extensionDisallowsRegistration
        case domainPremium
        case domainUnavailable
        case other(String)
    }
}

extension Cloudflare.RegistrarSandboxDomainCheckResult {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case premium
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxDomainSearchResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var registrable: Bool
        public var pricing: Cloudflare.RegistrarSandboxPricingRegistration?
        public var reason: Cloudflare.RegistrarSandboxDomainSearchResult.Reason?
        public var tier: Cloudflare.RegistrarSandboxDomainSearchResult.Tier?

        public init(
            name: String,
            registrable: Bool,
            pricing: Cloudflare.RegistrarSandboxPricingRegistration? = nil,
            reason: Cloudflare.RegistrarSandboxDomainSearchResult.Reason? = nil,
            tier: Cloudflare.RegistrarSandboxDomainSearchResult.Tier? = nil
        ) {
            self.name = name
            self.registrable = registrable
            self.pricing = pricing
            self.reason = reason
            self.tier = tier
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainSearchResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extension_not_supported_via_api": .extensionNotSupportedViaApi
            case "extension_not_supported": .extensionNotSupported
            case "extension_disallows_registration": .extensionDisallowsRegistration
            case "domain_premium": .domainPremium
            case "domain_unavailable": .domainUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extensionNotSupportedViaApi: "extension_not_supported_via_api"
        case .extensionNotSupported: "extension_not_supported"
        case .extensionDisallowsRegistration: "extension_disallows_registration"
        case .domainPremium: "domain_premium"
        case .domainUnavailable: "domain_unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainSearchResult.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "premium": .premium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .premium: "premium"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainSearchResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extensionNotSupportedViaApi
        case extensionNotSupported
        case extensionDisallowsRegistration
        case domainPremium
        case domainUnavailable
        case other(String)
    }
}

extension Cloudflare.RegistrarSandboxDomainSearchResult {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case premium
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxExtensionItem: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.Metadata2
        public var registrationSchema: JSON
        public var transferSchema: JSON

        public init(metadata: Cloudflare.Metadata2, registrationSchema: JSON, transferSchema: JSON) {
            self.metadata = metadata
            self.registrationSchema = registrationSchema
            self.transferSchema = transferSchema
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxWorkflowStatus: Hashable, Sendable, JSON.Coded {
        public var completed: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var links: Cloudflare.RegistrarSandboxWorkflowLinks
        public var state: Cloudflare.RegistrarSandboxWorkflowStatus.State
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: JSON?
        public var error: Cloudflare.RegistrarSandboxWorkflowError?

        public init(
            completed: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            links: Cloudflare.RegistrarSandboxWorkflowLinks,
            state: Cloudflare.RegistrarSandboxWorkflowStatus.State,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: JSON? = nil,
            error: Cloudflare.RegistrarSandboxWorkflowError? = nil
        ) {
            self.completed = completed
            self.createdAt = createdAt
            self.links = links
            self.state = state
            self.updatedAt = updatedAt
            self.context = context
            self.error = error
        }
    }
}

extension Cloudflare.RegistrarSandboxWorkflowStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "action_required": .actionRequired
            case "blocked": .blocked
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .actionRequired: "action_required"
        case .blocked: "blocked"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxWorkflowStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case actionRequired
        case blocked
        case succeeded
        case failed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactPostalInfo: Hashable, Sendable, JSON.Coded {
        public var address: Cloudflare.RegistrarSandboxRegistrationContactAddress
        public var name: String
        public var organization: String?

        public init(address: Cloudflare.RegistrarSandboxRegistrationContactAddress, name: String, organization: String? = nil) {
            self.address = address
            self.name = name
            self.organization = organization
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarDomainCheckResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var registrable: Bool
        public var pricing: Cloudflare.RegistrarPricingRegistration?
        public var reason: Cloudflare.RegistrarDomainCheckResult.Reason?
        public var tier: Cloudflare.RegistrarDomainCheckResult.Tier?

        public init(
            name: String,
            registrable: Bool,
            pricing: Cloudflare.RegistrarPricingRegistration? = nil,
            reason: Cloudflare.RegistrarDomainCheckResult.Reason? = nil,
            tier: Cloudflare.RegistrarDomainCheckResult.Tier? = nil
        ) {
            self.name = name
            self.registrable = registrable
            self.pricing = pricing
            self.reason = reason
            self.tier = tier
        }
    }
}

extension Cloudflare.RegistrarDomainCheckResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extension_not_supported_via_api": .extensionNotSupportedViaApi
            case "extension_not_supported": .extensionNotSupported
            case "extension_disallows_registration": .extensionDisallowsRegistration
            case "domain_premium": .domainPremium
            case "domain_unavailable": .domainUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extensionNotSupportedViaApi: "extension_not_supported_via_api"
        case .extensionNotSupported: "extension_not_supported"
        case .extensionDisallowsRegistration: "extension_disallows_registration"
        case .domainPremium: "domain_premium"
        case .domainUnavailable: "domain_unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarDomainCheckResult.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "premium": .premium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .premium: "premium"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarDomainCheckResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extensionNotSupportedViaApi
        case extensionNotSupported
        case extensionDisallowsRegistration
        case domainPremium
        case domainUnavailable
        case other(String)
    }
}

extension Cloudflare.RegistrarDomainCheckResult {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case premium
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarDomainSearchResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var registrable: Bool
        public var pricing: Cloudflare.RegistrarPricingRegistration?
        public var reason: Cloudflare.RegistrarDomainSearchResult.Reason?
        public var tier: Cloudflare.RegistrarDomainSearchResult.Tier?

        public init(
            name: String,
            registrable: Bool,
            pricing: Cloudflare.RegistrarPricingRegistration? = nil,
            reason: Cloudflare.RegistrarDomainSearchResult.Reason? = nil,
            tier: Cloudflare.RegistrarDomainSearchResult.Tier? = nil
        ) {
            self.name = name
            self.registrable = registrable
            self.pricing = pricing
            self.reason = reason
            self.tier = tier
        }
    }
}

extension Cloudflare.RegistrarDomainSearchResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extension_not_supported_via_api": .extensionNotSupportedViaApi
            case "extension_not_supported": .extensionNotSupported
            case "extension_disallows_registration": .extensionDisallowsRegistration
            case "domain_premium": .domainPremium
            case "domain_unavailable": .domainUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extensionNotSupportedViaApi: "extension_not_supported_via_api"
        case .extensionNotSupported: "extension_not_supported"
        case .extensionDisallowsRegistration: "extension_disallows_registration"
        case .domainPremium: "domain_premium"
        case .domainUnavailable: "domain_unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarDomainSearchResult.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "premium": .premium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .premium: "premium"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarDomainSearchResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extensionNotSupportedViaApi
        case extensionNotSupported
        case extensionDisallowsRegistration
        case domainPremium
        case domainUnavailable
        case other(String)
    }
}

extension Cloudflare.RegistrarDomainSearchResult {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case premium
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarDomainTransferCheckResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var reasons: [Cloudflare.Reasons]
        public var transferable: Bool
        public var pricing: Cloudflare.RegistrarPricingTransfer?

        public init(name: String, reasons: [Cloudflare.Reasons], transferable: Bool, pricing: Cloudflare.RegistrarPricingTransfer? = nil) {
            self.name = name
            self.reasons = reasons
            self.transferable = transferable
            self.pricing = pricing
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarExtensionItem: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.Metadata2
        public var registrationSchema: JSON
        public var transferSchema: JSON

        public init(metadata: Cloudflare.Metadata2, registrationSchema: JSON, transferSchema: JSON) {
            self.metadata = metadata
            self.registrationSchema = registrationSchema
            self.transferSchema = transferSchema
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarWorkflowStatus: Hashable, Sendable, JSON.Coded {
        public var completed: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var links: Cloudflare.RegistrarWorkflowLinks
        public var state: Cloudflare.RegistrarWorkflowStatus.State
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: JSON?
        public var error: Cloudflare.RegistrarWorkflowError?

        public init(
            completed: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            links: Cloudflare.RegistrarWorkflowLinks,
            state: Cloudflare.RegistrarWorkflowStatus.State,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: JSON? = nil,
            error: Cloudflare.RegistrarWorkflowError? = nil
        ) {
            self.completed = completed
            self.createdAt = createdAt
            self.links = links
            self.state = state
            self.updatedAt = updatedAt
            self.context = context
            self.error = error
        }
    }
}

extension Cloudflare.RegistrarWorkflowStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "action_required": .actionRequired
            case "blocked": .blocked
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .actionRequired: "action_required"
        case .blocked: "blocked"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarWorkflowStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case actionRequired
        case blocked
        case succeeded
        case failed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactPostalInfo: Hashable, Sendable, JSON.Coded {
        public var address: Cloudflare.RegistrarRegistrationContactAddress
        public var name: String
        public var organization: String?

        public init(address: Cloudflare.RegistrarRegistrationContactAddress, name: String, organization: String? = nil) {
            self.address = address
            self.name = name
            self.organization = organization
        }
    }
}
