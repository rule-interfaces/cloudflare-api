public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
import Form_IETF_RFC_3986
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_4648
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_4648
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushInstantLogsJobResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushInstantLogsJobResponseCollection.Success
        public var result: [Cloudflare.LogpushInstantLogsJobResponseCollection.Result?]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.LogpushInstantLogsJobResponseCollection.Result?]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushInstantLogsJobResponseCollection.Success,
            result: [Cloudflare.LogpushInstantLogsJobResponseCollection.Result?]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushInstantLogsJobResponseCollection.Success {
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

extension Cloudflare.LogpushInstantLogsJobResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushInstantLogsJobResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fields: String?
        public var filter: String?
        public var sample: Int64?
        public var sessionId: String?

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, fields: String? = nil, filter: String? = nil, sample: Int64? = nil, sessionId: String? = nil) {
            self.destinationConf = destinationConf
            self.fields = fields
            self.filter = filter
            self.sample = sample
            self.sessionId = sessionId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushInstantLogsJobResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushInstantLogsJobResponseSingle.Success
        public var result: Cloudflare.LogpushInstantLogsJobResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushInstantLogsJobResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushInstantLogsJobResponseSingle.Success,
            result: Cloudflare.LogpushInstantLogsJobResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushInstantLogsJobResponseSingle.Success {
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

extension Cloudflare.LogpushInstantLogsJobResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushInstantLogsJobResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fields: String?
        public var filter: String?
        public var sample: Int64?
        public var sessionId: String?

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, fields: String? = nil, filter: String? = nil, sample: Int64? = nil, sessionId: String? = nil) {
            self.destinationConf = destinationConf
            self.fields = fields
            self.filter = filter
            self.sample = sample
            self.sessionId = sessionId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogcontrolRetentionFlagResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogcontrolRetentionFlagResponseSingle.Success
        public var result: Cloudflare.LogcontrolRetentionFlagResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogcontrolRetentionFlagResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogcontrolRetentionFlagResponseSingle.Success,
            result: Cloudflare.LogcontrolRetentionFlagResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogcontrolRetentionFlagResponseSingle.Success {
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

extension Cloudflare.LogcontrolRetentionFlagResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogcontrolRetentionFlagResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var flag: Bool?

        public init(flag: Bool? = nil) {
            self.flag = flag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationRuleCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.MonetizationResponseInfo]
        public var messages: [Cloudflare.MonetizationResponseInfo]
        public let success: Cloudflare.MonetizationMonetizationRuleCollectionResponse.Success
        public var result: Cloudflare.MonetizationMonetizationRuleCollection

        public init(errors: [Cloudflare.MonetizationResponseInfo], messages: [Cloudflare.MonetizationResponseInfo], result: Cloudflare.MonetizationMonetizationRuleCollection) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.MonetizationResponseInfo],
            messages: [Cloudflare.MonetizationResponseInfo],
            success: Cloudflare.MonetizationMonetizationRuleCollectionResponse.Success,
            result: Cloudflare.MonetizationMonetizationRuleCollection
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MonetizationMonetizationRuleCollectionResponse.Success {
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

extension Cloudflare.MonetizationMonetizationRuleCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlGetZoneCanBeEnabledResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlDaricZoneCanBeEnabled?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlDaricZoneCanBeEnabled? = nil,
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
    public struct PayPerCrawlGetConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlDaricConfig?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlDaricConfig? = nil,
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
    public struct PrecursorPrecursorConfigResponseBody: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.PrecursorPrecursorConfigResponseBody.Success
        public var result: Cloudflare.PrecursorPrecursorConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PrecursorPrecursorConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.PrecursorPrecursorConfigResponseBody.Success, result: Cloudflare.PrecursorPrecursorConfig?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PrecursorPrecursorConfigResponseBody.Success {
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

extension Cloudflare.PrecursorPrecursorConfigResponseBody {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NelConfigNelSettingResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.NelConfigApiMessage]
        public var messages: [Cloudflare.NelConfigApiMessage]
        public var result: Cloudflare.NelConfigNelSetting
        public var success: Bool

        public init(errors: [Cloudflare.NelConfigApiMessage], messages: [Cloudflare.NelConfigApiMessage], result: Cloudflare.NelConfigNelSetting, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryPageTestResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: [Cloudflare.ObservatoryPageTest]?
        public var resultInfo: Cloudflare.ObservatoryResultInfo?

        public init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            success: Bool,
            result: [Cloudflare.ObservatoryPageTest]? = nil,
            resultInfo: Cloudflare.ObservatoryResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryPageTestResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.ObservatoryPageTest?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.ObservatoryPageTest? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryPagesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: [Cloudflare.ObservatoryPagesResponseCollection.Result]?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: [Cloudflare.ObservatoryPagesResponseCollection.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ObservatoryPagesResponseCollection.Result.ScheduleFrequency {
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

extension Cloudflare.ObservatoryPagesResponseCollection.Result {
    public enum ScheduleFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case other(String)
    }
}

extension Cloudflare.ObservatoryPagesResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var region: Cloudflare.ObservatoryLabeledRegion?
        @Named("scheduleFrequency")
        public var scheduleFrequency: Cloudflare.ObservatoryPagesResponseCollection.Result.ScheduleFrequency?
        public var tests: [Cloudflare.ObservatoryPageTest]?
        public var url: String?

        public init(
            region: Cloudflare.ObservatoryLabeledRegion? = nil,
            scheduleFrequency: Cloudflare.ObservatoryPagesResponseCollection.Result.ScheduleFrequency? = nil,
            tests: [Cloudflare.ObservatoryPageTest]? = nil,
            url: String? = nil
        ) {
            self.region = region
            self.scheduleFrequency = scheduleFrequency
            self.tests = tests
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryCreateScheduleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.ObservatoryCreateScheduleResponse.Result?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.ObservatoryCreateScheduleResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ObservatoryCreateScheduleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var schedule: Cloudflare.ObservatorySchedule?
        public var test: Cloudflare.ObservatoryPageTest?

        public init(schedule: Cloudflare.ObservatorySchedule? = nil, test: Cloudflare.ObservatoryPageTest? = nil) {
            self.schedule = schedule
            self.test = test
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetRemediationJob: Hashable, Sendable, JSON.Coded {
        public var asset: Cloudflare.PostureRemediationJobAsset
        public var assetClass: String
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var integrationName: String
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var parameters: JSON
        public var remediationType: String
        public var remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Cloudflare.PostureAssetRemediationJob.Status
        public var triggeredByActor: Cloudflare.PostureAssetRemediationJob.TriggeredByActor
        public var triggeredById: String
        public var actionCompletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var failureReason: String?

        public init(
            asset: Cloudflare.PostureRemediationJobAsset,
            assetClass: String,
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationName: String,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            parameters: JSON,
            remediationType: String,
            remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Cloudflare.PostureAssetRemediationJob.Status,
            triggeredByActor: Cloudflare.PostureAssetRemediationJob.TriggeredByActor,
            triggeredById: String,
            actionCompletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil
        ) {
            self.asset = asset
            self.assetClass = assetClass
            self.assetId = assetId
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.integrationName = integrationName
            self.lastUpdatedAt = lastUpdatedAt
            self.parameters = parameters
            self.remediationType = remediationType
            self.remediationTypeId = remediationTypeId
            self.status = status
            self.triggeredByActor = triggeredByActor
            self.triggeredById = triggeredById
            self.actionCompletedAt = actionCompletedAt
            self.failureReason = failureReason
        }
    }
}

extension Cloudflare.PostureAssetRemediationJob.Status {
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

extension Cloudflare.PostureAssetRemediationJob.TriggeredByActor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "account_token": .accountToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .accountToken: "account_token"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureAssetRemediationJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case validating
        case other(String)
    }
}

extension Cloudflare.PostureAssetRemediationJob {
    public enum TriggeredByActor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case accountToken
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureContentAsset: Hashable, Sendable, JSON.Coded {
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var assetName: String
        public var dlpContexts: [Cloudflare.PostureDlpContext]
        public var dlpProfileCount: Int64
        public var dlpProfileIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var integration: Cloudflare.PostureIntegrationSummary
        public var latestAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            assetName: String,
            dlpContexts: [Cloudflare.PostureDlpContext],
            dlpProfileCount: Int64,
            dlpProfileIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            integration: Cloudflare.PostureIntegrationSummary,
            latestAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.assetId = assetId
            self.assetName = assetName
            self.dlpContexts = dlpContexts
            self.dlpProfileCount = dlpProfileCount
            self.dlpProfileIds = dlpProfileIds
            self.integration = integration
            self.latestAfflictionDate = latestAfflictionDate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFinding: Hashable, Sendable, JSON.Coded {
        public var activeCount: Int64
        public var archivedCount: Int64
        public var finding: Cloudflare.PostureFindingType
        public var id: IETF.RFC.`4648`.Base64.Bytes
        public var ignored: Bool
        public var instanceCount: Int64
        public var integration: Cloudflare.PostureIntegrationSummary
        public var latestAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var severityOverride: Cloudflare.PostureFindingSeverityOverride?

        @inline(never)
        public init(
            activeCount: Int64,
            archivedCount: Int64,
            finding: Cloudflare.PostureFindingType,
            id: IETF.RFC.`4648`.Base64.Bytes,
            ignored: Bool,
            instanceCount: Int64,
            integration: Cloudflare.PostureIntegrationSummary,
            latestAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            severityOverride: Cloudflare.PostureFindingSeverityOverride? = nil
        ) {
            self.activeCount = activeCount
            self.archivedCount = archivedCount
            self.finding = finding
            self.id = id
            self.ignored = ignored
            self.instanceCount = instanceCount
            self.integration = integration
            self.latestAfflictionDate = latestAfflictionDate
            self.severityOverride = severityOverride
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingInstance: Hashable, Sendable, JSON.Coded {
        public var afflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var asset: Cloudflare.PostureAsset
        public var dlpContexts: [Cloudflare.PostureDlpContext]
        public var remediations: [Cloudflare.PostureRemediationJobSummary]
        public var webhooks: [Cloudflare.PostureWebhookInvocationSummary]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isArchived: Bool?

        public init(
            afflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            asset: Cloudflare.PostureAsset,
            dlpContexts: [Cloudflare.PostureDlpContext],
            remediations: [Cloudflare.PostureRemediationJobSummary],
            webhooks: [Cloudflare.PostureWebhookInvocationSummary],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isArchived: Bool? = nil
        ) {
            self.afflictionDate = afflictionDate
            self.asset = asset
            self.dlpContexts = dlpContexts
            self.remediations = remediations
            self.webhooks = webhooks
            self.id = id
            self.isArchived = isArchived
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationJob: Hashable, Sendable, JSON.Coded {
        public var asset: Cloudflare.PostureRemediationJobAsset
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var findingId: String
        public var findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var findingTypeName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var integrationName: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var remediationType: String
        public var status: Cloudflare.PostureRemediationJob.Status
        public var triggeredByUser: String
        public var triggeredByActor: Cloudflare.PostureRemediationJob.TriggeredByActor?
        public var triggeredById: String?

        public init(
            asset: Cloudflare.PostureRemediationJobAsset,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            findingId: String,
            findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            findingTypeName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationName: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            remediationType: String,
            status: Cloudflare.PostureRemediationJob.Status,
            triggeredByUser: String,
            triggeredByActor: Cloudflare.PostureRemediationJob.TriggeredByActor? = nil,
            triggeredById: String? = nil
        ) {
            self.asset = asset
            self.createdAt = createdAt
            self.findingId = findingId
            self.findingInstanceId = findingInstanceId
            self.findingTypeId = findingTypeId
            self.findingTypeName = findingTypeName
            self.id = id
            self.integrationName = integrationName
            self.lastUpdated = lastUpdated
            self.remediationType = remediationType
            self.status = status
            self.triggeredByUser = triggeredByUser
            self.triggeredByActor = triggeredByActor
            self.triggeredById = triggeredById
        }
    }
}

extension Cloudflare.PostureRemediationJob.Status {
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

extension Cloudflare.PostureRemediationJob.TriggeredByActor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "account_token": .accountToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .accountToken: "account_token"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureRemediationJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case validating
        case other(String)
    }
}

extension Cloudflare.PostureRemediationJob {
    public enum TriggeredByActor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case accountToken
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct EmailSendingReputationProperties: Hashable, Sendable, JSON.Coded {
        public var activePolicy: Cloudflare.EmailReputationPolicy
        public var status: Cloudflare.EmailSendingReputationProperties.Status
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var graceStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statusSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            activePolicy: Cloudflare.EmailReputationPolicy,
            status: Cloudflare.EmailSendingReputationProperties.Status,
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            graceStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statusSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.activePolicy = activePolicy
            self.status = status
            self.evaluatedAt = evaluatedAt
            self.graceStartedAt = graceStartedAt
            self.statusSince = statusSince
        }
    }
}

extension Cloudflare.EmailSendingReputationProperties.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "healthy": .healthy
            case "warning": .warning
            case "at_risk": .atRisk
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthy: "healthy"
        case .warning: "warning"
        case .atRisk: "at_risk"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSendingReputationProperties {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case warning
        case atRisk
        case suspended
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldExtractorsExtractorResult: Hashable, Sendable, JSON.Coded {
        public var extractor: String
        public var rules: [Cloudflare.FieldExtractorsRuleOutput]

        public init(extractor: String, rules: [Cloudflare.FieldExtractorsRuleOutput]) {
            self.extractor = extractor
            self.rules = rules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallSchemasRule: Hashable, Sendable, JSON.Coded {
        public var allowedModes: [Cloudflare.FirewallSchemasRule.AllowedModes]
        public var configuration: Cloudflare.FirewallConfiguration
        public var id: String
        public var mode: Cloudflare.FirewallSchemasRule.Mode
        public var scope: Cloudflare.FirewallSchemasRule.Scope
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            allowedModes: [Cloudflare.FirewallSchemasRule.AllowedModes],
            configuration: Cloudflare.FirewallConfiguration,
            id: String,
            mode: Cloudflare.FirewallSchemasRule.Mode,
            scope: Cloudflare.FirewallSchemasRule.Scope,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil
        ) {
            self.allowedModes = allowedModes
            self.configuration = configuration
            self.id = id
            self.mode = mode
            self.scope = scope
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
            self.notes = notes
        }
    }
}

extension Cloudflare.FirewallSchemasRule.AllowedModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "whitelist": .whitelist
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .whitelist: "whitelist"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallSchemasRule.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "whitelist": .whitelist
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .whitelist: "whitelist"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallSchemasRule.Scope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallSchemasRule.Scope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension Cloudflare.FirewallSchemasRule {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare.FirewallSchemasRule {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare.FirewallSchemasRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: String?
        public var type: Cloudflare.FirewallSchemasRule.Scope.TypeValue?

        public init(email: String? = nil, id: String? = nil, type: Cloudflare.FirewallSchemasRule.Scope.TypeValue? = nil) {
            self.email = email
            self.id = id
            self.type = type
        }
    }
}
