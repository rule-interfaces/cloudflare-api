public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var categories: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories { get }
            var create: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create { get }
            var indicators: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators { get }
            var relationships: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships { get }
            func list(accountId: String, _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.GetTagListReply
            func get(accountId: String, tagUuid: String) async throws(Cloudflare.Failure) -> Cloudflare.Tags3
            func update(accountId: String, tagUuid: String, _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.Tags3
            func delete(accountId: String, tagUuid: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/tags/categories")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags"
        \.tagUuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var search: String?
        @Named("categoryUuid")
        public var categoryUuid: String?
        public var filters: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters]?
        public var cache: String?

        public init(
            page: Int64? = nil,
            pageSize: Int64? = nil,
            search: String? = nil,
            categoryUuid: String? = nil,
            filters: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters]? = nil,
            cache: String? = nil
        ) {
            self.page = page
            self.pageSize = pageSize
            self.search = search
            self.categoryUuid = categoryUuid
            self.filters = filters
            self.cache = cache
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("activeDuration")
        public var activeDuration: Cloudflare.ActiveDuration?
        @Named("actorCategory")
        public var actorCategory: Cloudflare.ActiveDuration?
        @Named("aliasGroupNames")
        public var aliasGroupNames: [String]?
        @Named("aliasGroupNamesInternal")
        public var aliasGroupNamesInternal: [String]?
        public var aliases: [Cloudflare.Aliases]?
        @Named("attributionOrganization")
        public var attributionOrganization: Cloudflare.ActiveDuration?
        @Named("categoryUuid")
        public var categoryUuid: String?
        public var confidence: Int64?
        @Named("dateOfDiscovery")
        public var dateOfDiscovery: String?
        public var description: String?
        @Named("externalReferenceLinks")
        public var externalReferenceLinks: [String]?
        @Named("externalReferences")
        public var externalReferences: [Cloudflare.ExternalReferences]?
        @Named("internalAliases")
        public var internalAliases: [Cloudflare.Aliases]?
        @Named("internalDescription")
        public var internalDescription: String?
        @Named("lastSeen")
        public var lastSeen: String?
        public var motive: Cloudflare.ActiveDuration?
        @Named("opsecLevel")
        public var opsecLevel: Cloudflare.ActiveDuration?
        @Named("originCountryISO")
        public var originCountryIso: Cloudflare.ActiveDuration?
        public var priority: Cloudflare.Priority?
        public var properties: JSON?
        @Named("sophisticationLevel")
        public var sophisticationLevel: Cloudflare.ActiveDuration?
        public var tlp: String?
        public var value: String?

        public init(
            activeDuration: Cloudflare.ActiveDuration? = nil,
            actorCategory: Cloudflare.ActiveDuration? = nil,
            aliasGroupNames: [String]? = nil,
            aliasGroupNamesInternal: [String]? = nil,
            aliases: [Cloudflare.Aliases]? = nil,
            attributionOrganization: Cloudflare.ActiveDuration? = nil,
            categoryUuid: String? = nil,
            confidence: Int64? = nil,
            dateOfDiscovery: String? = nil,
            description: String? = nil,
            externalReferenceLinks: [String]? = nil,
            externalReferences: [Cloudflare.ExternalReferences]? = nil,
            internalAliases: [Cloudflare.Aliases]? = nil,
            internalDescription: String? = nil,
            lastSeen: String? = nil,
            motive: Cloudflare.ActiveDuration? = nil,
            opsecLevel: Cloudflare.ActiveDuration? = nil,
            originCountryIso: Cloudflare.ActiveDuration? = nil,
            priority: Cloudflare.Priority? = nil,
            properties: JSON? = nil,
            sophisticationLevel: Cloudflare.ActiveDuration? = nil,
            tlp: String? = nil,
            value: String? = nil
        ) {
            self.activeDuration = activeDuration
            self.actorCategory = actorCategory
            self.aliasGroupNames = aliasGroupNames
            self.aliasGroupNamesInternal = aliasGroupNamesInternal
            self.aliases = aliases
            self.attributionOrganization = attributionOrganization
            self.categoryUuid = categoryUuid
            self.confidence = confidence
            self.dateOfDiscovery = dateOfDiscovery
            self.description = description
            self.externalReferenceLinks = externalReferenceLinks
            self.externalReferences = externalReferences
            self.internalAliases = internalAliases
            self.internalDescription = internalDescription
            self.lastSeen = lastSeen
            self.motive = motive
            self.opsecLevel = opsecLevel
            self.originCountryIso = originCountryIso
            self.priority = priority
            self.properties = properties
            self.sophisticationLevel = sophisticationLevel
            self.tlp = tlp
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value.List {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value.List.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value.List.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value {
    public indirect enum List: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters {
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
        case `in`
        case find
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case list([CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value.List])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var field: String
        public var op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value?

        public init(
            field: String,
            op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters.Value? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Catalog: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Catalog.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/targetIndustries/catalog"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TargetIndustries: TargetIndustries.Interface, Sendable {
        public protocol Interface {
            var catalog: CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Catalog { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/targetIndustries"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Request.GetQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]?

        public init(datasetIds: [String]? = nil) {
            self.datasetIds = datasetIds
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Reply.Update
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/update/bulk"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String
        @Named("eventIds")
        public var eventIds: [String]
        public var updates: CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update.Updates

        public init(datasetId: String, eventIds: [String], updates: CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update.Updates) {
            self.datasetId = datasetId
            self.eventIds = eventIds
            self.updates = updates
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("failedCount")
        public var failedCount: Double
        @Named("updatedCount")
        public var updatedCount: Double
        public var failures: [CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Reply.Update.Failures]?

        public init(failedCount: Double, updatedCount: Double, failures: [CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Reply.Update.Failures]? = nil) {
            self.failedCount = failedCount
            self.updatedCount = updatedCount
            self.failures = failures
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updates: Hashable, Sendable, JSON.Coded {
        public var attacker: String?
        @Named("attackerCountry")
        public var attackerCountry: String?
        public var category: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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
            attacker: String? = nil,
            attackerCountry: String? = nil,
            category: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            event: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            insight: String? = nil,
            raw: Cloudflare.Raw2? = nil,
            targetCountry: String? = nil,
            targetIndustry: String? = nil,
            tlp: String? = nil
        ) {
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.category = category
            self.createdAt = createdAt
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failures: Hashable, Sendable, JSON.Coded {
        public var error: String
        @Named("eventId")
        public var eventId: String

        public init(error: String, eventId: String) {
            self.error = error
            self.eventId = eventId
        }
    }
}
