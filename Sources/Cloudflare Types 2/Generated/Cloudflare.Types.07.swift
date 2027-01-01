public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityCreateBlockedSender: Hashable, Sendable, JSON.Coded {
        public var isRegex: Bool
        public var pattern: String
        public var patternType: Cloudflare.EmailSecurityCreateBlockedSender.PatternType
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            isRegex: Bool,
            pattern: String,
            patternType: Cloudflare.EmailSecurityCreateBlockedSender.PatternType,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.isRegex = isRegex
            self.pattern = pattern
            self.patternType = patternType
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension Cloudflare.EmailSecurityCreateBlockedSender.PatternType {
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

extension Cloudflare.EmailSecurityCreateBlockedSender {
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
    public struct EmailSecurityDeletedBlockedSender: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityBlockedSender: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isRegex: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?
        public var patternType: Cloudflare.EmailSecurityBlockedSender.PatternType?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isRegex: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil,
            patternType: Cloudflare.EmailSecurityBlockedSender.PatternType? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.isRegex = isRegex
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.pattern = pattern
            self.patternType = patternType
        }
    }
}

extension Cloudflare.EmailSecurityBlockedSender.PatternType {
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

extension Cloudflare.EmailSecurityBlockedSender {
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
    public struct EmailSecurityCreateContentPolicy: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var pattern: String
        public var targets: [Cloudflare.EmailSecurityCreateContentPolicy.Targets]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            enabled: Bool,
            name: String,
            pattern: String,
            targets: [Cloudflare.EmailSecurityCreateContentPolicy.Targets],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.pattern = pattern
            self.targets = targets
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.notes = notes
        }
    }
}

extension Cloudflare.EmailSecurityCreateContentPolicy.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBJECT": .subject
            case "BODY": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "SUBJECT"
        case .body: "BODY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityCreateContentPolicy {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case body
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedContentPolicy: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityContentPolicy: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var notes: String?
        public var pattern: String?
        public var targets: [Cloudflare.EmailSecurityContentPolicy.Targets]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            notes: String? = nil,
            pattern: String? = nil,
            targets: [Cloudflare.EmailSecurityContentPolicy.Targets]? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.notes = notes
            self.pattern = pattern
            self.targets = targets
        }
    }
}

extension Cloudflare.EmailSecurityContentPolicy.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBJECT": .subject
            case "BODY": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "SUBJECT"
        case .body: "BODY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityContentPolicy {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case body
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeleteDomainsRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityCreateDomain: Hashable, Sendable, JSON.Coded {
        public var allowedDeliveryModes: [Cloudflare.EmailSecurityCreateDomain.AllowedDeliveryModes]
        public var domain: String
        public var dropDispositions: [Cloudflare.EmailSecurityCreateDomain.DropDispositions]
        public var ipRestrictions: [String]
        public var regions: [Cloudflare.EmailSecurityCreateDomain.Regions]
        public var folder: Cloudflare.EmailSecurityCreateDomain.Folder?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lookbackHops: Int64?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var transport: String?

        public init(
            allowedDeliveryModes: [Cloudflare.EmailSecurityCreateDomain.AllowedDeliveryModes],
            domain: String,
            dropDispositions: [Cloudflare.EmailSecurityCreateDomain.DropDispositions],
            ipRestrictions: [String],
            regions: [Cloudflare.EmailSecurityCreateDomain.Regions],
            folder: Cloudflare.EmailSecurityCreateDomain.Folder? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lookbackHops: Int64? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            transport: String? = nil
        ) {
            self.allowedDeliveryModes = allowedDeliveryModes
            self.domain = domain
            self.dropDispositions = dropDispositions
            self.ipRestrictions = ipRestrictions
            self.regions = regions
            self.folder = folder
            self.integrationId = integrationId
            self.lookbackHops = lookbackHops
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.transport = transport
        }
    }
}

extension Cloudflare.EmailSecurityCreateDomain.AllowedDeliveryModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT": .direct
            case "BCC": .bcc
            case "JOURNAL": .journal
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
        case .api: "API"
        case .retroScan: "RETRO_SCAN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityCreateDomain.DropDispositions {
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

