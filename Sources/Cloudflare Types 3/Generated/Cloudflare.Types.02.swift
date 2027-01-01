public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    @Coded(keys: .snake)
    public struct PostTakedownLetterCreateReply: Hashable, Sendable, JSON.Coded {
        public var id: Double
        @Named("letterText")
        public var letterText: String
        @Named("letterType")
        public var letterType: String
        @Named("takedownNoticeId")
        public var takedownNoticeId: Double
        @Named("templateId")
        public var templateId: String
        @Named("createdAt")
        public var createdAt: String?

        public init(id: Double, letterText: String, letterType: String, takedownNoticeId: Double, templateId: String, createdAt: String? = nil) {
            self.id = id
            self.letterText = letterText
            self.letterType = letterType
            self.takedownNoticeId = takedownNoticeId
            self.templateId = templateId
            self.createdAt = createdAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages2: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Double?
        public var expected: String?
        public var path: [String]?

        public init(message: String, code: Double? = nil, expected: String? = nil, path: [String]? = nil) {
            self.message = message
            self.code = code
            self.expected = expected
            self.path = path
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var counted: Int64
        public var missing: Int64
        public var pending: Int64
        public var total: Int64

        public init(counted: Int64, missing: Int64, pending: Int64, total: Int64) {
            self.counted = counted
            self.missing = missing
            self.pending = pending
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Messages3: Hashable, Sendable, JSON.Coded {
        public var attachments: [Cloudflare.Messages3.Attachments]
        public var content: String
        public var created: String
        public var id: Int64
        public var isCloudflareTeam: Bool
        public var isPublished: Bool
        public var tlp: Cloudflare.Messages3.Tlp
        public var updated: String
        public var published: String?

        public init(
            attachments: [Cloudflare.Messages3.Attachments],
            content: String,
            created: String,
            id: Int64,
            isCloudflareTeam: Bool,
            isPublished: Bool,
            tlp: Cloudflare.Messages3.Tlp,
            updated: String,
            published: String? = nil
        ) {
            self.attachments = attachments
            self.content = content
            self.created = created
            self.id = id
            self.isCloudflareTeam = isCloudflareTeam
            self.isPublished = isPublished
            self.tlp = tlp
            self.updated = updated
            self.published = published
        }
    }
}

extension Cloudflare.Messages3.Attachments.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare": .cloudflare
            case "self": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflare: "cloudflare"
        case .`self`: "self"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Messages3.Attachments.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Messages3.Attachments {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflare
        case `self`
        case other(String)
    }
}

extension Cloudflare.Messages3.Attachments {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case revoked
        case other(String)
    }
}

extension Cloudflare.Messages3.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "green": .green
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .green: "green"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Messages3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String
        public var downloadable: Bool
        @Named("fileName")
        public var fileName: String
        @Named("fileSize")
        public var fileSize: Int64
        public var id: String
        public var isCloudflareTeam: Bool
        public var origin: Cloudflare.Messages3.Attachments.Origin
        public var state: Cloudflare.Messages3.Attachments.State

        public init(
            contentType: String,
            downloadable: Bool,
            fileName: String,
            fileSize: Int64,
            id: String,
            isCloudflareTeam: Bool,
            origin: Cloudflare.Messages3.Attachments.Origin,
            state: Cloudflare.Messages3.Attachments.State
        ) {
            self.contentType = contentType
            self.downloadable = downloadable
            self.fileName = fileName
            self.fileSize = fileSize
            self.id = id
            self.isCloudflareTeam = isCloudflareTeam
            self.origin = origin
            self.state = state
        }
    }
}

extension Cloudflare.Messages3 {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case green
        case amber
        case amberStrict
        case red
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostRequestCreateReply: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.PostRequestCreateReply.Account
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var isFreeRequest: Bool
        public var messageTokens: Double
        public var priority: Cloudflare.PostRequestCreateReply.Priority
        public var readableId: String
        public var reportId: String
        public var request: Cloudflare.PostRequestCreateReply.Request
        public var status: Cloudflare.PostRequestCreateReply.Status
        public var summary: String
        public var tlp: Cloudflare.PostRequestCreateReply.Tlp
        public var tokens: Double
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var assignee: String?
        public var completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var investigationId: String?
        public var priorityId: Int64?
        public var releaseEntitlements: String?

