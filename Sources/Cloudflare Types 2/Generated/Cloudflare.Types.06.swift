public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    public enum DlpAddinAuth: Hashable, Sendable, JSON.Coded {
        indirect case org(Cloudflare.DlpAddinAuth.Org)
        indirect case noAuth(Cloudflare.DlpAddinAuth.NoAuth)
        case other(JSON)
    }
}

extension Cloudflare.DlpAddinAuth.Org.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpAddinAuth.Org {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case org = "Org"
    }
}

extension Cloudflare.DlpAddinAuth.NoAuth.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.DlpAddinAuth.NoAuth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noAuth = "NoAuth"
    }
}

extension Cloudflare.DlpAddinAuth {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("Org") { return .org(try Cloudflare.DlpAddinAuth.Org.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("NoAuth") { return .noAuth(try Cloudflare.DlpAddinAuth.NoAuth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try Cloudflare.DlpAddinAuth.Org.coder.json(value)
                case .noAuth(let value): try Cloudflare.DlpAddinAuth.NoAuth.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DlpAddinAuth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var allowedMicrosoftOrganizations: [String]
        public let type: Cloudflare.DlpAddinAuth.Org.TypeValue

        public init(allowedMicrosoftOrganizations: [String]) {
            self.allowedMicrosoftOrganizations = allowedMicrosoftOrganizations
            self.type = .org
        }

        private init(allowedMicrosoftOrganizations: [String], type: Cloudflare.DlpAddinAuth.Org.TypeValue) {
            self.allowedMicrosoftOrganizations = allowedMicrosoftOrganizations
            self.type = type
        }
    }
}

extension Cloudflare.DlpAddinAuth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoAuth: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.DlpAddinAuth.NoAuth.TypeValue

        public init() {
            self.type = .noAuth
        }

        private init(type: Cloudflare.DlpAddinAuth.NoAuth.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpPattern: Hashable, Sendable, JSON.Coded {
        public var regex: String
        public var validation: String?

        public init(regex: String, validation: String? = nil) {
            self.regex = regex
            self.validation = validation
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpIntegrationEntry: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.profileId = profileId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpLimits: Hashable, Sendable, JSON.Coded {
        public var maxCustomRegexEntries: Int64
        public var maxDatasetCells: Int64
        public var maxDocumentFingerprints: Int64
        public var usedCustomRegexEntries: Int64
        public var usedDatasetCells: Int64
        public var usedDocumentFingerprints: Int64

        public init(maxCustomRegexEntries: Int64, maxDatasetCells: Int64, maxDocumentFingerprints: Int64, usedCustomRegexEntries: Int64, usedDatasetCells: Int64, usedDocumentFingerprints: Int64) {
            self.maxCustomRegexEntries = maxCustomRegexEntries
            self.maxDatasetCells = maxDatasetCells
            self.maxDocumentFingerprints = maxDocumentFingerprints
            self.usedCustomRegexEntries = usedCustomRegexEntries
            self.usedDatasetCells = usedDatasetCells
            self.usedDocumentFingerprints = usedDocumentFingerprints
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpRegexValidationResult: Hashable, Sendable, JSON.Coded {
        public var valid: Bool

        public init(valid: Bool) {
            self.valid = valid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpPayloadLogSetting: Hashable, Sendable, JSON.Coded {
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var maskingLevel: Cloudflare.DlpPayloadLogSetting.MaskingLevel?
        public var publicKey: String?

        public init(updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, maskingLevel: Cloudflare.DlpPayloadLogSetting.MaskingLevel? = nil, publicKey: String? = nil) {
            self.updatedAt = updatedAt
            self.maskingLevel = maskingLevel
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare.DlpPayloadLogSetting.MaskingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "clear": .clear
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .clear: "clear"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpPayloadLogSetting {
    public enum MaskingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case clear
        case `default`
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSkipConfig: Hashable, Sendable, JSON.Coded {
        public var files: Bool

        public init(files: Bool) {
            self.files = files
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewSharedEntry: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(enabled: Bool, entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.enabled = enabled
            self.entryId = entryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSharedEntryUpdate: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(enabled: Bool, entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.enabled = enabled
            self.entryId = entryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpPredefinedProfileEntryUpdate: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(enabled: Bool, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityLevelOrder: Hashable, Sendable, JSON.Coded {
        public var levelIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(levelIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.levelIds = levelIds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityLevel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewSensitivityLevel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityGroupLevelUpdate: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(description: String? = nil, name: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.description = description
            self.name = name
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpProximityWord: Hashable, Sendable, JSON.Coded {
        public var weight: Cloudflare.DlpProximityWord.Weight
        public var word: String

        public init(weight: Cloudflare.DlpProximityWord.Weight, word: String) {
            self.weight = weight
            self.word = word
        }
    }
}

extension Cloudflare.DlpProximityWord.Weight {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strong": .strong
            case "moderate": .moderate
            case "weak": .weak
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "strong"
        case .moderate: "moderate"
        case .weak: "weak"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpProximityWord {
    public enum Weight: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case moderate
        case weak
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpWorkerValidatorStatus: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.DlpWorkerValidatorStatus.Status

        public init(status: Cloudflare.DlpWorkerValidatorStatus.Status) {
            self.status = status
        }
    }
}

extension Cloudflare.DlpWorkerValidatorStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "worker_not_found": .workerNotFound
            case "worker_error": .workerError
            case "configured": .configured
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workerNotFound: "worker_not_found"
        case .workerError: "worker_error"
        case .configured: "configured"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DlpWorkerValidatorStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workerNotFound
        case workerError
        case configured
        case active
        case other(String)
    }
}

extension Cloudflare {
    public enum DlpWorkerDefault: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case veto(String)
        case other(JSON)
    }
}

extension Cloudflare.DlpWorkerDefault {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("veto")].contains(json) { return .veto(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .veto(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsAnalyticsReportBytime: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.DnsAnalyticsReportBytime.Data]
        public var dataLag: Double
        public var max: JSON
        public var min: JSON
        public var query: Cloudflare.DnsAnalyticsReportBytime.Query
        public var rows: Double
        public var totals: JSON
        public var timeIntervals: [[Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]]

        public init(
            data: [Cloudflare.DnsAnalyticsReportBytime.Data],
            dataLag: Double,
            max: JSON,
            min: JSON,
            query: Cloudflare.DnsAnalyticsReportBytime.Query,
            rows: Double,
            totals: JSON,
            timeIntervals: [[Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]]
        ) {
            self.data = data
            self.dataLag = dataLag
            self.max = max
            self.min = min
            self.query = query
            self.rows = rows
            self.totals = totals
            self.timeIntervals = timeIntervals
        }
    }
}

extension Cloudflare.DnsAnalyticsReportBytime.Query.TimeDelta {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "auto": .auto
            case "year": .year
            case "quarter": .quarter
            case "month": .month
            case "week": .week
            case "day": .day
            case "hour": .hour
            case "dekaminute": .dekaminute
            case "minute": .minute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .auto: "auto"
        case .year: "year"
        case .quarter: "quarter"
        case .month: "month"
        case .week: "week"
        case .day: "day"
        case .hour: "hour"
        case .dekaminute: "dekaminute"
        case .minute: "minute"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsAnalyticsReportBytime.Query {
    public enum TimeDelta: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case auto
        case year
        case quarter
        case month
        case week
        case day
        case hour
        case dekaminute
        case minute
        case other(String)
    }
}

extension Cloudflare.DnsAnalyticsReportBytime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var metrics: [[Double]]
        public var dimensions: [String]?

        public init(metrics: [[Double]], dimensions: [String]? = nil) {
            self.metrics = metrics
            self.dimensions = dimensions
        }
    }
}

extension Cloudflare.DnsAnalyticsReportBytime {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var dimensions: [String]
        public var limit: Int64
        public var metrics: [String]
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timeDelta: Cloudflare.DnsAnalyticsReportBytime.Query.TimeDelta
        public var filters: String?
        public var sort: [String]?

        public init(
            dimensions: [String],
            limit: Int64,
            metrics: [String],
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timeDelta: Cloudflare.DnsAnalyticsReportBytime.Query.TimeDelta,
            filters: String? = nil,
            sort: [String]? = nil
        ) {
            self.dimensions = dimensions
            self.limit = limit
            self.metrics = metrics
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
            self.filters = filters
            self.sort = sort
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsFirewallAttackMitigation: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var onlyWhenUpstreamUnhealthy: Bool?

        public init(enabled: Bool? = nil, onlyWhenUpstreamUnhealthy: Bool? = nil) {
            self.enabled = enabled
            self.onlyWhenUpstreamUnhealthy = onlyWhenUpstreamUnhealthy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetCreateMember: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ipCount: Int64?

        public init(name: String, ipCount: Int64? = nil) {
            self.name = name
            self.ipCount = ipCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityCursorResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var next: String?
        public var page: Int64?
        public var previous: String?

        public init(count: Int64, perPage: Int64, totalCount: Int64, next: String? = nil, page: Int64? = nil, previous: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.totalCount = totalCount
            self.next = next
            self.page = page
            self.previous = previous
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityBulkSearchParams: Hashable, Sendable, JSON.Coded {
        public var actionLog: Bool?
        public var alertId: String?
        public var deliveryStatus: Cloudflare.EmailSecurityBulkSearchParams.DeliveryStatus?
        public var detectionsOnly: Bool?
        public var domain: String?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exactSubject: String?
        public var finalDisposition: Cloudflare.EmailSecurityBulkSearchParams.FinalDisposition?
        public var messageAction: Cloudflare.EmailSecurityBulkSearchParams.MessageAction?
        public var messageId: String?
        public var metric: String?
        public var query: String?
        public var recipient: String?
        public var sender: String?
        public var smtpHeloIp: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subject: String?
        public var submissions: Bool?

        public init(
            actionLog: Bool? = nil,
            alertId: String? = nil,
            deliveryStatus: Cloudflare.EmailSecurityBulkSearchParams.DeliveryStatus? = nil,
            detectionsOnly: Bool? = nil,
            domain: String? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exactSubject: String? = nil,
            finalDisposition: Cloudflare.EmailSecurityBulkSearchParams.FinalDisposition? = nil,
            messageAction: Cloudflare.EmailSecurityBulkSearchParams.MessageAction? = nil,
            messageId: String? = nil,
            metric: String? = nil,
            query: String? = nil,
            recipient: String? = nil,
            sender: String? = nil,
            smtpHeloIp: String? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subject: String? = nil,
            submissions: Bool? = nil
        ) {
            self.actionLog = actionLog
            self.alertId = alertId
            self.deliveryStatus = deliveryStatus
            self.detectionsOnly = detectionsOnly
            self.domain = domain
            self.end = end
            self.exactSubject = exactSubject
            self.finalDisposition = finalDisposition
            self.messageAction = messageAction
            self.messageId = messageId
            self.metric = metric
            self.query = query
            self.recipient = recipient
            self.sender = sender
            self.smtpHeloIp = smtpHeloIp
            self.start = start
            self.subject = subject
            self.submissions = submissions
        }
    }
}

extension Cloudflare.EmailSecurityBulkSearchParams.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delivered": .delivered
            case "moved": .moved
            case "quarantined": .quarantined
            case "rejected": .rejected
            case "deferred": .deferred
            case "bounced": .bounced
            case "queued": .queued
            case "move_failed": .moveFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivered: "delivered"
        case .moved: "moved"
        case .quarantined: "quarantined"
        case .rejected: "rejected"
        case .deferred: "deferred"
        case .bounced: "bounced"
        case .queued: "queued"
        case .moveFailed: "move_failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkSearchParams.FinalDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkSearchParams.MessageAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "QUARANTINE_RELEASED": .quarantineReleased
            case "MOVED": .moved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .quarantineReleased: "QUARANTINE_RELEASED"
        case .moved: "MOVED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkSearchParams {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivered
        case moved
        case quarantined
        case rejected
        case deferred
        case bounced
        case queued
        case moveFailed
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkSearchParams {
    public enum FinalDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkSearchParams {
    public enum MessageAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case quarantineReleased
        case moved
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMoveResponseItem: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var destination: String?
        public var itemCount: Int64?
        public var messageId: String?
        public var operation: String?
        public var recipient: String?
        public var status: String?

        public init(
            success: Bool,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            destination: String? = nil,
            itemCount: Int64? = nil,
            messageId: String? = nil,
            operation: String? = nil,
            recipient: String? = nil,
            status: String? = nil
        ) {
            self.success = success
            self.completedAt = completedAt
            self.completedTimestamp = completedTimestamp
            self.destination = destination
            self.itemCount = itemCount
            self.messageId = messageId
            self.operation = operation
            self.recipient = recipient
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMessagePreview: Hashable, Sendable, JSON.Coded {
        public var screenshot: String

        public init(screenshot: String) {
            self.screenshot = screenshot
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityReleaseResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var delivered: [String]?
        public var failed: [String]?
        public var postfixId: String?
        public var undelivered: [String]?

        public init(id: String, delivered: [String]? = nil, failed: [String]? = nil, postfixId: String? = nil, undelivered: [String]? = nil) {
            self.id = id
            self.delivered = delivered
            self.failed = failed
            self.postfixId = postfixId
            self.undelivered = undelivered
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityActionEntry: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.EmailSecurityActionEntry.Operation
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: Cloudflare.EmailSecurityActionEntry.Properties?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var success: Bool?

        public init(
            operation: Cloudflare.EmailSecurityActionEntry.Operation,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            properties: Cloudflare.EmailSecurityActionEntry.Properties? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            success: Bool? = nil
        ) {
            self.operation = operation
            self.completedAt = completedAt
            self.properties = properties
            self.startedAt = startedAt
            self.status = status
            self.success = success
        }
    }
}

extension Cloudflare.EmailSecurityActionEntry.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "QUARANTINE_RELEASE": .quarantineRelease
            case "SUBMISSION": .submission
            case "MOVE": .move
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .quarantineRelease: "QUARANTINE_RELEASE"
        case .submission: "SUBMISSION"
        case .move: "MOVE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityActionEntry {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case quarantineRelease
        case submission
        case move
        case other(String)
    }
}

extension Cloudflare.EmailSecurityActionEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var folder: String?
        public var requestedBy: String?
        public var requestedDisposition: String?
        public var service: String?
        public var submissionId: String?
        public var submissionType: String?

        public init(folder: String? = nil, requestedBy: String? = nil, requestedDisposition: String? = nil, service: String? = nil, submissionId: String? = nil, submissionType: String? = nil) {
            self.folder = folder
            self.requestedBy = requestedBy
            self.requestedDisposition = requestedDisposition
            self.service = service
            self.submissionId = submissionId
            self.submissionType = submissionType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMessageRaw: Hashable, Sendable, JSON.Coded {
        public var raw: String

        public init(raw: String) {
            self.raw = raw
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityCreateAllowPolicy: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isAcceptableSender: Bool
        public var isExemptRecipient: Bool
        public var isRegex: Bool
        public var isTrustedSender: Bool
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pattern: String
        public var patternType: Cloudflare.EmailSecurityCreateAllowPolicy.PatternType
        public var verifySender: Bool
        public var comments: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRecipient: Bool?
        public var isSender: Bool?
        public var isSpoof: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isAcceptableSender: Bool,
            isExemptRecipient: Bool,
            isRegex: Bool,
            isTrustedSender: Bool,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pattern: String,
            patternType: Cloudflare.EmailSecurityCreateAllowPolicy.PatternType,
            verifySender: Bool,
            comments: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isRecipient: Bool? = nil,
            isSender: Bool? = nil,
            isSpoof: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.isAcceptableSender = isAcceptableSender
            self.isExemptRecipient = isExemptRecipient
            self.isRegex = isRegex
            self.isTrustedSender = isTrustedSender
            self.lastModified = lastModified
            self.pattern = pattern
            self.patternType = patternType
            self.verifySender = verifySender
            self.comments = comments
            self.expiresAt = expiresAt
            self.isRecipient = isRecipient
            self.isSender = isSender
            self.isSpoof = isSpoof
            self.modifiedAt = modifiedAt
        }
    }
}

extension Cloudflare.EmailSecurityCreateAllowPolicy.PatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "DOMAIN": .domain
            case "IP": .ip
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .domain: "DOMAIN"
        case .ip: "IP"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityCreateAllowPolicy {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedAllowPolicy: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityAllowPolicy: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comments: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isAcceptableSender: Bool?
        public var isExemptRecipient: Bool?
        public var isRecipient: Bool?
        public var isRegex: Bool?
        public var isSender: Bool?
        public var isSpoof: Bool?
        public var isTrustedSender: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?
        public var patternType: Cloudflare.EmailSecurityAllowPolicy.PatternType?
        public var verifySender: Bool?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comments: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isAcceptableSender: Bool? = nil,
            isExemptRecipient: Bool? = nil,
            isRecipient: Bool? = nil,
            isRegex: Bool? = nil,
            isSender: Bool? = nil,
            isSpoof: Bool? = nil,
            isTrustedSender: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil,
            patternType: Cloudflare.EmailSecurityAllowPolicy.PatternType? = nil,
            verifySender: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.lastModified = lastModified
            self.comments = comments
            self.expiresAt = expiresAt
            self.isAcceptableSender = isAcceptableSender
            self.isExemptRecipient = isExemptRecipient
            self.isRecipient = isRecipient
            self.isRegex = isRegex
            self.isSender = isSender
            self.isSpoof = isSpoof
            self.isTrustedSender = isTrustedSender
            self.modifiedAt = modifiedAt
            self.pattern = pattern
            self.patternType = patternType
            self.verifySender = verifySender
        }
    }
}

extension Cloudflare.EmailSecurityAllowPolicy.PatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "DOMAIN": .domain
            case "IP": .ip
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .domain: "DOMAIN"
        case .ip: "IP"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityAllowPolicy {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}
