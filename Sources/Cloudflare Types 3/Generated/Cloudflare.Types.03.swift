public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitOptions: Hashable, Sendable, JSON.Coded {
        public var maxTtl: Int64?
        public var packetType: Cloudflare.MagicTransitOptions.PacketType?
        public var packetsPerTtl: Int64?
        public var port: Int64?
        public var waitTime: Int64?

        public init(maxTtl: Int64? = nil, packetType: Cloudflare.MagicTransitOptions.PacketType? = nil, packetsPerTtl: Int64? = nil, port: Int64? = nil, waitTime: Int64? = nil) {
            self.maxTtl = maxTtl
            self.packetType = packetType
            self.packetsPerTtl = packetsPerTtl
            self.port = port
            self.waitTime = waitTime
        }
    }
}

extension Cloudflare.MagicTransitOptions.PacketType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "icmp": .icmp
            case "tcp": .tcp
            case "udp": .udp
            case "gre": .gre
            case "gre+icmp": .greIcmp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .icmp: "icmp"
        case .tcp: "tcp"
        case .udp: "udp"
        case .gre: "gre"
        case .greIcmp: "gre+icmp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicTransitOptions {
    public enum PacketType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case icmp
        case tcp
        case udp
        case gre
        case greIcmp
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2QueuesConfig: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: String?
        @Named("queueName")
        public var queueName: String?
        public var rules: [Cloudflare.R2QueuesConfig.Rules]?

        public init(queueId: String? = nil, queueName: String? = nil, rules: [Cloudflare.R2QueuesConfig.Rules]? = nil) {
            self.queueId = queueId
            self.queueName = queueName
            self.rules = rules
        }
    }
}

extension Cloudflare.R2QueuesConfig.Rules.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PutObject": .putObject
            case "CopyObject": .copyObject
            case "DeleteObject": .deleteObject
            case "CompleteMultipartUpload": .completeMultipartUpload
            case "LifecycleDeletion": .lifecycleDeletion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .putObject: "PutObject"
        case .copyObject: "CopyObject"
        case .deleteObject: "DeleteObject"
        case .completeMultipartUpload: "CompleteMultipartUpload"
        case .lifecycleDeletion: "LifecycleDeletion"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2QueuesConfig.Rules {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case putObject
        case copyObject
        case deleteObject
        case completeMultipartUpload
        case lifecycleDeletion
        case other(String)
    }
}

extension Cloudflare.R2QueuesConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.R2QueuesConfig.Rules.Actions]
        public var description: String?
        public var prefix: String?
        public var suffix: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("ruleId")
        public var ruleId: String?

        public init(actions: [Cloudflare.R2QueuesConfig.Rules.Actions], description: String? = nil, prefix: String? = nil, suffix: String? = nil, createdAt: String? = nil, ruleId: String? = nil) {
            self.actions = actions
            self.description = description
            self.prefix = prefix
            self.suffix = suffix
            self.createdAt = createdAt
            self.ruleId = ruleId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2Rule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.R2Rule.Actions]
        public var description: String?
        public var prefix: String?
        public var suffix: String?

        public init(actions: [Cloudflare.R2Rule.Actions], description: String? = nil, prefix: String? = nil, suffix: String? = nil) {
            self.actions = actions
            self.description = description
            self.prefix = prefix
            self.suffix = suffix
        }
    }
}

extension Cloudflare.R2Rule.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PutObject": .putObject
            case "CopyObject": .copyObject
            case "DeleteObject": .deleteObject
            case "CompleteMultipartUpload": .completeMultipartUpload
            case "LifecycleDeletion": .lifecycleDeletion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .putObject: "PutObject"
        case .copyObject: "CopyObject"
        case .deleteObject: "DeleteObject"
        case .completeMultipartUpload: "CompleteMultipartUpload"
        case .lifecycleDeletion: "LifecycleDeletion"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2Rule {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case putObject
        case copyObject
        case deleteObject
        case completeMultipartUpload
        case lifecycleDeletion
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesMessages2: Hashable, Sendable, JSON.Coded {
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
    public struct MqEventDestinationQueue: Hashable, Sendable, JSON.Coded {
        public var queueId: String
        public let type: Cloudflare.MqEventDestinationQueue.TypeValue

        public init(queueId: String) {
            self.queueId = queueId
            self.type = .queuesQueue
        }

        private init(queueId: String, type: Cloudflare.MqEventDestinationQueue.TypeValue) {
            self.queueId = queueId
            self.type = type
        }
    }
}

extension Cloudflare.MqEventDestinationQueue.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.MqEventDestinationQueue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queuesQueue = "queues.queue"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct IamUserGroupMember: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String?
        public var status: Cloudflare.IamUserGroupMember.Status?

        public init(id: String, email: String? = nil, status: Cloudflare.IamUserGroupMember.Status? = nil) {
            self.id = id
            self.email = email
            self.status = status
        }
    }
}