        public init(
            account: Cloudflare.PostRequestCreateReply.Account,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            isFreeRequest: Bool,
            messageTokens: Double,
            priority: Cloudflare.PostRequestCreateReply.Priority,
            readableId: String,
            reportId: String,
            request: Cloudflare.PostRequestCreateReply.Request,
            status: Cloudflare.PostRequestCreateReply.Status,
            summary: String,
            tlp: Cloudflare.PostRequestCreateReply.Tlp,
            tokens: Double,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            assignee: String? = nil,
            completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            investigationId: String? = nil,
            priorityId: Int64? = nil,
            releaseEntitlements: String? = nil
        ) {
            self.account = account
            self.created = created
            self.id = id
            self.isFreeRequest = isFreeRequest
            self.messageTokens = messageTokens
            self.priority = priority
            self.readableId = readableId
            self.reportId = reportId
            self.request = request
            self.status = status
            self.summary = summary
            self.tlp = tlp
            self.tokens = tokens
            self.updated = updated
            self.assignee = assignee
            self.completed = completed
            self.investigationId = investigationId
            self.priorityId = priorityId
            self.releaseEntitlements = releaseEntitlements
        }
    }
}

extension Cloudflare.PostRequestCreateReply.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "low": .low
            case "routine": .routine
            case "medium": .medium
            case "high": .high
            case "urgent": .urgent
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .low: "low"
        case .routine: "routine"
        case .medium: "medium"
        case .high: "high"
        case .urgent: "urgent"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostRequestCreateReply.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "submitted": .submitted
            case "accepted": .accepted
            case "in_progress": .inProgress
            case "awaiting_customer": .awaitingCustomer
            case "awaiting_external": .awaitingExternal
            case "response_needed": .responseNeeded
            case "completed": .completed
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .submitted: "submitted"
        case .accepted: "accepted"
        case .inProgress: "in_progress"
        case .awaitingCustomer: "awaiting_customer"
        case .awaitingExternal: "awaiting_external"
        case .responseNeeded: "response_needed"
        case .completed: "completed"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostRequestCreateReply.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "green": .green
            case "amber": .amber
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .green: "green"
        case .amber: "amber"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostRequestCreateReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var anniversary: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var name: String

        public init(anniversary: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, name: String) {
            self.anniversary = anniversary
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.PostRequestCreateReply {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case low
        case routine
        case medium
        case high
        case urgent
        case critical
        case other(String)
    }
}

extension Cloudflare.PostRequestCreateReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var messageTokens: Double
        public var name: String
        public var requestTokens: Double
        public var responseTokens: Double
        public var result: String
        public var source: String

        public init(category: String, messageTokens: Double, name: String, requestTokens: Double, responseTokens: Double, result: String, source: String) {
            self.category = category
            self.messageTokens = messageTokens
            self.name = name
            self.requestTokens = requestTokens
            self.responseTokens = responseTokens
            self.result = result
            self.source = source
        }
    }
}

extension Cloudflare.PostRequestCreateReply {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case submitted
        case accepted
        case inProgress
        case awaitingCustomer
        case awaitingExternal
        case responseNeeded
        case completed
        case closed
        case other(String)
    }
}

extension Cloudflare.PostRequestCreateReply {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case green
        case amber
        case red
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscMagicSettings: Hashable, Sendable, JSON.Coded {
        public var conduitName: String
        public var description: String
        public var mtu: Int32

        public init(conduitName: String, description: String, mtu: Int32) {
            self.conduitName = conduitName
            self.description = description
            self.mtu = mtu
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscDefaultNameResponse: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare {
    public enum NscStatusInfo: Hashable, Sendable, JSON.Coded {
        indirect case pending(Cloudflare.NscStatusInfo.Pending)
        indirect case down(Cloudflare.NscStatusInfo.Down)
        indirect case unhealthy(Cloudflare.NscStatusInfo.Unhealthy)
        indirect case healthy(Cloudflare.NscStatusInfo.Healthy)
        case other(JSON)
    }
}

extension Cloudflare.NscStatusInfo.Pending.State {
    public var description: String { rawValue }
}

extension Cloudflare.NscStatusInfo.Pending {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pending = "Pending"
    }
}

extension Cloudflare.NscStatusInfo.Down.State {
    public var description: String { rawValue }
}

extension Cloudflare.NscStatusInfo.Down {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case down = "Down"
    }
}

extension Cloudflare.NscStatusInfo.Unhealthy.State {
    public var description: String { rawValue }
}

extension Cloudflare.NscStatusInfo.Unhealthy {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unhealthy = "Unhealthy"
    }
}

extension Cloudflare.NscStatusInfo.Healthy.State {
    public var description: String { rawValue }
}

