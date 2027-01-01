public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Coder
import Coder_Macros
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMessageDetails: Hashable, Sendable, JSON.Coded {
        public var actionLog: [Cloudflare.EmailSecurityActionLogEntry]
        public var clientRecipients: [String]
        public var detectionReasons: [String]
        public var id: String
        public var isPhishSubmission: Bool
        public var isQuarantined: Bool
        public var postfixId: String
        public var properties: Cloudflare.EmailSecurityMessageDetails.Properties
        public var ts: String
        public var alertId: String?
        public var deliveryMode: Cloudflare.EmailSecurityMessageDetails.DeliveryMode?
        public var deliveryStatus: [Cloudflare.EmailSecurityMessageDetails.DeliveryStatus]?
        public var edfHash: String?
        public var envelopeFrom: String?
        public var envelopeTo: [String]?
        public var finalDisposition: Cloudflare.EmailSecurityMessageDetails.FinalDisposition?
        public var findings: [Cloudflare.EmailSecurityMessageDetails.Findings]?
        public var from: String?
        public var fromName: String?
        public var htmltextStructureHash: String?
        public var messageId: String?
        public var postDeliveryOperations: [Cloudflare.EmailSecurityMessageDetails.PostDeliveryOperations]?
        public var postfixIdOutbound: String?
        public var replyto: String?
        public var scannedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sentDate: String?
        public var smtpHeloServerIp: String?
        public var smtpPreviousHopIp: String?
        public var subject: String?
        public var threatCategories: [String]?
        public var to: [String]?
        public var toName: [String]?
        public var validation: Cloudflare.EmailSecurityMessageDetails.Validation?
        public var xOriginatingIp: String?

        @inline(never)
        public init(
            actionLog: [Cloudflare.EmailSecurityActionLogEntry],
            clientRecipients: [String],
            detectionReasons: [String],
            id: String,
            isPhishSubmission: Bool,
            isQuarantined: Bool,
            postfixId: String,
            properties: Cloudflare.EmailSecurityMessageDetails.Properties,
            ts: String,
            alertId: String? = nil,
            deliveryMode: Cloudflare.EmailSecurityMessageDetails.DeliveryMode? = nil,
            deliveryStatus: [Cloudflare.EmailSecurityMessageDetails.DeliveryStatus]? = nil,
            edfHash: String? = nil,
            envelopeFrom: String? = nil,
            envelopeTo: [String]? = nil,
            finalDisposition: Cloudflare.EmailSecurityMessageDetails.FinalDisposition? = nil,
            findings: [Cloudflare.EmailSecurityMessageDetails.Findings]? = nil,
            from: String? = nil,
            fromName: String? = nil,
            htmltextStructureHash: String? = nil,
            messageId: String? = nil,
            postDeliveryOperations: [Cloudflare.EmailSecurityMessageDetails.PostDeliveryOperations]? = nil,
            postfixIdOutbound: String? = nil,
            replyto: String? = nil,
            scannedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sentDate: String? = nil,
            smtpHeloServerIp: String? = nil,
            smtpPreviousHopIp: String? = nil,
            subject: String? = nil,
            threatCategories: [String]? = nil,
            to: [String]? = nil,
            toName: [String]? = nil,
            validation: Cloudflare.EmailSecurityMessageDetails.Validation? = nil,
            xOriginatingIp: String? = nil
        ) {
            self.actionLog = actionLog
            self.clientRecipients = clientRecipients
            self.detectionReasons = detectionReasons
            self.id = id
            self.isPhishSubmission = isPhishSubmission
            self.isQuarantined = isQuarantined
            self.postfixId = postfixId
            self.properties = properties
            self.ts = ts
            self.alertId = alertId
            self.deliveryMode = deliveryMode
            self.deliveryStatus = deliveryStatus
            self.edfHash = edfHash
            self.envelopeFrom = envelopeFrom
            self.envelopeTo = envelopeTo
            self.finalDisposition = finalDisposition
            self.findings = findings
            self.from = from
            self.fromName = fromName
            self.htmltextStructureHash = htmltextStructureHash
            self.messageId = messageId
            self.postDeliveryOperations = postDeliveryOperations
            self.postfixIdOutbound = postfixIdOutbound
            self.replyto = replyto
            self.scannedAt = scannedAt
            self.sentAt = sentAt
            self.sentDate = sentDate
            self.smtpHeloServerIp = smtpHeloServerIp
            self.smtpPreviousHopIp = smtpPreviousHopIp
            self.subject = subject
            self.threatCategories = threatCategories
            self.to = to
            self.toName = toName
            self.validation = validation
            self.xOriginatingIp = xOriginatingIp
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetails.DeliveryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT": .direct
            case "BCC": .bcc
            case "JOURNAL": .journal
            case "REVIEW_SUBMISSION": .reviewSubmission
            case "DMARC_UNVERIFIED": .dmarcUnverified
            case "DMARC_FAILURE_REPORT": .dmarcFailureReport
            case "DMARC_AGGREGATE_REPORT": .dmarcAggregateReport
            case "THREAT_INTEL_SUBMISSION": .threatIntelSubmission
            case "SIMULATION_SUBMISSION": .simulationSubmission
            case "API": .api
            case "RETRO_SCAN": .retroScan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "DIRECT"
        case .bcc: "BCC"
        case .journal: "JOURNAL"
        case .reviewSubmission: "REVIEW_SUBMISSION"
        case .dmarcUnverified: "DMARC_UNVERIFIED"
        case .dmarcFailureReport: "DMARC_FAILURE_REPORT"
        case .dmarcAggregateReport: "DMARC_AGGREGATE_REPORT"
        case .threatIntelSubmission: "THREAT_INTEL_SUBMISSION"
        case .simulationSubmission: "SIMULATION_SUBMISSION"
        case .api: "API"
        case .retroScan: "RETRO_SCAN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetails.DeliveryStatus {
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

extension Cloudflare.EmailSecurityMessageDetails.FinalDisposition {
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

extension Cloudflare.EmailSecurityMessageDetails.Findings.Detection {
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

extension Cloudflare.EmailSecurityMessageDetails.Findings {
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

extension Cloudflare.EmailSecurityMessageDetails.PostDeliveryOperations {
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

extension Cloudflare.EmailSecurityMessageDetails.Properties.AllowlistedPatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "quarantine_release": .quarantineRelease
            case "acceptable_sender": .acceptableSender
            case "allowed_sender": .allowedSender
            case "allowed_recipient": .allowedRecipient
            case "domain_similarity": .domainSimilarity
            case "domain_recency": .domainRecency
            case "managed_acceptable_sender": .managedAcceptableSender
            case "outbound_ndr": .outboundNdr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quarantineRelease: "quarantine_release"
        case .acceptableSender: "acceptable_sender"
        case .allowedSender: "allowed_sender"
        case .allowedRecipient: "allowed_recipient"
        case .domainSimilarity: "domain_similarity"
        case .domainRecency: "domain_recency"
        case .managedAcceptableSender: "managed_acceptable_sender"
        case .outboundNdr: "outbound_ndr"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetails.Properties.WhitelistedPatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "quarantine_release": .quarantineRelease
            case "acceptable_sender": .acceptableSender
            case "allowed_sender": .allowedSender
            case "allowed_recipient": .allowedRecipient
            case "domain_similarity": .domainSimilarity
            case "domain_recency": .domainRecency
            case "managed_acceptable_sender": .managedAcceptableSender
            case "outbound_ndr": .outboundNdr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quarantineRelease: "quarantine_release"
        case .acceptableSender: "acceptable_sender"
        case .allowedSender: "allowed_sender"
        case .allowedRecipient: "allowed_recipient"
        case .domainSimilarity: "domain_similarity"
        case .domainRecency: "domain_recency"
        case .managedAcceptableSender: "managed_acceptable_sender"
        case .outboundNdr: "outbound_ndr"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetails.Properties {
    public enum AllowlistedPatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quarantineRelease
        case acceptableSender
        case allowedSender
        case allowedRecipient
        case domainSimilarity
        case domainRecency
        case managedAcceptableSender
        case outboundNdr
        case other(String)
    }
}

extension Cloudflare.EmailSecurityMessageDetails.Properties {
    public enum WhitelistedPatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quarantineRelease
        case acceptableSender
        case allowedSender
        case allowedRecipient
        case domainSimilarity
        case domainRecency
        case managedAcceptableSender
        case outboundNdr
        case other(String)
    }
}

extension Cloudflare.EmailSecurityMessageDetails.Validation {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .emailSecurityValidation(try Cloudflare.EmailSecurityValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailSecurityValidation(let value): try Cloudflare.EmailSecurityValidation.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.EmailSecurityMessageDetails {
    public enum DeliveryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case reviewSubmission
        case dmarcUnverified
        case dmarcFailureReport
        case dmarcAggregateReport
        case threatIntelSubmission
        case simulationSubmission
        case api
        case retroScan
        case other(String)
    }
}

extension Cloudflare.EmailSecurityMessageDetails {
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

extension Cloudflare.EmailSecurityMessageDetails {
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

extension Cloudflare.EmailSecurityMessageDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Findings: Hashable, Sendable, JSON.Coded {
        public var attachment: String?
        public var detail: String?
        public var detection: Cloudflare.EmailSecurityMessageDetails.Findings.Detection?
        public var field: String?
        public var name: String?
        public var portion: String?
        public var reason: String?
        public var score: Double?
        public var value: String?

        public init(
            attachment: String? = nil,
            detail: String? = nil,
            detection: Cloudflare.EmailSecurityMessageDetails.Findings.Detection? = nil,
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

extension Cloudflare.EmailSecurityMessageDetails {
    public enum PostDeliveryOperations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case quarantineRelease
        case submission
        case move
        case other(String)
    }
}

extension Cloudflare.EmailSecurityMessageDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var allowlistedPattern: String?
        public var allowlistedPatternType: Cloudflare.EmailSecurityMessageDetails.Properties.AllowlistedPatternType?
        public var blocklistedMessage: Bool?
        public var blocklistedPattern: String?
        public var whitelistedPatternType: Cloudflare.EmailSecurityMessageDetails.Properties.WhitelistedPatternType?

        public init(
            allowlistedPattern: String? = nil,
            allowlistedPatternType: Cloudflare.EmailSecurityMessageDetails.Properties.AllowlistedPatternType? = nil,
            blocklistedMessage: Bool? = nil,
            blocklistedPattern: String? = nil,
            whitelistedPatternType: Cloudflare.EmailSecurityMessageDetails.Properties.WhitelistedPatternType? = nil
        ) {
            self.allowlistedPattern = allowlistedPattern
            self.allowlistedPatternType = allowlistedPatternType
            self.blocklistedMessage = blocklistedMessage
            self.blocklistedPattern = blocklistedPattern
            self.whitelistedPatternType = whitelistedPatternType
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetails {
    public enum Validation: Hashable, Sendable, JSON.Coded {
        indirect case emailSecurityValidation(Cloudflare.EmailSecurityValidation)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityPhishGuardReport: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var disposition: Cloudflare.EmailSecurityPhishGuardReport.Disposition
        public var fields: Cloudflare.EmailSecurityPhishGuardReport.Fields
        public var id: Int64
        public var priority: String
        public var title: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [Cloudflare.EmailSecurityPhishGuardReportTag]?
        public var ts: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            content: String,
            disposition: Cloudflare.EmailSecurityPhishGuardReport.Disposition,
            fields: Cloudflare.EmailSecurityPhishGuardReport.Fields,
            id: Int64,
            priority: String,
            title: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [Cloudflare.EmailSecurityPhishGuardReportTag]? = nil,
            ts: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.content = content
            self.disposition = disposition
            self.fields = fields
            self.id = id
            self.priority = priority
            self.title = title
            self.createdAt = createdAt
            self.tags = tags
            self.ts = ts
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.EmailSecurityPhishGuardReport.Disposition {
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

extension Cloudflare.EmailSecurityPhishGuardReport {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.EmailSecurityPhishGuardReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var to: [String]
        public var from: String?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var postfixId: String?
        public var ts: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            to: [String],
            from: String? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            postfixId: String? = nil,
            ts: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.to = to
            self.from = from
            self.occurredAt = occurredAt
            self.postfixId = postfixId
            self.ts = ts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleAction]
        public var matchers: [Cloudflare.EmailRuleMatcher]
        public var enabled: Bool?

        public init(actions: [Cloudflare.EmailRuleAction], matchers: [Cloudflare.EmailRuleMatcher], enabled: Bool? = nil) {
            self.actions = actions
            self.matchers = matchers
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingAccountSendBuilderReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.EmailSendingEmailSendResponse
        public let success: Cloudflare.EmailSendingAccountSendBuilderReply.Success
        public var resultInfo: Cloudflare.EmailSendingAccountSendBuilderReply.ResultInfo?

        public init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.EmailSendingEmailSendResponse,
            resultInfo: Cloudflare.EmailSendingAccountSendBuilderReply.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.EmailSendingEmailSendResponse,
            success: Cloudflare.EmailSendingAccountSendBuilderReply.Success,
            resultInfo: Cloudflare.EmailSendingAccountSendBuilderReply.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.EmailSendingAccountSendBuilderReply.Success {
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

extension Cloudflare.EmailSendingAccountSendBuilderReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var cursor: String?
        public var page: Int64?

        public init(count: Int64, perPage: Int64, totalCount: Int64, cursor: String? = nil, page: Int64? = nil) {
            self.count = count
            self.perPage = perPage
            self.totalCount = totalCount
            self.cursor = cursor
            self.page = page
        }
    }
}

extension Cloudflare.EmailSendingAccountSendBuilderReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum FirewallConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case firewallIpConfiguration(Cloudflare.FirewallIpConfiguration)
        indirect case firewallIpv6Configuration(Cloudflare.FirewallIpv6Configuration)
        indirect case firewallCidrConfiguration(Cloudflare.FirewallCidrConfiguration)
        indirect case firewallAsnConfiguration(Cloudflare.FirewallAsnConfiguration)
        indirect case firewallCountryConfiguration(Cloudflare.FirewallCountryConfiguration)
        case other(JSON)
    }
}

extension Cloudflare.FirewallConfiguration {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallIpConfiguration(try Cloudflare.FirewallIpConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallIpv6Configuration(try Cloudflare.FirewallIpv6Configuration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallCidrConfiguration(try Cloudflare.FirewallCidrConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .firewallAsnConfiguration(try Cloudflare.FirewallAsnConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .firewallCountryConfiguration(try Cloudflare.FirewallCountryConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallIpConfiguration(let value): try Cloudflare.FirewallIpConfiguration.coder.json(value)
                case .firewallIpv6Configuration(let value): try Cloudflare.FirewallIpv6Configuration.coder.json(value)
                case .firewallCidrConfiguration(let value): try Cloudflare.FirewallCidrConfiguration.coder.json(value)
                case .firewallAsnConfiguration(let value): try Cloudflare.FirewallAsnConfiguration.coder.json(value)
                case .firewallCountryConfiguration(let value): try Cloudflare.FirewallCountryConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct FirewallApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.FirewallApiResponseSingleId.Success
        public var result: Cloudflare.FirewallApiResponseSingleId.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallApiResponseSingleId.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.FirewallApiResponseSingleId.Success,
            result: Cloudflare.FirewallApiResponseSingleId.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.FirewallApiResponseSingleId.Success {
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

extension Cloudflare.FirewallApiResponseSingleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare.FirewallApiResponseSingleId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallPayloadLoggingKeyResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallPayloadLoggingKey
        public let success: Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallPayloadLoggingKey) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.FirewallPayloadLoggingKey,
            success: Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallPayloadLoggingKeyResponseSingle.Success {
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

extension Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipEvaluationResult: Hashable, Sendable, JSON.Coded {
        @Named("flagKey")
        public var flagKey: String
        public var reason: Cloudflare.FlagshipEvaluationResult.Reason
        public var variant: String
        public var metadata: [String: Cloudflare.FlagshipEvaluationResult.Metadata]?
        public var value: Cloudflare.FlagshipJsonValue?

        public init(
            flagKey: String,
            reason: Cloudflare.FlagshipEvaluationResult.Reason,
            variant: String,
            metadata: [String: Cloudflare.FlagshipEvaluationResult.Metadata]? = nil,
            value: Cloudflare.FlagshipJsonValue? = nil
        ) {
            self.flagKey = flagKey
            self.reason = reason
            self.variant = variant
            self.metadata = metadata
            self.value = value
        }
    }
}

extension Cloudflare.FlagshipEvaluationResult.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FlagshipEvaluationResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATIC": .`static`
            case "TARGETING_MATCH": .targetingMatch
            case "DEFAULT": .`default`
            case "DISABLED": .disabled
            case "SPLIT": .split
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "STATIC"
        case .targetingMatch: "TARGETING_MATCH"
        case .`default`: "DEFAULT"
        case .disabled: "DISABLED"
        case .split: "SPLIT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipEvaluationResult {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipEvaluationResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case targetingMatch
        case `default`
        case disabled
        case split
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipOfrepEvaluationSuccess: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var reason: Cloudflare.FlagshipOfrepEvaluationSuccess.Reason
        public var metadata: [String: Cloudflare.FlagshipOfrepEvaluationSuccess.Metadata]?
        public var value: Cloudflare.FlagshipJsonValue?
        public var variant: String?

        public init(
            key: String,
            reason: Cloudflare.FlagshipOfrepEvaluationSuccess.Reason,
            metadata: [String: Cloudflare.FlagshipOfrepEvaluationSuccess.Metadata]? = nil,
            value: Cloudflare.FlagshipJsonValue? = nil,
            variant: String? = nil
        ) {
            self.key = key
            self.reason = reason
            self.metadata = metadata
            self.value = value
            self.variant = variant
        }
    }
}

extension Cloudflare.FlagshipOfrepEvaluationSuccess.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FlagshipOfrepEvaluationSuccess.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATIC": .`static`
            case "TARGETING_MATCH": .targetingMatch
            case "DEFAULT": .`default`
            case "DISABLED": .disabled
            case "SPLIT": .split
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "STATIC"
        case .targetingMatch: "TARGETING_MATCH"
        case .`default`: "DEFAULT"
        case .disabled: "DISABLED"
        case .split: "SPLIT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipOfrepEvaluationSuccess {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipOfrepEvaluationSuccess {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case targetingMatch
        case `default`
        case disabled
        case split
        case other(String)
    }
}