extension Cloudflare.IamUserGroupMember.Status {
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

extension Cloudflare.IamUserGroupMember {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamUserGroupMemberDetailed: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var status: Cloudflare.IamUserGroupMemberDetailed.Status?
        public var user: Cloudflare.IamUserGroupMemberDetailed.User?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            status: Cloudflare.IamUserGroupMemberDetailed.Status? = nil,
            user: Cloudflare.IamUserGroupMemberDetailed.User? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.email = email
            self.status = status
            self.user = user
        }
    }
}

extension Cloudflare.IamUserGroupMemberDetailed.Status {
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

extension Cloudflare.IamUserGroupMemberDetailed {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case other(String)
    }
}

extension Cloudflare.IamUserGroupMemberDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var firstName: String?
        public var id: String?
        public var lastName: String?

        public init(email: String? = nil, firstName: String? = nil, id: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.id = id
            self.lastName = lastName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamUserGroupPolicyWriteBody: Hashable, Sendable, JSON.Coded {
        public var access: Cloudflare.IamUserGroupPolicyWriteBody.Access
        public var permissionGroups: [Cloudflare.IamUserGroupPolicyWriteBody.PermissionGroups]
        public var resourceGroups: [Cloudflare.IamUserGroupPolicyWriteBody.ResourceGroups]

        public init(
            access: Cloudflare.IamUserGroupPolicyWriteBody.Access,
            permissionGroups: [Cloudflare.IamUserGroupPolicyWriteBody.PermissionGroups],
            resourceGroups: [Cloudflare.IamUserGroupPolicyWriteBody.ResourceGroups]
        ) {
            self.access = access
            self.permissionGroups = permissionGroups
            self.resourceGroups = resourceGroups
        }
    }
}

extension Cloudflare.IamUserGroupPolicyWriteBody.Access {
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

extension Cloudflare.IamUserGroupPolicyWriteBody {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Cloudflare.IamUserGroupPolicyWriteBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionGroups: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare.IamUserGroupPolicyWriteBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroups: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantOptions: Hashable, Sendable, JSON.Coded {
        public var fit: Cloudflare.ImagesImageVariantOptions.Fit
        public var height: Int64
        public var metadata: Cloudflare.ImagesImageVariantOptions.Metadata
        public var width: Int64

        public init(fit: Cloudflare.ImagesImageVariantOptions.Fit, height: Int64, metadata: Cloudflare.ImagesImageVariantOptions.Metadata, width: Int64) {
            self.fit = fit
            self.height = height
            self.metadata = metadata
            self.width = width
        }
    }
}

extension Cloudflare.ImagesImageVariantOptions.Fit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scale-down": .scaleDown
            case "contain": .contain
            case "cover": .cover
            case "crop": .crop
            case "pad": .pad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scaleDown: "scale-down"
        case .contain: "contain"
        case .cover: "cover"
        case .crop: "crop"
        case .pad: "pad"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesImageVariantOptions.Metadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "keep": .keep
            case "copyright": .copyright
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keep: "keep"
        case .copyright: "copyright"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesImageVariantOptions {
    public enum Fit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scaleDown
        case contain
        case cover
        case crop
        case pad
        case other(String)
    }
}

extension Cloudflare.ImagesImageVariantOptions {
    public enum Metadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keep
        case copyright
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraBatchReplaceTargetTagsItem: Hashable, Sendable, JSON.Coded {
        public var tags: [String: String]
        public var targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(tags: [String: String], targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.tags = tags
            self.targetId = targetId
        }
    }
}

extension Cloudflare {
    @Form(keys: .snake, arrays: .repeated)
    public struct IntelStartEndParamsForm: Hashable, Sendable, Form.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.end = end
            self.start = start
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorGroupMember: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var monitorId: String
        public var monitoringOnly: Bool
        public var mustBeHealthy: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            enabled: Bool,
            monitorId: String,
            monitoringOnly: Bool,
            mustBeHealthy: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.enabled = enabled
            self.monitorId = monitorId
            self.monitoringOnly = monitoringOnly
            self.mustBeHealthy = mustBeHealthy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingLoadShedding: Hashable, Sendable, JSON.Coded {
        public var defaultPercent: Double?
        public var defaultPolicy: Cloudflare.LoadBalancingLoadShedding.DefaultPolicy?
        public var mode: String?
        public var scalingFactor: Double?
        public var sessionPercent: Double?
        public var sessionPolicy: String?
        public var targetLoad: Double?

        public init(
            defaultPercent: Double? = nil,
            defaultPolicy: Cloudflare.LoadBalancingLoadShedding.DefaultPolicy? = nil,
            mode: String? = nil,
            scalingFactor: Double? = nil,
            sessionPercent: Double? = nil,
            sessionPolicy: String? = nil,
            targetLoad: Double? = nil
        ) {
            self.defaultPercent = defaultPercent
            self.defaultPolicy = defaultPolicy
            self.mode = mode
            self.scalingFactor = scalingFactor
            self.sessionPercent = sessionPercent
            self.sessionPolicy = sessionPolicy
            self.targetLoad = targetLoad
        }
    }
}

