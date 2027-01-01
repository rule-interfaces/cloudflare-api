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
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedTrustedDomain: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityTrustedDomain: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isRecent: Bool?
        public var isRegex: Bool?
        public var isSimilarity: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isRecent: Bool? = nil,
            isRegex: Bool? = nil,
            isSimilarity: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.id = id
            self.isRecent = isRecent
            self.isRegex = isRegex
            self.isSimilarity = isSimilarity
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.pattern = pattern
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityCreateUrlIgnorePattern: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var comments: String?

        public init(pattern: String, comments: String? = nil) {
            self.pattern = pattern
            self.comments = comments
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedUrlIgnorePattern: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityUrlIgnorePattern: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var pattern: String
        public var comments: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            pattern: String,
            comments: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.pattern = pattern
            self.comments = comments
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecuritySubmission: Hashable, Sendable, JSON.Coded {
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var submissionId: String
        public var customerStatus: Cloudflare.EmailSecuritySubmission.CustomerStatus?
        public var escalatedAs: Cloudflare.EmailSecuritySubmission.EscalatedAs?
        public var escalatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var escalatedBy: String?
        public var escalatedSubmissionId: String?
        public var originalDisposition: Cloudflare.EmailSecuritySubmission.OriginalDisposition?
        public var originalEdfHash: String?
        public var originalPostfixId: String?
        public var outcome: String?
        public var outcomeDisposition: Cloudflare.EmailSecuritySubmission.OutcomeDisposition?
        public var requestedBy: String?
        public var requestedDisposition: Cloudflare.EmailSecuritySubmission.RequestedDisposition?
        public var requestedTs: String?
        public var status: String?
        public var subject: String?
        public var type: Cloudflare.EmailSecuritySubmission.TypeValue?

        public init(
            requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            submissionId: String,
            customerStatus: Cloudflare.EmailSecuritySubmission.CustomerStatus? = nil,
            escalatedAs: Cloudflare.EmailSecuritySubmission.EscalatedAs? = nil,
            escalatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            escalatedBy: String? = nil,
            escalatedSubmissionId: String? = nil,
            originalDisposition: Cloudflare.EmailSecuritySubmission.OriginalDisposition? = nil,
            originalEdfHash: String? = nil,
            originalPostfixId: String? = nil,
            outcome: String? = nil,
            outcomeDisposition: Cloudflare.EmailSecuritySubmission.OutcomeDisposition? = nil,
            requestedBy: String? = nil,
            requestedDisposition: Cloudflare.EmailSecuritySubmission.RequestedDisposition? = nil,
            requestedTs: String? = nil,
            status: String? = nil,
            subject: String? = nil,
            type: Cloudflare.EmailSecuritySubmission.TypeValue? = nil
        ) {
            self.requestedAt = requestedAt
            self.submissionId = submissionId
            self.customerStatus = customerStatus
            self.escalatedAs = escalatedAs
            self.escalatedAt = escalatedAt
            self.escalatedBy = escalatedBy
            self.escalatedSubmissionId = escalatedSubmissionId
            self.originalDisposition = originalDisposition
            self.originalEdfHash = originalEdfHash
            self.originalPostfixId = originalPostfixId
            self.outcome = outcome
            self.outcomeDisposition = outcomeDisposition
            self.requestedBy = requestedBy
            self.requestedDisposition = requestedDisposition
            self.requestedTs = requestedTs
            self.status = status
            self.subject = subject
            self.type = type
        }
    }
}

extension Cloudflare.EmailSecuritySubmission.CustomerStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "escalated": .escalated
            case "reviewed": .reviewed
            case "unreviewed": .unreviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .escalated: "escalated"
        case .reviewed: "reviewed"
        case .unreviewed: "unreviewed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecuritySubmission.EscalatedAs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecuritySubmission.OriginalDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecuritySubmission.OutcomeDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecuritySubmission.RequestedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecuritySubmission.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Team": .team
            case "User": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "Team"
        case .user: "User"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecuritySubmission {
    public enum CustomerStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case escalated
        case reviewed
        case unreviewed
        case other(String)
    }
}

