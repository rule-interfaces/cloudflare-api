public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAclsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicAcl]
        public let success: Cloudflare.MagicAclsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicAcl]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicAcl], success: Cloudflare.MagicAclsCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAclsCollectionResponse.Success {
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

extension Cloudflare.MagicAclsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAclSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicAcl
        public let success: Cloudflare.MagicAclSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAcl) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAcl, success: Cloudflare.MagicAclSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAclSingleResponse.Success {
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

extension Cloudflare.MagicAclSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAclModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicAcl
        public let success: Cloudflare.MagicAclModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAcl) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAcl, success: Cloudflare.MagicAclModifiedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAclModifiedResponse.Success {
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

extension Cloudflare.MagicAclModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAclDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicAcl
        public let success: Cloudflare.MagicAclDeletedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAcl) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAcl, success: Cloudflare.MagicAclDeletedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAclDeletedResponse.Success {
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

extension Cloudflare.MagicAclDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse.Success
        public var result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse.Success,
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryRepositoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse.Success
        public var result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryDetail
        public var resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryDetail,
            resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse.Success,
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryDetail,
            resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqRelayCreateResponse: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.MoqRelayConfig
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var issuers: [Cloudflare.MoqCloudflareJwtIssuer]
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var uid: String

        public init(
            config: Cloudflare.MoqRelayConfig,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            issuers: [Cloudflare.MoqCloudflareJwtIssuer],
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            uid: String
        ) {
            self.config = config
            self.created = created
            self.issuers = issuers
            self.modified = modified
            self.name = name
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqRelay: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.MoqRelayConfig
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var uid: String
        public var status: String?

        public init(
            config: Cloudflare.MoqRelayConfig,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            uid: String,
            status: String? = nil
        ) {
            self.config = config
            self.created = created
            self.modified = modified
            self.name = name
            self.uid = uid
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityConfigDatasetsGetReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.Datasets
        public let success: Cloudflare.ObservabilityConfigDatasetsGetReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.Datasets) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.Datasets, success: Cloudflare.ObservabilityConfigDatasetsGetReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ObservabilityConfigDatasetsGetReply.Success {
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

extension Cloudflare.ObservabilityConfigDatasetsGetReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedSetupFlowList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneSetupFlow]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneSetupFlow], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedOAuthUserGrantList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneOAuthUserGrant]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneOAuthUserGrant], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneOAuthAppDetailResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneOAuthAppDetail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneOAuthAppDetail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorUsageStatsResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlPPUOperatorUsageStats
        public var success: Bool
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?

        public init(result: Cloudflare.PayPerCrawlPPUOperatorUsageStats, success: Bool, resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil) {
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUDealsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlPPUDeals?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlPPUDeals? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlEnabledPublishersResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlEnabledPublishersResult
        public var success: Bool
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?

        public init(result: Cloudflare.PayPerCrawlEnabledPublishersResult, success: Bool, resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil) {
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherUsageStatsResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlPPUPublisherUsageStats
        public var success: Bool
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?

        public init(result: Cloudflare.PayPerCrawlPPUPublisherUsageStats, success: Bool, resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil) {
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CloudflarePipelinesSink
        public var success: Bool

        public init(result: Cloudflare.CloudflarePipelinesSink, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostV4AccountsByAccountIdPipelinesV1StreamsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result41
        public var success: Bool

        public init(result: Cloudflare.Result41, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostV4AccountsByAccountIdPipelinesDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline
        public var success: Bool

        public init(result: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqQueue: Hashable, Sendable, JSON.Coded {
        public var consumers: [Cloudflare.MqConsumerResponse]?
        public var consumersTotalCount: Int64?
        public var createdOn: String?
        public var jurisdiction: Cloudflare.MqQueue.Jurisdiction?
        public var modifiedOn: String?
        public var producers: [Cloudflare.MqProducer]?
        public var producersTotalCount: Int64?
        public var queueId: String?
        public var queueName: String?
        public var settings: Cloudflare.MqQueue.Settings?

        public init(
            consumers: [Cloudflare.MqConsumerResponse]? = nil,
            consumersTotalCount: Int64? = nil,
            createdOn: String? = nil,
            jurisdiction: Cloudflare.MqQueue.Jurisdiction? = nil,
            modifiedOn: String? = nil,
            producers: [Cloudflare.MqProducer]? = nil,
            producersTotalCount: Int64? = nil,
            queueId: String? = nil,
            queueName: String? = nil,
            settings: Cloudflare.MqQueue.Settings? = nil
        ) {
            self.consumers = consumers
            self.consumersTotalCount = consumersTotalCount
            self.createdOn = createdOn
            self.jurisdiction = jurisdiction
            self.modifiedOn = modifiedOn
            self.producers = producers
            self.producersTotalCount = producersTotalCount
            self.queueId = queueId
            self.queueName = queueName
            self.settings = settings
        }
    }
}

extension Cloudflare.MqQueue.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MqQueue {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension Cloudflare.MqQueue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var deliveryDelay: Int64?
        public var deliveryPaused: Bool?
        public var messageRetentionPeriod: Int64?

        public init(deliveryDelay: Int64? = nil, deliveryPaused: Bool? = nil, messageRetentionPeriod: Int64? = nil) {
            self.deliveryDelay = deliveryDelay
            self.deliveryPaused = deliveryPaused
            self.messageRetentionPeriod = messageRetentionPeriod
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LifecycleConfig: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.R2LifecycleRule]?

        public init(rules: [Cloudflare.R2LifecycleRule]? = nil) {
            self.rules = rules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsReportsListResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ReportsReportsListResponse.Success
        public var errors: [Cloudflare.ReportsError]?
        public var messages: [Cloudflare.ReportsMessage]?
        public var result: [Cloudflare.ReportsReportsListResponse.Result]?

        public init(errors: [Cloudflare.ReportsError]? = nil, messages: [Cloudflare.ReportsMessage]? = nil, result: [Cloudflare.ReportsReportsListResponse.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ReportsReportsListResponse.Success,
            errors: [Cloudflare.ReportsError]?,
            messages: [Cloudflare.ReportsMessage]?,
            result: [Cloudflare.ReportsReportsListResponse.Result]?
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare.ReportsReportsListResponse.Result.Reason {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unspecified")].contains(json) { return .unspecified(try String.coder.parse(json: json)) }
                if json.isString && [.string("invalid_entitlements")].contains(json) { return .invalidEntitlements(try String.coder.parse(json: json)) }
                if json.isString && [.string("policy_disabled")].contains(json) { return .policyDisabled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unspecified(let value): try String.coder.json(value)
                case .invalidEntitlements(let value): try String.coder.json(value)
                case .policyDisabled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ReportsReportsListResponse.Result.ReportStatus {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unspecified")].contains(json) { return .unspecified(try String.coder.parse(json: json)) }
                if json.isString && [.string("scheduled")].contains(json) { return .scheduled(try String.coder.parse(json: json)) }
                if json.isString && [.string("generating")].contains(json) { return .generating(try String.coder.parse(json: json)) }
                if json.isString && [.string("finished")].contains(json) { return .finished(try String.coder.parse(json: json)) }
                if json.isString && [.string("cancelled")].contains(json) { return .cancelled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unspecified(let value): try String.coder.json(value)
                case .scheduled(let value): try String.coder.json(value)
                case .generating(let value): try String.coder.json(value)
                case .finished(let value): try String.coder.json(value)
                case .cancelled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ReportsReportsListResponse.Result {
    public enum Reason: Hashable, Sendable, JSON.Coded {
        indirect case unspecified(String)
        indirect case invalidEntitlements(String)
        indirect case policyDisabled(String)
        case other(JSON)
    }
}

extension Cloudflare.ReportsReportsListResponse.Result {
    public enum ReportStatus: Hashable, Sendable, JSON.Coded {
        indirect case unspecified(String)
        indirect case scheduled(String)
        indirect case generating(String)
        indirect case finished(String)
        indirect case cancelled(String)
        case other(JSON)
    }
}

extension Cloudflare.ReportsReportsListResponse.Success {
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

extension Cloudflare.ReportsReportsListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var generationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyVersion: Int64
        public var reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var reportStatus: Cloudflare.ReportsReportsListResponse.Result.ReportStatus
        public var generatedOn: String?
        public var reason: Cloudflare.ReportsReportsListResponse.Result.Reason?
        public var reportSettings: Cloudflare.ReportSettings?
        public var scheduledFor: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scheduledOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            generationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyVersion: Int64,
            reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            reportStatus: Cloudflare.ReportsReportsListResponse.Result.ReportStatus,
            generatedOn: String? = nil,
            reason: Cloudflare.ReportsReportsListResponse.Result.Reason? = nil,
            reportSettings: Cloudflare.ReportSettings? = nil,
            scheduledFor: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.generationId = generationId
            self.policyId = policyId
            self.policyVersion = policyVersion
            self.reportId = reportId
            self.reportStatus = reportStatus
            self.generatedOn = generatedOn
            self.reason = reason
            self.reportSettings = reportSettings
            self.scheduledFor = scheduledFor
            self.scheduledOn = scheduledOn
        }
    }
}

extension Cloudflare.ReportsReportsListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
