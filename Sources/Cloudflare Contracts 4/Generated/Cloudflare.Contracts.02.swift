public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_3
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
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Request.Create) async throws(Cloudflare.Failure)
            func get(accountId: String, evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests/evaluations"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests/evaluations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var candidateLimit: Int64?
        public var datasetIds: [String]?
        public var emergingMinCurrentCount: Int64?
        public var establishedMinAbsoluteDelta: Int64?
        public var establishedMinPriorCount: Int64?
        public var establishedMinRelativeDelta: Int64?
        public var windowDays: Int64?

        public init(
            asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            candidateLimit: Int64? = nil,
            datasetIds: [String]? = nil,
            emergingMinCurrentCount: Int64? = nil,
            establishedMinAbsoluteDelta: Int64? = nil,
            establishedMinPriorCount: Int64? = nil,
            establishedMinRelativeDelta: Int64? = nil,
            windowDays: Int64? = nil
        ) {
            self.asOf = asOf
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interests: Interests.Interface, Sendable {
        public protocol Interface {
            var backtests: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests { get }
            var evaluations: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations { get }
            func get(accountId: String, _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery) async throws(Cloudflare.Failure)
            func create(accountId: String, _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create) async throws(Cloudflare.Failure)
            func update(
                accountId: String,
                interestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Update
            ) async throws(Cloudflare.Failure)
            func delete(accountId: String, interestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Update.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/interests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var enabled: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery.Enabled?

        public init(page: Int64? = nil, perPage: Int64? = nil, enabled: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery.Enabled? = nil) {
            self.page = page
            self.perPage = perPage
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dimension: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create.Dimension
        public var value: String
        public var enabled: Bool?

        public init(dimension: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create.Dimension, value: String, enabled: Bool? = nil) {
            self.dimension = dimension
            self.value = value
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var value: String?

        public init(enabled: Bool? = nil, value: String? = nil) {
            self.enabled = enabled
            self.value = value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery.Enabled {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery {
    public enum Enabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actor": .actor
            case "targetIndustry": .targetIndustry
            case "category": .category
            case "country": .country
            case "attackerCountry": .attackerCountry
            case "targetCountry": .targetCountry
            case "mitreAttack": .mitreAttack
            case "killChain": .killChain
            case "mitreCapec": .mitreCapec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actor: "actor"
        case .targetIndustry: "targetIndustry"
        case .category: "category"
        case .country: "country"
        case .attackerCountry: "attackerCountry"
        case .targetCountry: "targetCountry"
        case .mitreAttack: "mitreAttack"
        case .killChain: "killChain"
        case .mitreCapec: "mitreCapec"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actor
        case targetIndustry
        case category
        case country
        case attackerCountry
        case targetCountry
        case mitreAttack
        case killChain
        case mitreCapec
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery
            func get(
                accountId: String,
                priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdPriorityId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/matches/aggregate"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.GetAccountIdPriorityId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "matches/aggregate"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var aggregateBy: String
        public var limit: Int64?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.TriageState?
        public var includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.IncludeBackfill?

        public init(
            aggregateBy: String,
            limit: Int64? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.TriageState? = nil,
            includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.IncludeBackfill? = nil
        ) {
            self.aggregateBy = aggregateBy
            self.limit = limit
            self.since = since
            self.triageState = triageState
            self.includeBackfill = includeBackfill
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdPriorityIdQuery: Hashable, Sendable, Form.Coded {
        public var aggregateBy: String
        public var limit: Int64?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.TriageState?
        public var includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.IncludeBackfill?

        public init(
            aggregateBy: String,
            limit: Int64? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.TriageState? = nil,
            includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.IncludeBackfill? = nil
        ) {
            self.aggregateBy = aggregateBy
            self.limit = limit
            self.since = since
            self.triageState = triageState
            self.includeBackfill = includeBackfill
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var combined: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Combined
        public var priorities: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Priorities]

        public init(
            combined: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Combined,
            priorities: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Priorities]
        ) {
            self.combined = combined
            self.priorities = priorities
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdPriorityId: Hashable, Sendable, JSON.Coded {
        public var fields: Cloudflare.Fields3
        public var matches: Cloudflare.Matches

        public init(fields: Cloudflare.Fields3, matches: Cloudflare.Matches) {
            self.fields = fields
            self.matches = matches
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.TriageState {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.IncludeBackfill {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery {
    public enum TriageState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case relevant
        case notRelevant = "not_relevant"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery {
    public enum IncludeBackfill: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Combined {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var attacker: Cloudflare.Attacker?
        public var attackerCountry: Cloudflare.Attacker?
        public var indicator: Cloudflare.Attacker?
        public var indicatorType: Cloudflare.Attacker?
        public var tags: Cloudflare.Attacker?
        public var targetIndustry: Cloudflare.Attacker?

        public init(
            attacker: Cloudflare.Attacker? = nil,
            attackerCountry: Cloudflare.Attacker? = nil,
            indicator: Cloudflare.Attacker? = nil,
            indicatorType: Cloudflare.Attacker? = nil,
            tags: Cloudflare.Attacker? = nil,
            targetIndustry: Cloudflare.Attacker? = nil
        ) {
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.tags = tags
            self.targetIndustry = targetIndustry
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Combined: Hashable, Sendable, JSON.Coded {
        public var fields: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Combined.Fields
        public var partial: Bool

        public init(fields: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery.Combined.Fields, partial: Bool) {
            self.fields = fields
            self.partial = partial
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Priorities: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var error: String?
        public var fields: Cloudflare.Fields3?
        public var matches: Cloudflare.Matches?
        public var pauseReason: String?
        public var title: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            error: String? = nil,
            fields: Cloudflare.Fields3? = nil,
            matches: Cloudflare.Matches? = nil,
            pauseReason: String? = nil,
            title: String? = nil
        ) {
            self.id = id
            self.error = error
            self.fields = fields
            self.matches = matches
            self.pauseReason = pauseReason
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.TriageState {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.IncludeBackfill {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery {
    public enum TriageState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case relevant
        case notRelevant = "not_relevant"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery {
    public enum IncludeBackfill: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Series: Series.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "matches/series"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.TriageState?
        public var includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.IncludeBackfill?

        public init(
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.TriageState? = nil,
            includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.IncludeBackfill? = nil
        ) {
            self.since = since
            self.until = until
            self.triageState = triageState
            self.includeBackfill = includeBackfill
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var days: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List.Days]
        public let interval: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List.Interval
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var total: Int64
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var withoutCreatedAt: Int64

        public init(
            days: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List.Days],
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            total: Int64,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            withoutCreatedAt: Int64
        ) {
            self.days = days
            self.since = since
            self.total = total
            self.until = until
            self.withoutCreatedAt = withoutCreatedAt
            self.interval = .day
        }

        private init(
            days: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List.Days],
            interval: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List.Interval,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            total: Int64,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            withoutCreatedAt: Int64
        ) {
            self.days = days
            self.interval = interval
            self.since = since
            self.total = total
            self.until = until
            self.withoutCreatedAt = withoutCreatedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.TriageState {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.IncludeBackfill {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery {
    public enum TriageState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case relevant
        case notRelevant = "not_relevant"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery {
    public enum IncludeBackfill: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List.Interval {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Days: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var date: String

        public init(count: Int64, date: String) {
            self.count = count
            self.date = date
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day
    }
}