extension Cloudflare.LoadBalancingLoadShedding.DefaultPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "random": .random
            case "hash": .hash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "random"
        case .hash: "hash"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingLoadShedding {
    public enum DefaultPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case hash
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingOriginSteering: Hashable, Sendable, JSON.Coded {
        public var policy: Cloudflare.LoadBalancingOriginSteering.Policy?

        public init(policy: Cloudflare.LoadBalancingOriginSteering.Policy? = nil) {
            self.policy = policy
        }
    }
}

extension Cloudflare.LoadBalancingOriginSteering.Policy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "random": .random
            case "hash": .hash
            case "least_outstanding_requests": .leastOutstandingRequests
            case "least_connections": .leastConnections
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "random"
        case .hash: "hash"
        case .leastOutstandingRequests: "least_outstanding_requests"
        case .leastConnections: "least_connections"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingOriginSteering {
    public enum Policy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case hash
        case leastOutstandingRequests
        case leastConnections
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct LoadBalancingAdaptiveRouting: Hashable, Sendable, JSON.Coded {
        public var failoverAcrossPools: Bool?

        public init(failoverAcrossPools: Bool? = nil) {
            self.failoverAcrossPools = failoverAcrossPools
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingLocationStrategy: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.LoadBalancingLocationStrategy.Mode?
        public var preferEcs: Cloudflare.LoadBalancingLocationStrategy.PreferEcs?

        public init(mode: Cloudflare.LoadBalancingLocationStrategy.Mode? = nil, preferEcs: Cloudflare.LoadBalancingLocationStrategy.PreferEcs? = nil) {
            self.mode = mode
            self.preferEcs = preferEcs
        }
    }
}

extension Cloudflare.LoadBalancingLocationStrategy.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pop": .pop
            case "resolver_ip": .resolverIp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pop: "pop"
        case .resolverIp: "resolver_ip"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingLocationStrategy.PreferEcs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            case "proximity": .proximity
            case "geo": .geo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .proximity: "proximity"
        case .geo: "geo"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingLocationStrategy {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pop
        case resolverIp
        case other(String)
    }
}

extension Cloudflare.LoadBalancingLocationStrategy {
    public enum PreferEcs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case proximity
        case geo
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingRandomSteering: Hashable, Sendable, JSON.Coded {
        public var defaultWeight: Double?
        public var poolWeights: [String: Double]?

        public init(defaultWeight: Double? = nil, poolWeights: [String: Double]? = nil) {
            self.defaultWeight = defaultWeight
            self.poolWeights = poolWeights
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingFixedResponse: Hashable, Sendable, JSON.Coded {
        public var contentType: String?
        public var location: String?
        public var messageBody: String?
        public var statusCode: Int64?

        public init(contentType: String? = nil, location: String? = nil, messageBody: String? = nil, statusCode: Int64? = nil) {
            self.contentType = contentType
            self.location = location
            self.messageBody = messageBody
            self.statusCode = statusCode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingSessionAffinityAttributes: Hashable, Sendable, JSON.Coded {
        public var drainDuration: Double?
        public var headers: [String]?
        public var requireAllHeaders: Bool?
        public var samesite: Cloudflare.LoadBalancingSessionAffinityAttributes.Samesite?
        public var secure: Cloudflare.LoadBalancingSessionAffinityAttributes.Secure?
        public var zeroDowntimeFailover: Cloudflare.LoadBalancingSessionAffinityAttributes.ZeroDowntimeFailover?

        public init(
            drainDuration: Double? = nil,
            headers: [String]? = nil,
            requireAllHeaders: Bool? = nil,
            samesite: Cloudflare.LoadBalancingSessionAffinityAttributes.Samesite? = nil,
            secure: Cloudflare.LoadBalancingSessionAffinityAttributes.Secure? = nil,
            zeroDowntimeFailover: Cloudflare.LoadBalancingSessionAffinityAttributes.ZeroDowntimeFailover? = nil
        ) {
            self.drainDuration = drainDuration
            self.headers = headers
            self.requireAllHeaders = requireAllHeaders
            self.samesite = samesite
            self.secure = secure
            self.zeroDowntimeFailover = zeroDowntimeFailover
        }
    }
}

extension Cloudflare.LoadBalancingSessionAffinityAttributes.Samesite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Lax": .lax
            case "None": .none
            case "Strict": .strict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .lax: "Lax"
        case .none: "None"
        case .strict: "Strict"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingSessionAffinityAttributes.Secure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Always": .always
            case "Never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .always: "Always"
        case .never: "Never"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingSessionAffinityAttributes.ZeroDowntimeFailover {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "temporary": .temporary
            case "sticky": .sticky
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .temporary: "temporary"
        case .sticky: "sticky"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingSessionAffinityAttributes {
    public enum Samesite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case lax
        case none
        case strict
        case other(String)
    }
}

extension Cloudflare.LoadBalancingSessionAffinityAttributes {
    public enum Secure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case never
        case other(String)
    }
}

extension Cloudflare.LoadBalancingSessionAffinityAttributes {
    public enum ZeroDowntimeFailover: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case temporary
        case sticky
        case other(String)
    }
}

extension Cloudflare {
    public enum LogpushMaxUploadBytes: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        case other(JSON)
    }
}

extension Cloudflare.LogpushMaxUploadBytes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer2(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum LogpushMaxUploadIntervalSeconds: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        case other(JSON)
    }
}

