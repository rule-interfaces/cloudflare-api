public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    public enum MagicVisibilityPcapsPcapsRequestPcap: Hashable, Sendable, JSON.Coded {
        indirect case magicVisibilityPcapsPcapsRequestSimple(Cloudflare.MagicVisibilityPcapsPcapsRequestSimple)
        indirect case magicVisibilityPcapsPcapsRequestFull(Cloudflare.MagicVisibilityPcapsPcapsRequestFull)
        case other(JSON)
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestPcap {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["system"] == .string("magic-transit") {
                    do throws(JSON.Error) {
                        return .magicVisibilityPcapsPcapsRequestFull(try Cloudflare.MagicVisibilityPcapsPcapsRequestFull.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["system"] == .string("magic-transit") {
                    return .magicVisibilityPcapsPcapsRequestSimple(try Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicVisibilityPcapsPcapsRequestSimple(let value): try Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.coder.json(value)
                case .magicVisibilityPcapsPcapsRequestFull(let value): try Cloudflare.MagicVisibilityPcapsPcapsRequestFull.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Result
        public let success: Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Result,
            success: Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .magicVisibilityPcapsPcapsResponseSimple(try Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .magicVisibilityPcapsPcapsResponseFull(try Cloudflare.MagicVisibilityPcapsPcapsResponseFull.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicVisibilityPcapsPcapsResponseSimple(let value): try Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.coder.json(value)
                case .magicVisibilityPcapsPcapsResponseFull(let value): try Cloudflare.MagicVisibilityPcapsPcapsResponseFull.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Success {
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

extension Cloudflare.MagicVisibilityPcapsPcapsSingleResponse {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case magicVisibilityPcapsPcapsResponseSimple(Cloudflare.MagicVisibilityPcapsPcapsResponseSimple)
        indirect case magicVisibilityPcapsPcapsResponseFull(Cloudflare.MagicVisibilityPcapsPcapsResponseFull)
        case other(JSON)
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum MqConsumerResponse: Hashable, Sendable, JSON.Coded {
        indirect case mqWorkerConsumerResponse(Cloudflare.MqWorkerConsumerResponse)
        indirect case mqHttpConsumerResponse(Cloudflare.MqHttpConsumerResponse)
        case other(JSON)
    }
}

extension Cloudflare.MqConsumerResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") { return .mqWorkerConsumerResponse(try Cloudflare.MqWorkerConsumerResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_pull") { return .mqHttpConsumerResponse(try Cloudflare.MqHttpConsumerResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mqWorkerConsumerResponse(let value): try Cloudflare.MqWorkerConsumerResponse.coder.json(value)
                case .mqHttpConsumerResponse(let value): try Cloudflare.MqHttpConsumerResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum MqConsumerRequest: Hashable, Sendable, JSON.Coded {
        indirect case mqWorkerConsumerRequest(Cloudflare.MqWorkerConsumerRequest)
        indirect case mqHttpConsumerRequest(Cloudflare.MqHttpConsumerRequest)
        case other(JSON)
    }
}

extension Cloudflare.MqConsumerRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") { return .mqWorkerConsumerRequest(try Cloudflare.MqWorkerConsumerRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_pull") { return .mqHttpConsumerRequest(try Cloudflare.MqHttpConsumerRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mqWorkerConsumerRequest(let value): try Cloudflare.MqWorkerConsumerRequest.coder.json(value)
                case .mqHttpConsumerRequest(let value): try Cloudflare.MqHttpConsumerRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2R2BucketJobsResult: Hashable, Sendable, JSON.Coded {
        public var jobs: [Cloudflare.R2R2BucketJob]
        @Named("nextContinuationToken")
        public var nextContinuationToken: String?

        public init(jobs: [Cloudflare.R2R2BucketJob], nextContinuationToken: String? = nil) {
            self.jobs = jobs
            self.nextContinuationToken = nextContinuationToken
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LifecycleRule: Hashable, Sendable, JSON.Coded {
        public var conditions: Cloudflare.R2LifecycleRule.Conditions
        public var enabled: Bool
        public var id: String
        @Named("abortMultipartUploadsTransition")
        public var abortMultipartUploadsTransition: Cloudflare.R2LifecycleRule.AbortMultipartUploadsTransition?
        @Named("deleteObjectsTransition")
        public var deleteObjectsTransition: Cloudflare.R2LifecycleRule.DeleteObjectsTransition?
        @Named("storageClassTransitions")
        public var storageClassTransitions: [Cloudflare.R2LifecycleStorageTransition]?

        public init(
            conditions: Cloudflare.R2LifecycleRule.Conditions,
            enabled: Bool,
            id: String,
            abortMultipartUploadsTransition: Cloudflare.R2LifecycleRule.AbortMultipartUploadsTransition? = nil,
            deleteObjectsTransition: Cloudflare.R2LifecycleRule.DeleteObjectsTransition? = nil,
            storageClassTransitions: [Cloudflare.R2LifecycleStorageTransition]? = nil
        ) {
            self.conditions = conditions
            self.enabled = enabled
            self.id = id
            self.abortMultipartUploadsTransition = abortMultipartUploadsTransition
            self.deleteObjectsTransition = deleteObjectsTransition
            self.storageClassTransitions = storageClassTransitions
        }
    }
}

extension Cloudflare.R2LifecycleRule.DeleteObjectsTransition.Condition {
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

extension Cloudflare.R2LifecycleRule.DeleteObjectsTransition {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case r2LifecycleAgeCondition(Cloudflare.R2LifecycleAgeCondition)
        indirect case r2LifecycleDateCondition(Cloudflare.R2LifecycleDateCondition)
        case other(JSON)
    }
}

extension Cloudflare.R2LifecycleRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortMultipartUploadsTransition: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.R2LifecycleAgeCondition?

        public init(condition: Cloudflare.R2LifecycleAgeCondition? = nil) {
            self.condition = condition
        }
    }
}

extension Cloudflare.R2LifecycleRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var prefix: String

        public init(prefix: String) {
            self.prefix = prefix
        }
    }
}

extension Cloudflare.R2LifecycleRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteObjectsTransition: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.R2LifecycleRule.DeleteObjectsTransition.Condition?

        public init(condition: Cloudflare.R2LifecycleRule.DeleteObjectsTransition.Condition? = nil) {
            self.condition = condition
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2BucketLockRuleConfig: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.R2BucketLockRule]?

        public init(rules: [Cloudflare.R2BucketLockRule]? = nil) {
            self.rules = rules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2AccountLevelMetrics: Hashable, Sendable, JSON.Coded {
        @Named("infrequentAccess")
        public var infrequentAccess: Cloudflare.R2ClassBasedMetrics?
        public var standard: Cloudflare.R2ClassBasedMetrics?

        public init(infrequentAccess: Cloudflare.R2ClassBasedMetrics? = nil, standard: Cloudflare.R2ClassBasedMetrics? = nil) {
            self.infrequentAccess = infrequentAccess
            self.standard = standard
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitMeeting: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var liveStreamOnStart: Bool?
        public var persistChat: Bool?
        public var recordOnStart: Bool?
        public var recordingConfig: Cloudflare.RealtimekitRecordingConfig?
        public var sessionKeepAliveTimeInSecs: Double?
        public var sip: Cloudflare.RealtimekitMeetingSip?
        public var status: Cloudflare.RealtimekitMeeting.Status?
        public var summarizeOnEnd: Bool?
        public var title: String?
        public var transcribeOnEnd: Bool?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            liveStreamOnStart: Bool? = nil,
            persistChat: Bool? = nil,
            recordOnStart: Bool? = nil,
            recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
            sessionKeepAliveTimeInSecs: Double? = nil,
            sip: Cloudflare.RealtimekitMeetingSip? = nil,
            status: Cloudflare.RealtimekitMeeting.Status? = nil,
            summarizeOnEnd: Bool? = nil,
            title: String? = nil,
            transcribeOnEnd: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.liveStreamOnStart = liveStreamOnStart
            self.persistChat = persistChat
            self.recordOnStart = recordOnStart
            self.recordingConfig = recordingConfig
            self.sessionKeepAliveTimeInSecs = sessionKeepAliveTimeInSecs
            self.sip = sip
            self.status = status
            self.summarizeOnEnd = summarizeOnEnd
            self.title = title
            self.transcribeOnEnd = transcribeOnEnd
        }
    }
}

extension Cloudflare.RealtimekitMeeting.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitMeeting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxDomainCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxDomainCheckResponse.Result
        public let success: Cloudflare.RegistrarSandboxDomainCheckResponse.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarSandboxDomainCheckResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxDomainCheckResponse.Result,
            success: Cloudflare.RegistrarSandboxDomainCheckResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainCheckResponse.Success {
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

extension Cloudflare.RegistrarSandboxDomainCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.RegistrarSandboxDomainCheckResult]

        public init(domains: [Cloudflare.RegistrarSandboxDomainCheckResult]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxDomainSearchResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxDomainSearchResponse.Result
        public let success: Cloudflare.RegistrarSandboxDomainSearchResponse.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarSandboxDomainSearchResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxDomainSearchResponse.Result,
            success: Cloudflare.RegistrarSandboxDomainSearchResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainSearchResponse.Success {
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

extension Cloudflare.RegistrarSandboxDomainSearchResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.RegistrarSandboxDomainSearchResult]

        public init(domains: [Cloudflare.RegistrarSandboxDomainSearchResult]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.RegistrarSandboxDomainSearchResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxExtensionResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: [Cloudflare.RegistrarSandboxExtensionItem]
        public let success: Cloudflare.RegistrarSandboxExtensionResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo8?

        public init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarSandboxExtensionItem],
            resultInfo: Cloudflare.ResultInfo8? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarSandboxExtensionItem],
            success: Cloudflare.RegistrarSandboxExtensionResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo8?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RegistrarSandboxExtensionResponseCollection.Success {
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

extension Cloudflare.RegistrarSandboxExtensionResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxExtensionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxExtensionItem
        public let success: Cloudflare.RegistrarSandboxExtensionResponseSingle.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarSandboxExtensionItem) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxExtensionItem,
            success: Cloudflare.RegistrarSandboxExtensionResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxExtensionResponseSingle.Success {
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

extension Cloudflare.RegistrarSandboxExtensionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result
        public let success: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Success

        public init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result,
            success: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result.State {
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

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result {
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

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Success {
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

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var completed: Bool
        public var context: Cloudflare.RegistrarSandboxRegistrationContactsUpdateContext
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var links: Cloudflare.RegistrarSandboxWorkflowLinks
        public var state: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result.State
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var error: Cloudflare.RegistrarSandboxWorkflowError?

        public init(
            completed: Bool,
            context: Cloudflare.RegistrarSandboxRegistrationContactsUpdateContext,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            links: Cloudflare.RegistrarSandboxWorkflowLinks,
            state: Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Result.State,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            error: Cloudflare.RegistrarSandboxWorkflowError? = nil
        ) {
            self.completed = completed
            self.context = context
            self.createdAt = createdAt
            self.links = links
            self.state = state
            self.updatedAt = updatedAt
            self.error = error
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactsByRolePatch: Hashable, Sendable, JSON.Coded {
        public var administrator: Cloudflare.RegistrarSandboxRegistrationContactPatch?
        public var billing: Cloudflare.RegistrarSandboxRegistrationContactPatch?
        public var registrant: Cloudflare.RegistrarSandboxRegistrationContactPatch?
        public var technical: Cloudflare.RegistrarSandboxRegistrationContactPatch?

        @inline(never)
        public init(
            administrator: Cloudflare.RegistrarSandboxRegistrationContactPatch? = nil,
            billing: Cloudflare.RegistrarSandboxRegistrationContactPatch? = nil,
            registrant: Cloudflare.RegistrarSandboxRegistrationContactPatch? = nil,
            technical: Cloudflare.RegistrarSandboxRegistrationContactPatch? = nil
        ) {
            self.administrator = administrator
            self.billing = billing
            self.registrant = registrant
            self.technical = technical
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxWorkflowStatusResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxWorkflowStatus
        public let success: Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarSandboxWorkflowStatus) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxWorkflowStatus,
            success: Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Success {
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

extension Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: [Cloudflare.RegistrarSandboxRegistration]
        public let success: Cloudflare.RegistrarSandboxRegistrationResponseCollection.Success
        public var resultInfo: Cloudflare.RegistrarSandboxCursorResultInfo

        public init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarSandboxRegistration],
            resultInfo: Cloudflare.RegistrarSandboxCursorResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarSandboxRegistration],
            success: Cloudflare.RegistrarSandboxRegistrationResponseCollection.Success,
            resultInfo: Cloudflare.RegistrarSandboxCursorResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationResponseCollection.Success {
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

extension Cloudflare.RegistrarSandboxRegistrationResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContact: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var phone: String
        public var postalInfo: Cloudflare.RegistrarSandboxRegistrationContactPostalInfo
        public var fax: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, phone: String, postalInfo: Cloudflare.RegistrarSandboxRegistrationContactPostalInfo, fax: String? = nil) {
            self.email = email
            self.phone = phone
            self.postalInfo = postalInfo
            self.fax = fax
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxRegistration
        public let success: Cloudflare.RegistrarSandboxRegistrationResponseSingle.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarSandboxRegistration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxRegistration,
            success: Cloudflare.RegistrarSandboxRegistrationResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationResponseSingle.Success {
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

extension Cloudflare.RegistrarSandboxRegistrationResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarDomainCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarDomainCheckResponse.Result
        public let success: Cloudflare.RegistrarDomainCheckResponse.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarDomainCheckResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarDomainCheckResponse.Result,
            success: Cloudflare.RegistrarDomainCheckResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarDomainCheckResponse.Success {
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

extension Cloudflare.RegistrarDomainCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.RegistrarDomainCheckResult]

        public init(domains: [Cloudflare.RegistrarDomainCheckResult]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.RegistrarDomainCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