extension Cloudflare.EmailSecuritySubmission {
    public enum EscalatedAs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case suspicious
        case spoof
        case spam
        case bulk
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecuritySubmission {
    public enum OriginalDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case suspicious
        case spoof
        case spam
        case bulk
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecuritySubmission {
    public enum OutcomeDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case suspicious
        case spoof
        case spam
        case bulk
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecuritySubmission {
    public enum RequestedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case suspicious
        case spoof
        case spam
        case bulk
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecuritySubmission {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityReclassificationSubmission: Hashable, Sendable, JSON.Coded {
        public var alertId: String
        public var expectedDisposition: Cloudflare.EmailSecurityReclassificationSubmission.ExpectedDisposition
        public var escalatedSubmissionId: String?

        public init(alertId: String, expectedDisposition: Cloudflare.EmailSecurityReclassificationSubmission.ExpectedDisposition, escalatedSubmissionId: String? = nil) {
            self.alertId = alertId
            self.expectedDisposition = expectedDisposition
            self.escalatedSubmissionId = escalatedSubmissionId
        }
    }
}

extension Cloudflare.EmailSecurityReclassificationSubmission.ExpectedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityReclassificationSubmission {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case suspicious
        case spoof
        case spam
        case bulk
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMissedDetectionSubmission: Hashable, Sendable, JSON.Coded {
        public var expectedDisposition: Cloudflare.EmailSecurityMissedDetectionSubmission.ExpectedDisposition
        public var messageId: String
        public var postfixId: String
        public var recipientEmails: [String]
        public var emlContent: String?
        public var escalatedSubmissionId: String?

        public init(
            expectedDisposition: Cloudflare.EmailSecurityMissedDetectionSubmission.ExpectedDisposition,
            messageId: String,
            postfixId: String,
            recipientEmails: [String],
            emlContent: String? = nil,
            escalatedSubmissionId: String? = nil
        ) {
            self.expectedDisposition = expectedDisposition
            self.messageId = messageId
            self.postfixId = postfixId
            self.recipientEmails = recipientEmails
            self.emlContent = emlContent
            self.escalatedSubmissionId = escalatedSubmissionId
        }
    }
}

extension Cloudflare.EmailSecurityMissedDetectionSubmission.ExpectedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityMissedDetectionSubmission {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case suspicious
        case spoof
        case spam
        case bulk
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecuritySubmissionResult: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool
        public var id: String
        public var error: String?

        public init(accepted: Bool, id: String, error: String? = nil) {
            self.accepted = accepted
            self.id = id
            self.error = error
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingEmailInlineAttachment: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var contentId: String
        public let disposition: Cloudflare.EmailSendingEmailInlineAttachment.Disposition
        public var filename: String
        public var type: String

        public init(content: String, contentId: String, filename: String, type: String) {
            self.content = content
            self.contentId = contentId
            self.filename = filename
            self.type = type
            self.disposition = .inline
        }

        private init(content: String, contentId: String, disposition: Cloudflare.EmailSendingEmailInlineAttachment.Disposition, filename: String, type: String) {
            self.content = content
            self.contentId = contentId
            self.disposition = disposition
            self.filename = filename
            self.type = type
        }
    }
}

extension Cloudflare.EmailSendingEmailInlineAttachment.Disposition {
    public var description: String { rawValue }
}

extension Cloudflare.EmailSendingEmailInlineAttachment {
    public enum Disposition: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingEmailAttachment: Hashable, Sendable, JSON.Coded {
        public var content: String
        public let disposition: Cloudflare.EmailSendingEmailAttachment.Disposition
        public var filename: String
        public var type: String

        public init(content: String, filename: String, type: String) {
            self.content = content
            self.filename = filename
            self.type = type
            self.disposition = .attachment
        }

        private init(content: String, disposition: Cloudflare.EmailSendingEmailAttachment.Disposition, filename: String, type: String) {
            self.content = content
            self.disposition = disposition
            self.filename = filename
            self.type = type
        }
    }
}

extension Cloudflare.EmailSendingEmailAttachment.Disposition {
    public var description: String { rawValue }
}

extension Cloudflare.EmailSendingEmailAttachment {
    public enum Disposition: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case attachment
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingEmailAddressObject: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var name: String?

        public init(address: String, name: String? = nil) {
            self.address = address
            self.name = name
        }
    }
}

extension Cloudflare {
    public enum FlagshipJsonValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object([String: Cloudflare.FlagshipJsonValue])
        indirect case list([Cloudflare.FlagshipJsonValue])
        case other(JSON)
    }
}

extension Cloudflare.FlagshipJsonValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.FlagshipJsonValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.FlagshipJsonValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.Dictionary(Cloudflare.FlagshipJsonValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.FlagshipJsonValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct FlagshipResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String?

        public init(count: Int64, cursor: String? = nil) {
            self.count = count
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipDeleteFlagResult: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipApp: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var name: String
        public var updatedAt: String
        public var updatedBy: String

        public init(createdAt: String, id: String, name: String, updatedAt: String, updatedBy: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipDeleteAppResult: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct HyperdriveHyperdriveMtls: Hashable, Sendable, JSON.Coded {
        public var caCertificateId: String?
        public var mtlsCertificateId: String?
        public var sslmode: String?

        public init(caCertificateId: String? = nil, mtlsCertificateId: String? = nil, sslmode: String? = nil) {
            self.caCertificateId = caCertificateId
            self.mtlsCertificateId = mtlsCertificateId
            self.sslmode = sslmode
        }
    }
}

extension Cloudflare {
    public enum HyperdriveHyperdriveOriginFull: Hashable, Sendable, JSON.Coded {
        indirect case publicDatabase(Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase)
        indirect case accessProtectedDatabaseBehindCloudflareTunnel(Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel)
        indirect case databaseReachableThroughAWorkersVpc(Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc)
        case other(JSON)
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgres": .postgres
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgres: "postgres"
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgres
        case postgresql
        case mysql
        case other(String)
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "database": database as Any,
                "password": "hidden",
                "scheme": scheme as Any,
                "user": user as Any,
                "host": host as Any,
                "port": port as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgres": .postgres
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgres: "postgres"
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgres
        case postgresql
        case mysql
        case other(String)
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "database": database as Any,
                "password": "hidden",
                "scheme": scheme as Any,
                "user": user as Any,
                "accessClientId": accessClientId as Any,
                "accessClientSecret": "hidden",
                "host": host as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgres": .postgres
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgres: "postgres"
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgres
        case postgresql
        case mysql
        case other(String)
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "database": database as Any,
                "password": "hidden",
                "scheme": scheme as Any,
                "user": user as Any,
                "serviceId": serviceId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["scheme", "database", "user", "password", "host", "access_client_id", "access_client_secret"]) {
                    return .accessProtectedDatabaseBehindCloudflareTunnel(try Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["scheme", "database", "user", "password", "host", "port"]) {
                    return .publicDatabase(try Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["scheme", "database", "user", "password", "service_id"]) {
                    return .databaseReachableThroughAWorkersVpc(try Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDatabase(let value): try Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase.coder.json(value)
                case .accessProtectedDatabaseBehindCloudflareTunnel(let value): try Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel.coder.json(value)
                case .databaseReachableThroughAWorkersVpc(let value): try Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDatabase: Hashable, Sendable, JSON.Coded {
        public var database: String
        public var password: String
        public var scheme: Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase.Scheme
        public var user: String
        public var host: String
        public var port: Int64

        public init(database: String, password: String, scheme: Cloudflare.HyperdriveHyperdriveOriginFull.PublicDatabase.Scheme, user: String, host: String, port: Int64) {
            self.database = database
            self.password = password
            self.scheme = scheme
            self.user = user
            self.host = host
            self.port = port
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProtectedDatabaseBehindCloudflareTunnel: Hashable, Sendable, JSON.Coded {
        public var database: String
        public var password: String
        public var scheme: Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel.Scheme
        public var user: String
        public var accessClientId: String
        public var accessClientSecret: String
        public var host: String

        public init(
            database: String,
            password: String,
            scheme: Cloudflare.HyperdriveHyperdriveOriginFull.AccessProtectedDatabaseBehindCloudflareTunnel.Scheme,
            user: String,
            accessClientId: String,
            accessClientSecret: String,
            host: String
        ) {
            self.database = database
            self.password = password
            self.scheme = scheme
            self.user = user
            self.accessClientId = accessClientId
            self.accessClientSecret = accessClientSecret
            self.host = host
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveOriginFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseReachableThroughAWorkersVpc: Hashable, Sendable, JSON.Coded {
        public var database: String
        public var password: String
        public var scheme: Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc.Scheme
        public var user: String
        public var serviceId: String

        public init(database: String, password: String, scheme: Cloudflare.HyperdriveHyperdriveOriginFull.DatabaseReachableThroughAWorkersVpc.Scheme, user: String, serviceId: String) {
            self.database = database
            self.password = password
            self.scheme = scheme
            self.user = user
            self.serviceId = serviceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveDatabase: Hashable, Sendable, JSON.Coded {
        public var database: String?
        public var password: String?
        public var scheme: Cloudflare.HyperdriveHyperdriveDatabase.Scheme?
        public var user: String?

        public init(database: String? = nil, password: String? = nil, scheme: Cloudflare.HyperdriveHyperdriveDatabase.Scheme? = nil, user: String? = nil) {
            self.database = database
            self.password = password
            self.scheme = scheme
            self.user = user
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveDatabase.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgres": .postgres
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgres: "postgres"
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveDatabase {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgres
        case postgresql
        case mysql
        case other(String)
    }
}

extension Cloudflare.HyperdriveHyperdriveDatabase: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "database": database as Any,
                "password": password.map { _ in "hidden" } as Any,
                "scheme": scheme as Any,
                "user": user as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveInternetOrigin: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var port: Int64

        public init(host: String, port: Int64) {
            self.host = host
            self.port = port
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveOverAccessOrigin: Hashable, Sendable, JSON.Coded {
        public var accessClientId: String
        public var accessClientSecret: String
        public var host: String

        public init(accessClientId: String, accessClientSecret: String, host: String) {
            self.accessClientId = accessClientId
            self.accessClientSecret = accessClientSecret
            self.host = host
        }
    }
}

extension Cloudflare.HyperdriveOverAccessOrigin: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessClientId": accessClientId as Any,
                "accessClientSecret": "hidden",
                "host": host as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveVpcServiceOrigin: Hashable, Sendable, JSON.Coded {
        public var serviceId: String

        public init(serviceId: String) {
            self.serviceId = serviceId
        }
    }
}