extension Cloudflare.EmailSecurityCreateDomain.Folder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AllItems": .allItems
            case "Inbox": .inbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allItems: "AllItems"
        case .inbox: "Inbox"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityCreateDomain.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AU": .au
            case "DE": .de
            case "IN": .`in`
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .au: "AU"
        case .de: "DE"
        case .`in`: "IN"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityCreateDomain {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension Cloudflare.EmailSecurityCreateDomain {
    public enum DropDispositions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.EmailSecurityCreateDomain {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension Cloudflare.EmailSecurityCreateDomain {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedDomain: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDomain: Hashable, Sendable, JSON.Coded {
        public var allowedDeliveryModes: [Cloudflare.EmailSecurityDomain.AllowedDeliveryModes]?
        public var authorization: Cloudflare.EmailSecurityDomain.Authorization?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dmarcStatus: Cloudflare.EmailSecurityDomain.DmarcStatus?
        public var domain: String?
        public var dropDispositions: [Cloudflare.EmailSecurityDomain.DropDispositions]?
        public var emailsProcessed: Cloudflare.EmailSecurityDomain.EmailsProcessed?
        public var folder: Cloudflare.EmailSecurityDomain.Folder?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inboxProvider: Cloudflare.EmailSecurityDomain.InboxProvider?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ipRestrictions: [String]?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lookbackHops: Int64?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var o365TenantId: String?
        public var regions: [Cloudflare.EmailSecurityDomain.Regions]?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var spfStatus: Cloudflare.EmailSecurityDomain.SpfStatus?
        public var status: Cloudflare.EmailSecurityDomain.Status?
        public var transport: String?

        public init(
            allowedDeliveryModes: [Cloudflare.EmailSecurityDomain.AllowedDeliveryModes]? = nil,
            authorization: Cloudflare.EmailSecurityDomain.Authorization? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dmarcStatus: Cloudflare.EmailSecurityDomain.DmarcStatus? = nil,
            domain: String? = nil,
            dropDispositions: [Cloudflare.EmailSecurityDomain.DropDispositions]? = nil,
            emailsProcessed: Cloudflare.EmailSecurityDomain.EmailsProcessed? = nil,
            folder: Cloudflare.EmailSecurityDomain.Folder? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inboxProvider: Cloudflare.EmailSecurityDomain.InboxProvider? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ipRestrictions: [String]? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lookbackHops: Int64? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            o365TenantId: String? = nil,
            regions: [Cloudflare.EmailSecurityDomain.Regions]? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            spfStatus: Cloudflare.EmailSecurityDomain.SpfStatus? = nil,
            status: Cloudflare.EmailSecurityDomain.Status? = nil,
            transport: String? = nil
        ) {
            self.allowedDeliveryModes = allowedDeliveryModes
            self.authorization = authorization
            self.createdAt = createdAt
            self.dmarcStatus = dmarcStatus
            self.domain = domain
            self.dropDispositions = dropDispositions
            self.emailsProcessed = emailsProcessed
            self.folder = folder
            self.id = id
            self.inboxProvider = inboxProvider
            self.integrationId = integrationId
            self.ipRestrictions = ipRestrictions
            self.lastModified = lastModified
            self.lookbackHops = lookbackHops
            self.modifiedAt = modifiedAt
            self.o365TenantId = o365TenantId
            self.regions = regions
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.spfStatus = spfStatus
            self.status = status
            self.transport = transport
        }
    }
}

extension Cloudflare.EmailSecurityDomain.AllowedDeliveryModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT": .direct
            case "BCC": .bcc
            case "JOURNAL": .journal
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
        case .api: "API"
        case .retroScan: "RETRO_SCAN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain.DmarcStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "good": .good
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .good: "good"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain.DropDispositions {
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

extension Cloudflare.EmailSecurityDomain.Folder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AllItems": .allItems
            case "Inbox": .inbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allItems: "AllItems"
        case .inbox: "Inbox"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain.InboxProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Microsoft": .microsoft
            case "Google": .google
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .microsoft: "Microsoft"
        case .google: "Google"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AU": .au
            case "DE": .de
            case "IN": .`in`
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .au: "AU"
        case .de: "DE"
        case .`in`: "IN"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain.SpfStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "good": .good
            case "neutral": .neutral
            case "open": .open
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .good: "good"
        case .neutral: "neutral"
        case .open: "open"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ACTIVE": .active
            case "FAILED": .failed
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .active: "ACTIVE"
        case .failed: "FAILED"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension Cloudflare.EmailSecurityDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorization: Hashable, Sendable, JSON.Coded {
        public var authorized: Bool
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var statusMessage: String?

        public init(authorized: Bool, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, statusMessage: String? = nil) {
            self.authorized = authorized
            self.timestamp = timestamp
            self.statusMessage = statusMessage
        }
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum DmarcStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case good
        case invalid
        case other(String)
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum DropDispositions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Cloudflare.EmailSecurityDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailsProcessed: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var totalEmailsProcessed: Int64
        public var totalEmailsProcessedPrevious: Int64

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, totalEmailsProcessed: Int64, totalEmailsProcessedPrevious: Int64) {
            self.timestamp = timestamp
            self.totalEmailsProcessed = totalEmailsProcessed
            self.totalEmailsProcessedPrevious = totalEmailsProcessedPrevious
        }
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum InboxProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microsoft
        case google
        case other(String)
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum SpfStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case good
        case neutral
        case open
        case invalid
        case other(String)
    }
}

extension Cloudflare.EmailSecurityDomain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case failed
        case timeout
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDomainVerificationInfo: Hashable, Sendable, JSON.Coded {
        public var lastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.EmailSecurityDomainVerificationInfo.Status?
        public var txtRecordName: String?
        public var txtRecordValue: String?

        public init(
            lastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.EmailSecurityDomainVerificationInfo.Status? = nil,
            txtRecordName: String? = nil,
            txtRecordValue: String? = nil
        ) {
            self.lastCheckedAt = lastCheckedAt
            self.status = status
            self.txtRecordName = txtRecordName
            self.txtRecordValue = txtRecordValue
        }
    }
}

extension Cloudflare.EmailSecurityDomainVerificationInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ACTIVE": .active
            case "FAILED": .failed
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .active: "ACTIVE"
        case .failed: "FAILED"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityDomainVerificationInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case failed
        case timeout
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityImpersonationRegistry: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var directoryId: Int64?
        public var directoryNodeId: Int64?
        public var email: String?
        public var externalDirectoryNodeId: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isEmailRegex: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var provenance: Cloudflare.EmailSecurityImpersonationRegistry.Provenance?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            directoryId: Int64? = nil,
            directoryNodeId: Int64? = nil,
            email: String? = nil,
            externalDirectoryNodeId: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isEmailRegex: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            provenance: Cloudflare.EmailSecurityImpersonationRegistry.Provenance? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.directoryId = directoryId
            self.directoryNodeId = directoryNodeId
            self.email = email
            self.externalDirectoryNodeId = externalDirectoryNodeId
            self.id = id
            self.isEmailRegex = isEmailRegex
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.name = name
            self.provenance = provenance
        }
    }
}

