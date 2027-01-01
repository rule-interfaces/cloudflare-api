public import Cloudflare_Contracts_2
public import Cloudflare_Contracts_3
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var aggregate: CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate { get }
            var attackers: CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers { get }
            var byId: CloudflareContracts2.Accounts.CloudforceOne.Events.ById { get }
            var categories: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories { get }
            var countries: CloudflareContracts2.Accounts.CloudforceOne.Events.Countries { get }
            var create: CloudflareContracts2.Accounts.CloudforceOne.Events.Create { get }
            var dataset: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset { get }
            var datasets: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets { get }
            var eventCategories: CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories { get }
            var eventTag: CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag { get }
            var graph: CloudflareContracts2.Accounts.CloudforceOne.Events.Graph { get }
            var graphql: CloudflareContracts2.Accounts.CloudforceOne.Events.Graphql { get }
            var indicatorTypes: CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes { get }
            var legacyIndicatorTypes: CloudflareContracts2.Accounts.CloudforceOne.Events.LegacyIndicatorTypes { get }
            var indicators: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators { get }
            var queries: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries { get }
            var raw: CloudflareContracts3.Accounts.CloudforceOne.Events.Raw { get }
            var relate: CloudflareContracts3.Accounts.CloudforceOne.Events.Relate { get }
            var relationships: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships { get }
            var tagCategories: CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories { get }
            var tags: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags { get }
            var targetIndustries: CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries { get }
            var update: CloudflareContracts3.Accounts.CloudforceOne.Events.Update { get }
            var delete: CloudflareContracts3.Accounts.CloudforceOne.Events.Delete { get }
            func list(accountId: String, _ query: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply]
            func createAccountId(
                accountId: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId
            ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply]
            func get(accountId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply
            func post(
                accountId: String,
                eventId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.Post
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply
            func updateEventId(
                accountId: String,
                eventId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.UpdateEventId
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.self).minimum(1, "searchBranches") { $0.searchBranches?.count }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.CreateAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery.self)
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/events/aggregate",
            "client/v4/accounts/{}/cloudforce-one/events/attackers",
            "client/v4/accounts/{}/cloudforce-one/events/categories",
            "client/v4/accounts/{}/cloudforce-one/events/countries",
            "client/v4/accounts/{}/cloudforce-one/events/dataset",
            "client/v4/accounts/{}/cloudforce-one/events/graph",
            "client/v4/accounts/{}/cloudforce-one/events/indicator-types",
            "client/v4/accounts/{}/cloudforce-one/events/indicatorTypes",
            "client/v4/accounts/{}/cloudforce-one/events/indicators",
            "client/v4/accounts/{}/cloudforce-one/events/queries",
            "client/v4/accounts/{}/cloudforce-one/events/tags",
            "client/v4/accounts/{}/cloudforce-one/events/targetIndustries"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/create", "client/v4/accounts/{}/cloudforce-one/events/graphql")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.Post.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.UpdateEventId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.UpdateEventId.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var search: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search]?
        @Named("searchBranches")
        public var searchBranches: [[CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches]]?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("orderBy")
        public var orderBy: String?
        public var order: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Order?
        @Named("datasetId")
        public var datasetId: [String]?
        @Named("forceRefresh")
        public var forceRefresh: Bool?
        public var format: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Format?
        public var cache: String?

        public init(
            cursor: String? = nil,
            search: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search]? = nil,
            searchBranches: [[CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches]]? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            orderBy: String? = nil,
            order: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Order? = nil,
            datasetId: [String]? = nil,
            forceRefresh: Bool? = nil,
            format: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Format? = nil,
            cache: String? = nil
        ) {
            self.cursor = cursor
            self.search = search
            self.searchBranches = searchBranches
            self.page = page
            self.pageSize = pageSize
            self.orderBy = orderBy
            self.order = order
            self.datasetId = datasetId
            self.forceRefresh = forceRefresh
            self.format = format
            self.cache = cache
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateAccountIdQuery: Hashable, Sendable, Form.Coded {
        @Named("forceRefresh")
        public var forceRefresh: Bool?
        public var format: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery.Format?
        public var cache: String?

        public init(forceRefresh: Bool? = nil, format: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery.Format? = nil, cache: String? = nil) {
            self.forceRefresh = forceRefresh
            self.format = format
            self.cache = cache
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccountId: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        @Named("datasetId")
        public var datasetId: [String]?
        public var order: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId.Order?
        @Named("orderBy")
        public var orderBy: String?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var search: [Cloudflare.Search]?
        @Named("searchBranches")
        public var searchBranches: [[Cloudflare.Search]]?

        public init(
            cursor: String? = nil,
            datasetId: [String]? = nil,
            order: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId.Order? = nil,
            orderBy: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            search: [Cloudflare.Search]? = nil,
            searchBranches: [[Cloudflare.Search]]? = nil
        ) {
            self.cursor = cursor
            self.datasetId = datasetId
            self.order = order
            self.orderBy = orderBy
            self.page = page
            self.pageSize = pageSize
            self.search = search
            self.searchBranches = searchBranches
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        public var attacker: String?
        @Named("attackerCountry")
        public var attackerCountry: String?
        public var category: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var event: String?
        public var indicator: String?
        @Named("indicatorType")
        public var indicatorType: String?
        public var insight: String?
        public var raw: Cloudflare.Raw2?
        @Named("targetCountry")
        public var targetCountry: String?
        @Named("targetIndustry")
        public var targetIndustry: String?
        public var tlp: String?

        public init(
            datasetId: String,
            attacker: String? = nil,
            attackerCountry: String? = nil,
            category: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            event: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            insight: String? = nil,
            raw: Cloudflare.Raw2? = nil,
            targetCountry: String? = nil,
            targetIndustry: String? = nil,
            tlp: String? = nil
        ) {
            self.datasetId = datasetId
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.category = category
            self.createdAt = createdAt
            self.date = date
            self.event = event
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.insight = insight
            self.raw = raw
            self.targetCountry = targetCountry
            self.targetIndustry = targetIndustry
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEventId: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        public var attacker: String?
        @Named("attackerCountry")
        public var attackerCountry: String?
        public var category: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var event: String?
        public var indicator: String?
        @Named("indicatorType")
        public var indicatorType: String?
        public var insight: String?
        public var raw: Cloudflare.Raw2?
        @Named("targetCountry")
        public var targetCountry: String?
        @Named("targetIndustry")
        public var targetIndustry: String?
        public var tlp: String?

        public init(
            datasetId: String,
            attacker: String? = nil,
            attackerCountry: String? = nil,
            category: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            event: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            insight: String? = nil,
            raw: Cloudflare.Raw2? = nil,
            targetCountry: String? = nil,
            targetIndustry: String? = nil,
            tlp: String? = nil
        ) {
            self.datasetId = datasetId
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.category = category
            self.createdAt = createdAt
            self.date = date
            self.event = event
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.insight = insight
            self.raw = raw
            self.targetCountry = targetCountry
            self.targetIndustry = targetIndustry
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case date
        case event
        case indicator
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case like
        case contains
        case startsWith
        case endsWith
        case find
        case notContains
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case date
        case event
        case indicator
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in`
        case notIn
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case event
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case containsAny
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case killChain
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case killChain
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in`
        case notIn
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2 {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`true`(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`false`(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._1(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._0(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number2(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 7 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .`true`(let value): try String.fields.serialize(value, into: &node)
                case .`false`(let value): try String.fields.serialize(value, into: &node)
                case ._1(let value): try String.fields.serialize(value, into: &node)
                case ._0(let value): try String.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .number2(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hasChildren
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case `true`(String)
        case `false`(String)
        case number(Double)
        case number2(Double)
        case _1(String)
        case _0(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`true`(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`false`(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._1(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._0(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number2(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 7 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .`true`(let value): try String.fields.serialize(value, into: &node)
                case .`false`(let value): try String.fields.serialize(value, into: &node)
                case ._1(let value): try String.fields.serialize(value, into: &node)
                case ._0(let value): try String.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .number2(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hasChildren
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in`
        case notIn
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2 {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case `true`(String)
        case `false`(String)
        case number(Double)
        case number2(Double)
        case _1(String)
        case _0(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.fields, node) { return .object(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.fields, node) { return .object2(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.fields, node) { return .object3(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.fields, node) { return .killChain(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.fields, node) { return .killChain2(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.fields, node) { return .hasChildren(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.fields, node) { return .hasChildren2(value) }
                throw .shape(path: [], expected: "one of 7 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.fields.serialize(value, into: &node)
                case .object2(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.fields.serialize(value, into: &node)
                case .object3(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.fields.serialize(value, into: &node)
                case .killChain(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.fields.serialize(value, into: &node)
                case .killChain2(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.fields.serialize(value, into: &node)
                case .hasChildren(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.fields.serialize(value, into: &node)
                case .hasChildren2(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.Op
        public var value: String

        public init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object.Op,
            value: String
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object2: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.Op
        public var value: [String]

        public init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2.Op,
            value: [String]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object3: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Field
        public let op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Op
        public var value: [String]

        public init(field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Field, value: [String]) {
            self.field = field
            self.value = value
            self.op = .containsAny
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3.Op,
            value: [String]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct KillChain: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Op
        public var value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Value

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Value
        ) {
            self.op = op
            self.value = value
            self.field = .killChain
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct KillChain2: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Op
        public var value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Value]

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Value]
        ) {
            self.op = op
            self.value = value
            self.field = .killChain
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2.Value]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct HasChildren: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Op
        public var value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Value

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Value
        ) {
            self.op = op
            self.value = value
            self.field = .hasChildren
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search {
    @Form(keys: .snake, arrays: .repeated)
    public struct HasChildren2: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Op
        public var value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Value]

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Value]
        ) {
            self.op = op
            self.value = value
            self.field = .hasChildren
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2.Value]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case date
        case event
        case indicator
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
        case like
        case contains
        case startsWith
        case endsWith
        case find
        case notContains
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case date
        case event
        case indicator
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in`
        case notIn
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attacker
        case attackerCountry
        case category
        case createdAt
        case event
        case indicatorType
        case mitreAttack
        case mitreCapec
        case tags
        case targetCountry
        case targetIndustry
        case tlp
        case uuid
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case containsAny
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case killChain
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case killChain
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in`
        case notIn
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2 {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`true`(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`false`(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._1(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._0(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number2(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 7 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .`true`(let value): try String.fields.serialize(value, into: &node)
                case .`false`(let value): try String.fields.serialize(value, into: &node)
                case ._1(let value): try String.fields.serialize(value, into: &node)
                case ._0(let value): try String.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .number2(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hasChildren
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case equals
        case not
        case gt
        case gte
        case lt
        case lte
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case `true`(String)
        case `false`(String)
        case number(Double)
        case number2(Double)
        case _1(String)
        case _0(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Bool.fields, node) { return .flag(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`true`(value) }
                if let value = Cloudflare.read(String.fields, node) { return .`false`(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._1(value) }
                if let value = Cloudflare.read(String.fields, node) { return ._0(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Double.fields, node) { return .number2(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 7 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .`true`(let value): try String.fields.serialize(value, into: &node)
                case .`false`(let value): try String.fields.serialize(value, into: &node)
                case ._1(let value): try String.fields.serialize(value, into: &node)
                case ._0(let value): try String.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .number2(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2 {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hasChildren
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2 {
    public enum Op: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in`
        case notIn
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2 {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case `true`(String)
        case `false`(String)
        case number(Double)
        case number2(Double)
        case _1(String)
        case _0(String)
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.fields, node) { return .object(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.fields, node) { return .object2(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.fields, node) { return .object3(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.fields, node) { return .killChain(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.fields, node) { return .killChain2(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.fields, node) { return .hasChildren(value) }
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.fields, node) { return .hasChildren2(value) }
                throw .shape(path: [], expected: "one of 7 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.fields.serialize(value, into: &node)
                case .object2(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.fields.serialize(value, into: &node)
                case .object3(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.fields.serialize(value, into: &node)
                case .killChain(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.fields.serialize(value, into: &node)
                case .killChain2(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.fields.serialize(value, into: &node)
                case .hasChildren(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.fields.serialize(value, into: &node)
                case .hasChildren2(let value): try CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.Op
        public var value: String

        public init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object.Op,
            value: String
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object2: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.Op
        public var value: [String]

        public init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2.Op,
            value: [String]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object3: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Field
        public let op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Op
        public var value: [String]

        public init(field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Field, value: [String]) {
            self.field = field
            self.value = value
            self.op = .containsAny
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3.Op,
            value: [String]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct KillChain: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Op
        public var value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Value

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Value
        ) {
            self.op = op
            self.value = value
            self.field = .killChain
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct KillChain2: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Op
        public var value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Value]

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Value]
        ) {
            self.op = op
            self.value = value
            self.field = .killChain
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2.Value]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct HasChildren: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Op
        public var value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Value

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Value
        ) {
            self.op = op
            self.value = value
            self.field = .hasChildren
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Op,
            value: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches {
    @Form(keys: .snake, arrays: .repeated)
    public struct HasChildren2: Hashable, Sendable, Form.Coded {
        public let field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Field
        public var op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Op
        public var value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Value]

        public init(
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Value]
        ) {
            self.op = op
            self.value = value
            self.field = .hasChildren
        }

        private init(
            field: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Field,
            op: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Op,
            value: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2.Value]
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery {
    public indirect enum Search: Hashable, Sendable, Form.Coded {
        case object(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object)
        case object2(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object2)
        case object3(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.Object3)
        case killChain(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain)
        case killChain2(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.KillChain2)
        case hasChildren(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren)
        case hasChildren2(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search.HasChildren2)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery {
    public indirect enum SearchBranches: Hashable, Sendable, Form.Coded {
        case object(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object)
        case object2(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object2)
        case object3(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.Object3)
        case killChain(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain)
        case killChain2(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.KillChain2)
        case hasChildren(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren)
        case hasChildren2(CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches.HasChildren2)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case stix2
        case taxii
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case stix2
        case taxii
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId.Order {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Aggregate = CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Attackers = CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias ById = CloudflareContracts2.Accounts.CloudforceOne.Events.ById
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Categories = CloudflareContracts2.Accounts.CloudforceOne.Events.Categories
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Countries = CloudflareContracts2.Accounts.CloudforceOne.Events.Countries
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Create = CloudflareContracts2.Accounts.CloudforceOne.Events.Create
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Dataset = CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Datasets = CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias EventCategories = CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias EventTag = CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Graph = CloudflareContracts2.Accounts.CloudforceOne.Events.Graph
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Graphql = CloudflareContracts2.Accounts.CloudforceOne.Events.Graphql
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias IndicatorTypes = CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias LegacyIndicatorTypes = CloudflareContracts2.Accounts.CloudforceOne.Events.LegacyIndicatorTypes
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Indicators = CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Queries = CloudflareContracts3.Accounts.CloudforceOne.Events.Queries
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Raw = CloudflareContracts3.Accounts.CloudforceOne.Events.Raw
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Relate = CloudflareContracts3.Accounts.CloudforceOne.Events.Relate
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Relationships = CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias TagCategories = CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Tags = CloudflareContracts3.Accounts.CloudforceOne.Events.Tags
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias TargetIndustries = CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Update = CloudflareContracts3.Accounts.CloudforceOne.Events.Update
}

extension CloudflareContracts47.Accounts.CloudforceOne.Events {
    public typealias Delete = CloudflareContracts3.Accounts.CloudforceOne.Events.Delete
}