extension Cloudflare.NscStatusInfo.Healthy {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case healthy = "Healthy"
    }
}

extension Cloudflare.NscStatusInfo {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["state"] == .string("Pending") { return .pending(try Cloudflare.NscStatusInfo.Pending.coder.parse(json: json)) }
                if json.isObject && json["state"] == .string("Down") { return .down(try Cloudflare.NscStatusInfo.Down.coder.parse(json: json)) }
                if json.isObject && json["state"] == .string("Unhealthy") { return .unhealthy(try Cloudflare.NscStatusInfo.Unhealthy.coder.parse(json: json)) }
                if json.isObject && json["state"] == .string("Healthy") { return .healthy(try Cloudflare.NscStatusInfo.Healthy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pending(let value): try Cloudflare.NscStatusInfo.Pending.coder.json(value)
                case .down(let value): try Cloudflare.NscStatusInfo.Down.coder.json(value)
                case .unhealthy(let value): try Cloudflare.NscStatusInfo.Unhealthy.coder.json(value)
                case .healthy(let value): try Cloudflare.NscStatusInfo.Healthy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.NscStatusInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pending: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.NscStatusInfo.Pending.State

        public init() {
            self.state = .pending
        }

        private init(state: Cloudflare.NscStatusInfo.Pending.State) {
            self.state = state
        }
    }
}

extension Cloudflare.NscStatusInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Down: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.NscStatusInfo.Down.State
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
            self.state = .down
        }

        private init(state: Cloudflare.NscStatusInfo.Down.State, reason: String?) {
            self.state = state
            self.reason = reason
        }
    }
}

extension Cloudflare.NscStatusInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unhealthy: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.NscStatusInfo.Unhealthy.State
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
            self.state = .unhealthy
        }

        private init(state: Cloudflare.NscStatusInfo.Unhealthy.State, reason: String?) {
            self.state = state
            self.reason = reason
        }
    }
}