extension Cloudflare.EmailSecurityImpersonationRegistry.Provenance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A1S_INTERNAL": .a1sInternal
            case "SNOOPY-CASB_OFFICE_365": .snoopyCasbOffice365
            case "SNOOPY-OFFICE_365": .snoopyOffice365
            case "SNOOPY-GOOGLE_DIRECTORY": .snoopyGoogleDirectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a1sInternal: "A1S_INTERNAL"
        case .snoopyCasbOffice365: "SNOOPY-CASB_OFFICE_365"
        case .snoopyOffice365: "SNOOPY-OFFICE_365"
        case .snoopyGoogleDirectory: "SNOOPY-GOOGLE_DIRECTORY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityImpersonationRegistry {
    public enum Provenance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a1sInternal
        case snoopyCasbOffice365
        case snoopyOffice365
        case snoopyGoogleDirectory
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedImpersonationRegistry: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deletes: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecuritySendingDomainRestriction: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?
        public var exclude: [String]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil,
            exclude: [String]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.domain = domain
            self.exclude = exclude
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityDeletedSendingDomainRestriction: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityCreateTrustedDomain: Hashable, Sendable, JSON.Coded {
        public var isRecent: Bool
        public var isRegex: Bool
        public var isSimilarity: Bool
        public var pattern: String
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            isRecent: Bool,
            isRegex: Bool,
            isSimilarity: Bool,
            pattern: String,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.isRecent = isRecent
            self.isRegex = isRegex
            self.isSimilarity = isSimilarity
            self.pattern = pattern
            self.comments = comments
            self.createdAt = createdAt
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}
