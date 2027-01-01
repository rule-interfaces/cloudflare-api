public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains/batch"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.EmailSecurityDeleteDomainsRequest]
        public var patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches]
        public var posts: [Cloudflare.EmailSecurityCreateDomain]
        public var puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts]

        public init(
            deletes: [Cloudflare.EmailSecurityDeleteDomainsRequest],
            patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches],
            posts: [Cloudflare.EmailSecurityCreateDomain],
            puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts]
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.AllowedDeliveryModes {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.DropDispositions {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.Folder {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.Regions {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.AllowedDeliveryModes {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.DropDispositions {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.Folder {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.Regions {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.AllowedDeliveryModes]?
        public var dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.DropDispositions]?
        public var folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.Folder?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ipRestrictions: [String]?
        public var lookbackHops: Int64?
        public var regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.Regions]?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var transport: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.AllowedDeliveryModes]? = nil,
            dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.DropDispositions]? = nil,
            folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.Folder? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ipRestrictions: [String]? = nil,
            lookbackHops: Int64? = nil,
            regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches.Regions]? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            transport: String? = nil
        ) {
            self.id = id
            self.allowedDeliveryModes = allowedDeliveryModes
            self.dropDispositions = dropDispositions
            self.folder = folder
            self.integrationId = integrationId
            self.ipRestrictions = ipRestrictions
            self.lookbackHops = lookbackHops
            self.regions = regions
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.transport = transport
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Puts: Hashable, Sendable, JSON.Coded {
        public var allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.AllowedDeliveryModes]
        public var dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.DropDispositions]
        public var ipRestrictions: [String]
        public var regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.Regions]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.Folder?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lookbackHops: Int64?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var transport: String?

        public init(
            allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.AllowedDeliveryModes],
            dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.DropDispositions],
            ipRestrictions: [String],
            regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.Regions],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts.Folder? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lookbackHops: Int64? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            transport: String? = nil
        ) {
            self.allowedDeliveryModes = allowedDeliveryModes
            self.dropDispositions = dropDispositions
            self.ipRestrictions = ipRestrictions
            self.regions = regions
            self.id = id
            self.folder = folder
            self.integrationId = integrationId
            self.lookbackHops = lookbackHops
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.transport = transport
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.EmailSecurityDeletedDomain]
        public var patches: [Cloudflare.EmailSecurityDomain]
        public var posts: [Cloudflare.EmailSecurityDomain]
        public var puts: [Cloudflare.EmailSecurityDomain]

        public init(deletes: [Cloudflare.EmailSecurityDeletedDomain], patches: [Cloudflare.EmailSecurityDomain], posts: [Cloudflare.EmailSecurityDomain], puts: [Cloudflare.EmailSecurityDomain]) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "verification"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityDomainVerificationInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDomainVerificationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get.Success,
            result: Cloudflare.EmailSecurityDomainVerificationInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