extension Cloudflare.NscStatusInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Healthy: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.NscStatusInfo.Healthy.State

        public init() {
            self.state = .healthy
        }

        private init(state: Cloudflare.NscStatusInfo.Healthy.State) {
            self.state = state
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscSettings: Hashable, Sendable, JSON.Coded {
        public var defaultAsn: Int32

        public init(defaultAsn: Int32) {
            self.defaultAsn = defaultAsn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryWindow: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureContentOrder: Hashable, Sendable, JSON.Coded {
        public var direction: Cloudflare.PostureContentOrder.Direction
        public var name: Cloudflare.PostureContentOrder.Name

        public init(direction: Cloudflare.PostureContentOrder.Direction, name: Cloudflare.PostureContentOrder.Name) {
            self.direction = direction
            self.name = name
        }
    }
}

extension Cloudflare.PostureContentOrder.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureContentOrder.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asset_name": .assetName
            case "dlp_profile_count": .dlpProfileCount
            case "integration_name": .integrationName
            case "latest_affliction_date": .latestAfflictionDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assetName: "asset_name"
        case .dlpProfileCount: "dlp_profile_count"
        case .integrationName: "integration_name"
        case .latestAfflictionDate: "latest_affliction_date"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureContentOrder {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Cloudflare.PostureContentOrder {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assetName
        case dlpProfileCount
        case integrationName
        case latestAfflictionDate
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingExportOrderFilterRequest: Hashable, Sendable, JSON.Coded {
        public var direction: Cloudflare.PostureFindingExportOrderFilterRequest.Direction
        public var name: Cloudflare.PostureFindingExportOrderFilterRequest.Name

        public init(direction: Cloudflare.PostureFindingExportOrderFilterRequest.Direction, name: Cloudflare.PostureFindingExportOrderFilterRequest.Name) {
            self.direction = direction
            self.name = name
        }
    }
}

extension Cloudflare.PostureFindingExportOrderFilterRequest.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingExportOrderFilterRequest.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "instance_count": .instanceCount
            case "finding.name": .findingName
            case "integration.name": .integrationName
            case "latest_affliction_date": .latestAfflictionDate
            case "severity": .severity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instanceCount: "instance_count"
        case .findingName: "finding.name"
        case .integrationName: "integration.name"
        case .latestAfflictionDate: "latest_affliction_date"
        case .severity: "severity"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingExportOrderFilterRequest {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Cloudflare.PostureFindingExportOrderFilterRequest {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instanceCount
        case findingName
        case integrationName
        case latestAfflictionDate
        case severity
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingInstanceExportOrderFilterRequest: Hashable, Sendable, JSON.Coded {
        public var direction: Cloudflare.PostureFindingInstanceExportOrderFilterRequest.Direction
        public var name: Cloudflare.PostureFindingInstanceExportOrderFilterRequest.Name

        public init(direction: Cloudflare.PostureFindingInstanceExportOrderFilterRequest.Direction, name: Cloudflare.PostureFindingInstanceExportOrderFilterRequest.Name) {
            self.direction = direction
            self.name = name
        }
    }
}

extension Cloudflare.PostureFindingInstanceExportOrderFilterRequest.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingInstanceExportOrderFilterRequest.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asset.name": .assetName
            case "affliction_date": .afflictionDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assetName: "asset.name"
        case .afflictionDate: "affliction_date"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingInstanceExportOrderFilterRequest {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Cloudflare.PostureFindingInstanceExportOrderFilterRequest {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assetName
        case afflictionDate
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var perPage: Int64?
        public var previous: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var totalCount: Int64?

        public init(
            count: Int64? = nil,
            cursor: String? = nil,
            next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            previous: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            totalCount: Int64? = nil
        ) {
            self.count = count
            self.cursor = cursor
            self.next = next
            self.page = page
            self.perPage = perPage
            self.previous = previous
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureDeletePolicyResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationJobsExportOrderFilterRequest: Hashable, Sendable, JSON.Coded {
        public var direction: Cloudflare.PostureRemediationJobsExportOrderFilterRequest.Direction
        public var name: Cloudflare.PostureRemediationJobsExportOrderFilterRequest.Name

        public init(direction: Cloudflare.PostureRemediationJobsExportOrderFilterRequest.Direction, name: Cloudflare.PostureRemediationJobsExportOrderFilterRequest.Name) {
            self.direction = direction
            self.name = name
        }
    }
}

extension Cloudflare.PostureRemediationJobsExportOrderFilterRequest.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureRemediationJobsExportOrderFilterRequest.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asset_name": .assetName
            case "finding_type_name": .findingTypeName
            case "integration_name": .integrationName
            case "status": .status
            case "last_updated_at": .lastUpdatedAt
            case "affliction_date": .afflictionDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assetName: "asset_name"
        case .findingTypeName: "finding_type_name"
        case .integrationName: "integration_name"
        case .status: "status"
        case .lastUpdatedAt: "last_updated_at"
        case .afflictionDate: "affliction_date"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureRemediationJobsExportOrderFilterRequest {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Cloudflare.PostureRemediationJobsExportOrderFilterRequest {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assetName
        case findingTypeName
        case integrationName
        case status
        case lastUpdatedAt
        case afflictionDate
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookHeaderInput: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare.PostureWebhookHeaderInput: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "key": key as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureEvaluateNewWebhookResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var statusCode: Int64
        public var success: Bool

        public init(message: String, statusCode: Int64, success: Bool) {
            self.message = message
            self.statusCode = statusCode
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhook: Hashable, Sendable, JSON.Coded {
        public var authenticationType: Cloudflare.PostureWebhook.AuthenticationType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var label: String
        public var status: Cloudflare.PostureWebhook.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: UInt32
        public var headers: [Cloudflare.PostureWebhook.Headers]?

        public init(
            authenticationType: Cloudflare.PostureWebhook.AuthenticationType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            label: String,
            status: Cloudflare.PostureWebhook.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: UInt32,
            headers: [Cloudflare.PostureWebhook.Headers]? = nil
        ) {
            self.authenticationType = authenticationType
            self.createdAt = createdAt
            self.destinationUrl = destinationUrl
            self.id = id
            self.label = label
            self.status = status
            self.updatedAt = updatedAt
            self.version = version
            self.headers = headers
        }
    }
}

extension Cloudflare.PostureWebhook.AuthenticationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Basic Auth": .basicAuth
            case "None": .none
            case "Bearer Auth": .bearerAuth
            case "Static Headers": .staticHeaders
            case "HMAC-Signing": .hmacSigning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicAuth: "Basic Auth"
        case .none: "None"
        case .bearerAuth: "Bearer Auth"
        case .staticHeaders: "Static Headers"
        case .hmacSigning: "HMAC-Signing"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureWebhook.Headers: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "key": key as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.PostureWebhook.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureWebhook {
    public enum AuthenticationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicAuth
        case none
        case bearerAuth
        case staticHeaders
        case hmacSigning
        case other(String)
    }
}

extension Cloudflare.PostureWebhook {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare.PostureWebhook {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
