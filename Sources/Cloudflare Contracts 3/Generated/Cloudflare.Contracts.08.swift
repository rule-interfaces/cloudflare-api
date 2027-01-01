public import Cloudflare_Namespace
public import Cloudflare_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            var bulkDismiss: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/matches"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var queryId: [String]
        public var offset: String?
        public var limit: String?
        public var includeDomainId: String?
        public var includeDismissed: String?
        public var domainSearch: String?
        public var quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Quality?
        @Named("orderBy")
        public var orderBy: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.OrderBy?
        public var order: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Order?

        public init(
            queryId: [String],
            offset: String? = nil,
            limit: String? = nil,
            includeDomainId: String? = nil,
            includeDismissed: String? = nil,
            domainSearch: String? = nil,
            quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Quality? = nil,
            orderBy: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.OrderBy? = nil,
            order: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Order? = nil
        ) {
            self.queryId = queryId
            self.offset = offset
            self.limit = limit
            self.includeDomainId = includeDomainId
            self.includeDismissed = includeDismissed
            self.domainSearch = domainSearch
            self.quality = quality
            self.orderBy = orderBy
            self.order = order
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches]
        public var total: Int64
        public var dailyLimit: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.DailyLimit?

        public init(
            matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches],
            total: Int64,
            dailyLimit: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.DailyLimit? = nil
        ) {
            self.matches = matches
            self.total = total
            self.dailyLimit = dailyLimit
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Quality {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery {
    public enum Quality: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case high
        case low
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain
        case firstSeen = "first_seen"
        case registrar
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.AiVerdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirmed": .confirmed
            case "rejected": .rejected
            case "unavailable": .unavailable
            case "not_sent": .notSent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "confirmed"
        case .rejected: "rejected"
        case .unavailable: "unavailable"
        case .notSent: "not_sent"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails.AiVerdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirmed": .confirmed
            case "rejected": .rejected
            case "unavailable": .unavailable
            case "not_sent": .notSent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "confirmed"
        case .rejected: "rejected"
        case .unavailable: "unavailable"
        case .notSent: "not_sent"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails {
    public enum AiVerdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case rejected
        case unavailable
        case notSent
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches {
    public enum AiVerdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case rejected
        case unavailable
        case notSent
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches {
    @Coded(keys: .snake)
    public struct MatchDetails: Hashable, Sendable, JSON.Coded {
        public var dismissed: Bool
        public var matchId: Int64
        public var quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails.Quality
        public var queryId: Int64
        public var aiVerdict: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails.AiVerdict?
        public var editDistance: Int64?
        public var matchCategory: String?
        public var queryTag: String?

        public init(
            dismissed: Bool,
            matchId: Int64,
            quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails.Quality,
            queryId: Int64,
            aiVerdict: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails.AiVerdict? = nil,
            editDistance: Int64? = nil,
            matchCategory: String? = nil,
            queryTag: String? = nil
        ) {
            self.dismissed = dismissed
            self.matchId = matchId
            self.quality = quality
            self.queryId = queryId
            self.aiVerdict = aiVerdict
            self.editDistance = editDistance
            self.matchCategory = matchCategory
            self.queryTag = queryTag
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicScans: Hashable, Sendable, JSON.Coded {
        public var submissionId: String

        public init(submissionId: String) {
            self.submissionId = submissionId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyLimit: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var reached: Bool
        public var remaining: Int64
        public var resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var used: Int64

        public init(limit: Int64, reached: Bool, remaining: Int64, resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, used: Int64) {
            self.limit = limit
            self.reached = reached
            self.remaining = remaining
            self.resetsAt = resetsAt
            self.used = used
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var firstSeen: String
        public var quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.Quality
        public var scanStatus: String
        public var aiVerdict: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.AiVerdict?
        public var dismissed: Bool?
        public var domainId: Int64?
        public var editDistance: Int64?
        public var matchCategory: String?
        public var matchDetails: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails]?
        public var publicScans: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.PublicScans?
        public var registrar: String?
        public var scanSubmissionId: Int64?
        public var source: String?

        public init(
            domain: String,
            firstSeen: String,
            quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.Quality,
            scanStatus: String,
            aiVerdict: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.AiVerdict? = nil,
            dismissed: Bool? = nil,
            domainId: Int64? = nil,
            editDistance: Int64? = nil,
            matchCategory: String? = nil,
            matchDetails: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.MatchDetails]? = nil,
            publicScans: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List.Matches.PublicScans? = nil,
            registrar: String? = nil,
            scanSubmissionId: Int64? = nil,
            source: String? = nil
        ) {
            self.domain = domain
            self.firstSeen = firstSeen
            self.quality = quality
            self.scanStatus = scanStatus
            self.aiVerdict = aiVerdict
            self.dismissed = dismissed
            self.domainId = domainId
            self.editDistance = editDistance
            self.matchCategory = matchCategory
            self.matchDetails = matchDetails
            self.publicScans = publicScans
            self.registrar = registrar
            self.scanSubmissionId = scanSubmissionId
            self.source = source
        }
    }
}
