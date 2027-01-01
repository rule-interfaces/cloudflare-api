public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    public enum EmailSecurityBulkJobActionParams: Hashable, Sendable, JSON.Coded {
        indirect case move(Cloudflare.EmailSecurityBulkJobActionParams.Move)
        indirect case release(Cloudflare.EmailSecurityBulkJobActionParams.Release)
        case other(JSON)
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams.Move.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Inbox": .inbox
            case "JunkEmail": .junkEmail
            case "DeletedItems": .deletedItems
            case "RecoverableItemsDeletions": .recoverableItemsDeletions
            case "RecoverableItemsPurges": .recoverableItemsPurges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbox: "Inbox"
        case .junkEmail: "JunkEmail"
        case .deletedItems: "DeletedItems"
        case .recoverableItemsDeletions: "RecoverableItemsDeletions"
        case .recoverableItemsPurges: "RecoverableItemsPurges"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams.Move.ExpectedDisposition {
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

extension Cloudflare.EmailSecurityBulkJobActionParams.Move.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.EmailSecurityBulkJobActionParams.Move {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case junkEmail
        case deletedItems
        case recoverableItemsDeletions
        case recoverableItemsPurges
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams.Move {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.EmailSecurityBulkJobActionParams.Move {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case move = "MOVE"
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams.Release.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.EmailSecurityBulkJobActionParams.Release {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case release = "RELEASE"
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("MOVE") { return .move(try Cloudflare.EmailSecurityBulkJobActionParams.Move.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("RELEASE") { return .release(try Cloudflare.EmailSecurityBulkJobActionParams.Release.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .move(let value): try Cloudflare.EmailSecurityBulkJobActionParams.Move.coder.json(value)
                case .release(let value): try Cloudflare.EmailSecurityBulkJobActionParams.Release.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.EmailSecurityBulkJobActionParams.Move.Destination
        public let type: Cloudflare.EmailSecurityBulkJobActionParams.Move.TypeValue
        public var expectedDisposition: Cloudflare.EmailSecurityBulkJobActionParams.Move.ExpectedDisposition?

        public init(destination: Cloudflare.EmailSecurityBulkJobActionParams.Move.Destination, expectedDisposition: Cloudflare.EmailSecurityBulkJobActionParams.Move.ExpectedDisposition? = nil) {
            self.destination = destination
            self.expectedDisposition = expectedDisposition
            self.type = .move
        }

        private init(
            destination: Cloudflare.EmailSecurityBulkJobActionParams.Move.Destination,
            type: Cloudflare.EmailSecurityBulkJobActionParams.Move.TypeValue,
            expectedDisposition: Cloudflare.EmailSecurityBulkJobActionParams.Move.ExpectedDisposition?
        ) {
            self.destination = destination
            self.type = type
            self.expectedDisposition = expectedDisposition
        }
    }
}

extension Cloudflare.EmailSecurityBulkJobActionParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.EmailSecurityBulkJobActionParams.Release.TypeValue

        public init() {
            self.type = .release
        }

        private init(type: Cloudflare.EmailSecurityBulkJobActionParams.Release.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityAttachment: Hashable, Sendable, JSON.Coded {
        public var size: Int64
        public var contentType: String?
        public var detection: Cloudflare.EmailSecurityAttachment.Detection?
        public var encrypted: Bool?
        public var filename: String?
        public var md5: String?
        public var name: String?
        public var sha1: String?
        public var sha256: String?

        public init(
            size: Int64,
            contentType: String? = nil,
            detection: Cloudflare.EmailSecurityAttachment.Detection? = nil,
            encrypted: Bool? = nil,
            filename: String? = nil,
            md5: String? = nil,
            name: String? = nil,
            sha1: String? = nil,
            sha256: String? = nil
        ) {
            self.size = size
            self.contentType = contentType
            self.detection = detection
            self.encrypted = encrypted
            self.filename = filename
            self.md5 = md5
            self.name = name
            self.sha1 = sha1
            self.sha256 = sha256
        }
    }
}

extension Cloudflare.EmailSecurityAttachment.Detection {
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

extension Cloudflare.EmailSecurityAttachment {
    public enum Detection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityFinding: Hashable, Sendable, JSON.Coded {
        public var attachment: String?
        public var detail: String?
        public var detection: Cloudflare.EmailSecurityFinding.Detection?
        public var field: String?
        public var name: String?
        public var portion: String?
        public var reason: String?
        public var score: Double?
        public var value: String?

        public init(
            attachment: String? = nil,
            detail: String? = nil,
            detection: Cloudflare.EmailSecurityFinding.Detection? = nil,
            field: String? = nil,
            name: String? = nil,
            portion: String? = nil,
            reason: String? = nil,
            score: Double? = nil,
            value: String? = nil
        ) {
            self.attachment = attachment
            self.detail = detail
            self.detection = detection
            self.field = field
            self.name = name
            self.portion = portion
            self.reason = reason
            self.score = score
            self.value = value
        }
    }
}

extension Cloudflare.EmailSecurityFinding.Detection {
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

extension Cloudflare.EmailSecurityFinding {
    public enum Detection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMessageHeader: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var text: String?

        public init(href: String, text: String? = nil) {
            self.href = href
            self.text = text
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityThreatCategory: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        public var name: String?

        public init(description: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityValidation: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var dkim: Cloudflare.EmailSecurityValidation.Dkim?
        public var dmarc: Cloudflare.EmailSecurityValidation.Dmarc?
        public var spf: Cloudflare.EmailSecurityValidation.Spf?

        public init(
            comment: String? = nil,
            dkim: Cloudflare.EmailSecurityValidation.Dkim? = nil,
            dmarc: Cloudflare.EmailSecurityValidation.Dmarc? = nil,
            spf: Cloudflare.EmailSecurityValidation.Spf? = nil
        ) {
            self.comment = comment
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
        }
    }
}

extension Cloudflare.EmailSecurityValidation.Dkim {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "neutral": .neutral
            case "fail": .fail
            case "error": .error
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .neutral: "neutral"
        case .fail: "fail"
        case .error: "error"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityValidation.Dmarc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "neutral": .neutral
            case "fail": .fail
            case "error": .error
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .neutral: "neutral"
        case .fail: "fail"
        case .error: "error"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityValidation.Spf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "neutral": .neutral
            case "fail": .fail
            case "error": .error
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .neutral: "neutral"
        case .fail: "fail"
        case .error: "error"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityValidation {
    public enum Dkim: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case neutral
        case fail
        case error
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecurityValidation {
    public enum Dmarc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case neutral
        case fail
        case error
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecurityValidation {
    public enum Spf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case neutral
        case fail
        case error
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityActionLogEntry: Hashable, Sendable, JSON.Coded {
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var operation: Cloudflare.EmailSecurityActionLogEntry.Operation
        public var completedTimestamp: String?
        public var properties: Cloudflare.EmailSecurityActionLogEntry.Properties?
        public var status: String?

        public init(
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operation: Cloudflare.EmailSecurityActionLogEntry.Operation,
            completedTimestamp: String? = nil,
            properties: Cloudflare.EmailSecurityActionLogEntry.Properties? = nil,
            status: String? = nil
        ) {
            self.completedAt = completedAt
            self.operation = operation
            self.completedTimestamp = completedTimestamp
            self.properties = properties
            self.status = status
        }
    }
}

extension Cloudflare.EmailSecurityActionLogEntry.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOVE": .move
            case "RELEASE": .release
            case "RECLASSIFY": .reclassify
            case "SUBMISSION": .submission
            case "QUARANTINE_RELEASE": .quarantineRelease
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .move: "MOVE"
        case .release: "RELEASE"
        case .reclassify: "RECLASSIFY"
        case .submission: "SUBMISSION"
        case .quarantineRelease: "QUARANTINE_RELEASE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityActionLogEntry {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case move
        case release
        case reclassify
        case submission
        case quarantineRelease
        case preview
        case other(String)
    }
}

extension Cloudflare.EmailSecurityActionLogEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var folder: String?
        public var requestedBy: String?

        public init(folder: String? = nil, requestedBy: String? = nil) {
            self.folder = folder
            self.requestedBy = requestedBy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityPhishGuardReportTag: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var value: String

        public init(category: String, value: String) {
            self.category = category
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAddresses: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var id: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tag: String?
        public var verified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            id: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tag: String? = nil,
            verified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.created = created
            self.email = email
            self.id = id
            self.modified = modified
            self.tag = tag
            self.verified = verified
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingLimitsProperties: Hashable, Sendable, JSON.Coded {
        public var quota: Cloudflare.EmailSendingLimitsProperties.Quota?
        public var recipientMode: Cloudflare.EmailSendingLimitsProperties.RecipientMode?
        public var usage: Cloudflare.EmailSendingLimitsProperties.Usage?

        public init(
            quota: Cloudflare.EmailSendingLimitsProperties.Quota? = nil,
            recipientMode: Cloudflare.EmailSendingLimitsProperties.RecipientMode? = nil,
            usage: Cloudflare.EmailSendingLimitsProperties.Usage? = nil
        ) {
            self.quota = quota
            self.recipientMode = recipientMode
            self.usage = usage
        }
    }
}

extension Cloudflare.EmailSendingLimitsProperties.Quota.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "hour": .hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .hour: "hour"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSendingLimitsProperties.Quota {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case hour
        case other(String)
    }
}

extension Cloudflare.EmailSendingLimitsProperties.RecipientMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arbitrary": .arbitrary
            case "verified_only": .verifiedOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arbitrary: "arbitrary"
        case .verifiedOnly: "verified_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSendingLimitsProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quota: Hashable, Sendable, JSON.Coded {
        public var unit: Cloudflare.EmailSendingLimitsProperties.Quota.Unit?
        public var value: Int64?

        public init(unit: Cloudflare.EmailSendingLimitsProperties.Quota.Unit? = nil, value: Int64? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Cloudflare.EmailSendingLimitsProperties {
    public enum RecipientMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arbitrary
        case verifiedOnly
        case other(String)
    }
}

extension Cloudflare.EmailSendingLimitsProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var overQuota: Bool?
        public var resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sent: Int64?

        public init(overQuota: Bool? = nil, resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, sent: Int64? = nil) {
            self.overQuota = overQuota
            self.resetsAt = resetsAt
            self.sent = sent
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingEmailSendResponse: Hashable, Sendable, JSON.Coded {
        public var delivered: [String]
        public var messageId: String
        public var permanentBounces: [String]
        public var queued: [String]
        public var suppressedRecipients: [String]

        public init(delivered: [String], messageId: String, permanentBounces: [String], queued: [String], suppressedRecipients: [String]) {
            self.delivered = delivered
            self.messageId = messageId
            self.permanentBounces = permanentBounces
            self.queued = queued
            self.suppressedRecipients = suppressedRecipients
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsApiError: Hashable, Sendable, JSON.Coded {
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
    public struct EntitlementsApiMessage: Hashable, Sendable, JSON.Coded {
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
    public struct FirewallResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct FirewallIpConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallIpv6Configuration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallCidrConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallAsnConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallCountryConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallPayloadLoggingKey: Hashable, Sendable, JSON.Coded {
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreams: Hashable, Sendable, JSON.Coded {
        @Named("inactivityDelaySec")
        public var inactivityDelaySec: Int64
        public let type: Cloudflare.EventStreams.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(inactivityDelaySec: Int64, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.inactivityDelaySec = inactivityDelaySec
            self.url = url
            self.type = .sse
        }

        private init(inactivityDelaySec: Int64, type: Cloudflare.EventStreams.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.inactivityDelaySec = inactivityDelaySec
            self.type = type
            self.url = url
        }
    }
}

extension Cloudflare.EventStreams.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.EventStreams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sse
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipOfrepEvaluationFailure: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: Cloudflare.FlagshipOfrepEvaluationFailure.ErrorCode
        @Named("errorDetails")
        public var errorDetails: String?
        public var key: String?

        public init(errorCode: Cloudflare.FlagshipOfrepEvaluationFailure.ErrorCode, errorDetails: String? = nil, key: String? = nil) {
            self.errorCode = errorCode
            self.errorDetails = errorDetails
            self.key = key
        }
    }
}

extension Cloudflare.FlagshipOfrepEvaluationFailure.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVIDER_NOT_READY": .providerNotReady
            case "FLAG_NOT_FOUND": .flagNotFound
            case "PARSE_ERROR": .parseError
            case "TYPE_MISMATCH": .typeMismatch
            case "TARGETING_KEY_MISSING": .targetingKeyMissing
            case "INVALID_CONTEXT": .invalidContext
            case "GENERAL": .general
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .providerNotReady: "PROVIDER_NOT_READY"
        case .flagNotFound: "FLAG_NOT_FOUND"
        case .parseError: "PARSE_ERROR"
        case .typeMismatch: "TYPE_MISMATCH"
        case .targetingKeyMissing: "TARGETING_KEY_MISSING"
        case .invalidContext: "INVALID_CONTEXT"
        case .general: "GENERAL"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipOfrepEvaluationFailure {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case providerNotReady
        case flagNotFound
        case parseError
        case typeMismatch
        case targetingKeyMissing
        case invalidContext
        case general
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForensicCopy: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveCachingResponse: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var maxAge: Int64?
        public var staleWhileRevalidate: Int64?

        public init(disabled: Bool, maxAge: Int64? = nil, staleWhileRevalidate: Int64? = nil) {
            self.disabled = disabled
            self.maxAge = maxAge
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveCachingDisabled: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveCachingEnabled: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var maxAge: Int64?
        public var staleWhileRevalidate: Int64?

        public init(disabled: Bool? = nil, maxAge: Int64? = nil, staleWhileRevalidate: Int64? = nil) {
            self.disabled = disabled
            self.maxAge = maxAge
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamPermissionGroup: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meta: Cloudflare.IamPermissionGroup.Meta?
        public var name: String?

        public init(id: String, meta: Cloudflare.IamPermissionGroup.Meta? = nil, name: String? = nil) {
            self.id = id
            self.meta = meta
            self.name = name
        }
    }
}

extension Cloudflare.IamPermissionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var deprecated: String?
        public var description: String?
        public var editable: String?
        public var eolAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var label: String?
        public var scopes: String?
        public var visibility: String?

        public init(
            category: String? = nil,
            deprecated: String? = nil,
            description: String? = nil,
            editable: String? = nil,
            eolAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            label: String? = nil,
            scopes: String? = nil,
            visibility: String? = nil
        ) {
            self.category = category
            self.deprecated = deprecated
            self.description = description
            self.editable = editable
            self.eolAt = eolAt
            self.label = label
            self.scopes = scopes
            self.visibility = visibility
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCreateResourceGroupScopeScopeObject: Hashable, Sendable, JSON.Coded {
        public var key: JSON

        public init(key: JSON) {
            self.key = key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsPermissionsUpdate: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsCreateProviderResult: Hashable, Sendable, JSON.Coded {
        public var accountId: Int64
        public var name: String
        public var providerId: Int64

        public init(accountId: Int64, name: String, providerId: Int64) {
            self.accountId = accountId
            self.name = name
            self.providerId = providerId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsPermissionListItem: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        public var isAttributable: Bool?
        public var isDownloadable: Bool?
        public var isPublic: Bool?
        public var name: String?

        public init(description: String? = nil, id: Int64? = nil, isAttributable: Bool? = nil, isDownloadable: Bool? = nil, isPublic: Bool? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.isAttributable = isAttributable
            self.isDownloadable = isDownloadable
            self.isPublic = isPublic
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsUpdateFeed: Hashable, Sendable, JSON.Coded {
        public var fileId: Int64?
        public var filename: String?
        public var pollUrl: String?
        public var status: String?
        public var uploadId: Int64?

        public init(fileId: Int64? = nil, filename: String? = nil, pollUrl: String? = nil, status: String? = nil, uploadId: Int64? = nil) {
            self.fileId = fileId
            self.filename = filename
            self.pollUrl = pollUrl
            self.status = status
            self.uploadId = uploadId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsEnqueueUpload: Hashable, Sendable, JSON.Coded {
        public var pollUrl: String
        public var status: String
        public var uploadId: Int64

        public init(pollUrl: String, status: String, uploadId: Int64) {
            self.pollUrl = pollUrl
            self.status = status
            self.uploadId = uploadId
        }
    }
}
