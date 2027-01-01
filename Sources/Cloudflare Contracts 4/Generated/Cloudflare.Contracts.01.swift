public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create
            func delete(accountId: String, id: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/credential-monitor/domains"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/credential-monitor/domains"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/credential-monitor/domains"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List.Result], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create.Result
        public var success: Bool

        public init(result: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Result
        public var success: Bool

        public init(result: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var domain: String
        public var id: Int64

        public init(createdAt: String, domain: String, id: Int64) {
            self.createdAt = createdAt
            self.domain = domain
            self.id = id
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var id: Int64

        public init(domain: String, id: Int64) {
            self.domain = domain
            self.id = id
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Result.Deleted {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Result {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let deleted: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Result.Deleted
        public var domain: String
        public var id: Int64

        public init(domain: String, id: Int64) {
            self.domain = domain
            self.id = id
            self.deleted = .`true`
        }

        private init(deleted: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete.Result.Deleted, domain: String, id: Int64) {
            self.deleted = deleted
            self.domain = domain
            self.id = id
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/credential-monitor/matches"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domain: String?
        public var username: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(domain: String? = nil, username: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.domain = domain
            self.username = username
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List.Result], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var id: Int64
        public var matchedAt: String
        public var username: String

        public init(domain: String, id: Int64, matchedAt: String, username: String) {
            self.domain = domain
            self.id = id
            self.matchedAt = matchedAt
            self.username = username
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CredentialMonitor: CredentialMonitor.Interface, Sendable {
        public protocol Interface {
            var domains: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains { get }
            var matches: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graphql: Graphql.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostEventGraphQLReply
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Events.Graphql: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Events.Graphql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/events/graphql"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var graphql: CloudflareContracts4.Accounts.CloudforceOne.V2.Events.Graphql { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Events: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Constants: Constants.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Constants: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Constants.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/constants"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/filters/generate"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requirement: String

        public init(requirement: String) {
            self.requirement = requirement
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Success

        public init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.Coverage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.UnresolvedTerms.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown_country": .unknownCountry
            case "unknown_industry": .unknownIndustry
            case "unknown_category": .unknownCategory
            case "no_matching_category": .noMatchingCategory
            case "invalid_keyword": .invalidKeyword
            case "branch_limit": .branchLimit
            case "filter_limit": .filterLimit
            case "indicators_not_supported": .indicatorsNotSupported
            case "no_matching_field": .noMatchingField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownCountry: "unknown_country"
        case .unknownIndustry: "unknown_industry"
        case .unknownCategory: "unknown_category"
        case .noMatchingCategory: "no_matching_category"
        case .invalidKeyword: "invalid_keyword"
        case .branchLimit: "branch_limit"
        case .filterLimit: "filter_limit"
        case .indicatorsNotSupported: "indicators_not_supported"
        case .noMatchingField: "no_matching_field"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.UnresolvedTerms {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownCountry
        case unknownIndustry
        case unknownCategory
        case noMatchingCategory
        case invalidKeyword
        case branchLimit
        case filterLimit
        case indicatorsNotSupported
        case noMatchingField
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result {
    public enum Coverage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case none
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnresolvedTerms: Hashable, Sendable, JSON.Coded {
        public var reason: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.UnresolvedTerms.Reason
        public var term: String

        public init(reason: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.UnresolvedTerms.Reason, term: String) {
            self.reason = reason
            self.term = term
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var branches: [[Cloudflare.Search]]
        public var coverage: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.Coverage
        public var intent: Cloudflare.Intent
        public var model: String
        public var unresolvedTerms: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.UnresolvedTerms]

        public init(
            branches: [[Cloudflare.Search]],
            coverage: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.Coverage,
            intent: Cloudflare.Intent,
            model: String,
            unresolvedTerms: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create.Result.UnresolvedTerms]
        ) {
            self.branches = branches
            self.coverage = coverage
            self.intent = intent
            self.model = model
            self.unresolvedTerms = unresolvedTerms
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            var generate: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backtests: Backtests.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Request.Create) async throws(Cloudflare.Failure)
            func get(accountId: String, backtestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests/backtests"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests/backtests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var backtestDays: Int64?
        public var candidateLimit: Int64?
        public var datasetIds: [String]?
        public var emergingMinCurrentCount: Int64?
        public var establishedMinAbsoluteDelta: Int64?
        public var establishedMinPriorCount: Int64?
        public var establishedMinRelativeDelta: Int64?
        public var windowDays: Int64?

        public init(
            asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            backtestDays: Int64? = nil,
            candidateLimit: Int64? = nil,
            datasetIds: [String]? = nil,
            emergingMinCurrentCount: Int64? = nil,
            establishedMinAbsoluteDelta: Int64? = nil,
            establishedMinPriorCount: Int64? = nil,
            establishedMinRelativeDelta: Int64? = nil,
            windowDays: Int64? = nil
        ) {
            self.asOf = asOf
            self.backtestDays = backtestDays
            self.candidateLimit = candidateLimit
            self.datasetIds = datasetIds
            self.emergingMinCurrentCount = emergingMinCurrentCount
            self.establishedMinAbsoluteDelta = establishedMinAbsoluteDelta
            self.establishedMinPriorCount = establishedMinPriorCount
            self.establishedMinRelativeDelta = establishedMinRelativeDelta
            self.windowDays = windowDays
        }
    }
}