extension Cloudflare.LogpushMaxUploadIntervalSeconds {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer2(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum LogpushMaxUploadRecords: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        case other(JSON)
    }
}

extension Cloudflare.LogpushMaxUploadRecords {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer2(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushOutputOptions: Hashable, Sendable, JSON.Coded {
        @Named("CVE-2021-44228")
        public var cve202144228: Bool?
        public var batchPrefix: String?
        public var batchSuffix: String?
        public var fieldDelimiter: String?
        public var fieldNames: [String]?
        public var mergeSubrequests: Bool?
        public var outputType: Cloudflare.LogpushOutputOptions.OutputType?
        public var recordDelimiter: String?
        public var recordPrefix: String?
        public var recordSuffix: String?
        public var recordTemplate: String?
        public var sampleRate: Double?
        public var timestampFormat: Cloudflare.LogpushOutputOptions.TimestampFormat?

        public init(
            cve202144228: Bool? = nil,
            batchPrefix: String? = nil,
            batchSuffix: String? = nil,
            fieldDelimiter: String? = nil,
            fieldNames: [String]? = nil,
            mergeSubrequests: Bool? = nil,
            outputType: Cloudflare.LogpushOutputOptions.OutputType? = nil,
            recordDelimiter: String? = nil,
            recordPrefix: String? = nil,
            recordSuffix: String? = nil,
            recordTemplate: String? = nil,
            sampleRate: Double? = nil,
            timestampFormat: Cloudflare.LogpushOutputOptions.TimestampFormat? = nil
        ) {
            self.cve202144228 = cve202144228
            self.batchPrefix = batchPrefix
            self.batchSuffix = batchSuffix
            self.fieldDelimiter = fieldDelimiter
            self.fieldNames = fieldNames
            self.mergeSubrequests = mergeSubrequests
            self.outputType = outputType
            self.recordDelimiter = recordDelimiter
            self.recordPrefix = recordPrefix
            self.recordSuffix = recordSuffix
            self.recordTemplate = recordTemplate
            self.sampleRate = sampleRate
            self.timestampFormat = timestampFormat
        }
    }
}

extension Cloudflare.LogpushOutputOptions.OutputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ndjson": .ndjson
            case "csv": .csv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ndjson: "ndjson"
        case .csv: "csv"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushOutputOptions.TimestampFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unixnano": .unixnano
            case "unix": .unix
            case "rfc3339": .rfc3339
            case "rfc3339ms": .rfc3339ms
            case "rfc3339ns": .rfc3339ns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unixnano: "unixnano"
        case .unix: "unix"
        case .rfc3339: "rfc3339"
        case .rfc3339ms: "rfc3339ms"
        case .rfc3339ns: "rfc3339ns"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushOutputOptions {
    public enum OutputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ndjson
        case csv
        case other(String)
    }
}

extension Cloudflare.LogpushOutputOptions {
    public enum TimestampFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unixnano
        case unix
        case rfc3339
        case rfc3339ms
        case rfc3339ns
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexLogField: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String

        public init(enabled: Bool, name: String) {
            self.enabled = enabled
            self.name = name
        }
    }
}
