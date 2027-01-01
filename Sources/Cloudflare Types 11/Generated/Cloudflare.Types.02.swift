public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyResponse: Hashable, Sendable, JSON.Coded {
        public var actions: Cloudflare.PosturePolicyActionsResponse
        public var appliesToAllIntegrations: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var displayName: String
        public var enabled: Bool
        public var findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastTriggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            actions: Cloudflare.PosturePolicyActionsResponse,
            appliesToAllIntegrations: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            displayName: String,
            enabled: Bool,
            findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastTriggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.actions = actions
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.createdAt = createdAt
            self.description = description
            self.displayName = displayName
            self.enabled = enabled
            self.findingTypeId = findingTypeId
            self.id = id
            self.integrationIds = integrationIds
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.lastTriggeredAt = lastTriggeredAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyLogResponse: Hashable, Sendable, JSON.Coded {
        public var actions: Cloudflare.PosturePolicyLogActionsResponse
        public var policy: Cloudflare.PosturePolicyLogPolicyResponse
        public var timestamp: String
        public var trigger: Cloudflare.PosturePolicyLogTriggerResponse

        public init(actions: Cloudflare.PosturePolicyLogActionsResponse, policy: Cloudflare.PosturePolicyLogPolicyResponse, timestamp: String, trigger: Cloudflare.PosturePolicyLogTriggerResponse) {
            self.actions = actions
            self.policy = policy
            self.timestamp = timestamp
            self.trigger = trigger
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureCreateWebhookJobsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureCreateWebhookJobsResponse.Errors]
        public var messages: [Cloudflare.PostureCreateWebhookJobsResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureCreateWebhookJobsResponse.Result

        public init(
            errors: [Cloudflare.PostureCreateWebhookJobsResponse.Errors],
            messages: [Cloudflare.PostureCreateWebhookJobsResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureCreateWebhookJobsResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureCreateWebhookJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureCreateWebhookJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureCreateWebhookJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var created: [Cloudflare.PostureWebhookJob]
        public var failed: [Cloudflare.PostureWebhookJobFailure]

        public init(created: [Cloudflare.PostureWebhookJob], failed: [Cloudflare.PostureWebhookJobFailure]) {
            self.created = created
            self.failed = failed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitEndpointHealthCheckResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.MagicTransitEndpointHealthCheckResponseCollection.Success
        public var result: [Cloudflare.MagicTransitEndpointHealthCheckResponse]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.MagicTransitEndpointHealthCheckResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.MagicTransitEndpointHealthCheckResponseCollection.Success,
            result: [Cloudflare.MagicTransitEndpointHealthCheckResponse]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MagicTransitEndpointHealthCheckResponseCollection.Success {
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

extension Cloudflare.MagicTransitEndpointHealthCheckResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitEndpointHealthCheckResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.Success
        public var result: Cloudflare.MagicTransitEndpointHealthCheckResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.MagicTransitEndpointHealthCheckResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.Success,
            result: Cloudflare.MagicTransitEndpointHealthCheckResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MagicTransitEndpointHealthCheckResponseSingle.Success {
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

extension Cloudflare.MagicTransitEndpointHealthCheckResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.MagicTransitApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.MagicTransitApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.MagicTransitApiResponseCommon.Success {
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

extension Cloudflare.MagicTransitApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityBulkActionMessageDetail: Hashable, Sendable, JSON.Coded {
        public var actionParams: Cloudflare.EmailSecurityBulkMessageActionParams
        public var actionType: Cloudflare.EmailSecurityBulkActionMessageDetail.ActionType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var postfixId: String
        public var retryCount: Int64
        public var status: Cloudflare.EmailSecurityBulkActionMessageDetail.Status
        public var alertId: String?
        public var emailMessageId: String?
        public var message: Cloudflare.EmailSecurityMessageDetails?
        public var processedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var retryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statusMessage: String?

        @inline(never)
        public init(
            actionParams: Cloudflare.EmailSecurityBulkMessageActionParams,
            actionType: Cloudflare.EmailSecurityBulkActionMessageDetail.ActionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            postfixId: String,
            retryCount: Int64,
            status: Cloudflare.EmailSecurityBulkActionMessageDetail.Status,
            alertId: String? = nil,
            emailMessageId: String? = nil,
            message: Cloudflare.EmailSecurityMessageDetails? = nil,
            processedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            retryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statusMessage: String? = nil
        ) {
            self.actionParams = actionParams
            self.actionType = actionType
            self.createdAt = createdAt
            self.messageId = messageId
            self.postfixId = postfixId
            self.retryCount = retryCount
            self.status = status
            self.alertId = alertId
            self.emailMessageId = emailMessageId
            self.message = message
            self.processedAt = processedAt
            self.retryAfter = retryAfter
            self.statusMessage = statusMessage
        }
    }
}

extension Cloudflare.EmailSecurityBulkActionMessageDetail.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOVE": .move
            case "RELEASE": .release
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .move: "MOVE"
        case .release: "RELEASE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkActionMessageDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "SKIPPED": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .skipped: "SKIPPED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkActionMessageDetail {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case move
        case release
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkActionMessageDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case cancelled
        case skipped
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMessageTrace: Hashable, Sendable, JSON.Coded {
        public var inbound: Cloudflare.Inbound
        public var outbound: Cloudflare.Inbound

        public init(inbound: Cloudflare.Inbound, outbound: Cloudflare.Inbound) {
            self.inbound = inbound
            self.outbound = outbound
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDestinationAddressesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailDestinationAddressesResponseCollection.Success
        public var resultInfo: Cloudflare.EmailDestinationAddressesResponseCollection.ResultInfo?
        public var result: [Cloudflare.EmailAddresses]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.EmailDestinationAddressesResponseCollection.ResultInfo? = nil,
            result: [Cloudflare.EmailAddresses]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailDestinationAddressesResponseCollection.Success,
            resultInfo: Cloudflare.EmailDestinationAddressesResponseCollection.ResultInfo?,
            result: [Cloudflare.EmailAddresses]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.EmailDestinationAddressesResponseCollection.Success {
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

extension Cloudflare.EmailDestinationAddressesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.EmailDestinationAddressesResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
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
    public struct EmailDestinationAddressResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailDestinationAddressResponseSingle.Success
        public var result: Cloudflare.EmailAddresses?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailAddresses? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailDestinationAddressResponseSingle.Success, result: Cloudflare.EmailAddresses?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailDestinationAddressResponseSingle.Success {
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

extension Cloudflare.EmailDestinationAddressResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanCatchAllEntry: Hashable, Sendable, JSON.Coded {
        public var rule: Cloudflare.EmailAccountRulesPlanCatchAllRule
        public var target: String

        public init(rule: Cloudflare.EmailAccountRulesPlanCatchAllRule, target: String) {
            self.rule = rule
            self.target = target
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailAccountRulesResponseCollection.Success
        public var resultInfo: Cloudflare.EmailAccountRulesResponseCollection.ResultInfo?
        public var result: [Cloudflare.EmailAccountRule]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.EmailAccountRulesResponseCollection.ResultInfo? = nil,
            result: [Cloudflare.EmailAccountRule]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailAccountRulesResponseCollection.Success,
            resultInfo: Cloudflare.EmailAccountRulesResponseCollection.ResultInfo?,
            result: [Cloudflare.EmailAccountRule]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.EmailAccountRulesResponseCollection.Success {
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

extension Cloudflare.EmailAccountRulesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.EmailAccountRulesResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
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
    public struct EmailSendingLimitsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingLimitsResponseSingle.Success
        public var result: Cloudflare.EmailSendingLimitsProperties?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSendingLimitsProperties? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailSendingLimitsResponseSingle.Success, result: Cloudflare.EmailSendingLimitsProperties?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingLimitsResponseSingle.Success {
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

extension Cloudflare.EmailSendingLimitsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPublicGetSendingSuppressionReply: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: Cloudflare.Result37
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.Result37, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsEntitlementsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.EntitlementsApiError]
        public var messages: [Cloudflare.EntitlementsApiMessage]
        public var result: [Cloudflare.EntitlementsEntitlement]
        public var success: Bool

        public init(errors: [Cloudflare.EntitlementsApiError], messages: [Cloudflare.EntitlementsApiMessage], result: [Cloudflare.EntitlementsEntitlement], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSubscription: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var destination: Cloudflare.MqEventDestinationQueue
        public var enabled: Bool
        public var events: [String]
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var source: Cloudflare.MqEventSource

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            destination: Cloudflare.MqEventDestinationQueue,
            enabled: Bool,
            events: [String],
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            source: Cloudflare.MqEventSource
        ) {
            self.createdAt = createdAt
            self.destination = destination
            self.enabled = enabled
            self.events = events
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldExtractorsDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.FieldExtractorsApiError]
        public var messages: [Cloudflare.Errors3]
        public var result: JSON
        public let success: Cloudflare.FieldExtractorsDeleteResponse.Success

        public init(errors: [Cloudflare.FieldExtractorsApiError], messages: [Cloudflare.Errors3], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.FieldExtractorsApiError], messages: [Cloudflare.Errors3], result: JSON, success: Cloudflare.FieldExtractorsDeleteResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FieldExtractorsDeleteResponse.Success {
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

extension Cloudflare.FieldExtractorsDeleteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipOfrepBulkEvaluationResponse: Hashable, Sendable, JSON.Coded {
        public var flags: [Cloudflare.FlagshipOfrepBulkEvaluationResponse.Flags]
        public var metadata: Cloudflare.Metadata
        @Named("eventStreams")
        public var eventStreams: [Cloudflare.EventStreams]?

        public init(flags: [Cloudflare.FlagshipOfrepBulkEvaluationResponse.Flags], metadata: Cloudflare.Metadata, eventStreams: [Cloudflare.EventStreams]? = nil) {
            self.flags = flags
            self.metadata = metadata
            self.eventStreams = eventStreams
        }
    }
}

extension Cloudflare.FlagshipOfrepBulkEvaluationResponse.Flags {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["key", "reason"]) { return .flagshipOfrepEvaluationSuccess(try Cloudflare.FlagshipOfrepEvaluationSuccess.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["errorCode"]) { return .flagshipOfrepEvaluationFailure(try Cloudflare.FlagshipOfrepEvaluationFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flagshipOfrepEvaluationSuccess(let value): try Cloudflare.FlagshipOfrepEvaluationSuccess.coder.json(value)
                case .flagshipOfrepEvaluationFailure(let value): try Cloudflare.FlagshipOfrepEvaluationFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FlagshipOfrepBulkEvaluationResponse {
    public enum Flags: Hashable, Sendable, JSON.Coded {
        indirect case flagshipOfrepEvaluationSuccess(Cloudflare.FlagshipOfrepEvaluationSuccess)
        indirect case flagshipOfrepEvaluationFailure(Cloudflare.FlagshipOfrepEvaluationFailure)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionPermissionGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionPermissionGroupsResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamPermissionGroup]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamPermissionGroup]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionPermissionGroupsResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamPermissionGroup]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionPermissionGroupsResponse.Success {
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

extension Cloudflare.IamCollectionPermissionGroupsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSinglePermissionGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSinglePermissionGroupsResponse.Success
        public var result: Cloudflare.IamPermissionGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamPermissionGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSinglePermissionGroupsResponse.Success, result: Cloudflare.IamPermissionGroup?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSinglePermissionGroupsResponse.Success {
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

extension Cloudflare.IamSinglePermissionGroupsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamResourceGroup: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var scope: Cloudflare.IamScope
        public var meta: Cloudflare.IamResourceGroup.Meta?
        public var name: String?

        public init(id: String, scope: Cloudflare.IamScope, meta: Cloudflare.IamResourceGroup.Meta? = nil, name: String? = nil) {
            self.id = id
            self.scope = scope
            self.meta = meta
            self.name = name
        }
    }
}

extension Cloudflare.IamResourceGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamApiResponseSingleId.Success
        public var result: Cloudflare.IamApiResponseSingleId.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamApiResponseSingleId.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamApiResponseSingleId.Success, result: Cloudflare.IamApiResponseSingleId.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamApiResponseSingleId.Success {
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

extension Cloudflare.IamApiResponseSingleId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.IamApiResponseSingleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageKeyResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImageKeysResponse
        public let success: Cloudflare.ImagesImageKeyResponseCollection.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImageKeysResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImageKeysResponse,
            success: Cloudflare.ImagesImageKeyResponseCollection.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageKeyResponseCollection.Success {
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

extension Cloudflare.ImagesImageKeyResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
