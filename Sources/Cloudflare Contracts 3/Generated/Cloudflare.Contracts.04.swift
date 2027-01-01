public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actors: Actors.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagListReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/categories/actors"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var value: String?
        public var filters: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters]?

        public init(
            page: Int64? = nil,
            pageSize: Int64? = nil,
            value: String? = nil,
            filters: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters]? = nil
        ) {
            self.page = page
            self.pageSize = pageSize
            self.value = value
            self.filters = filters
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value.List {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Double.fields, node) { return .number(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value.List.fields), node) {
                    return .list(value)
                }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)

                case .list(let value):
                    try Form.Repeated(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value.List.fields).serialize(value, into: &node)

                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value {
    public indirect enum List: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case list([CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value.List])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var field: String
        public var op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value?

        public init(
            field: String,
            op: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters.Value? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/categories/create"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var schema: [Cloudflare.CloudforceOneEventsFieldDefinition]?

        public init(name: String, description: String? = nil, schema: [Cloudflare.CloudforceOneEventsFieldDefinition]? = nil) {
            self.name = name
            self.description = description
            self.schema = schema
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            var actors: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors { get }
            var create: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Reply.GetAccountIdQuery
            func get(accountId: String, categoryUuid: String) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply
            func update(
                accountId: String,
                categoryUuid: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply
            func delete(accountId: String, categoryUuid: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/categories"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request.GetAccountIdQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.GetAccountIdCategoryUuid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/tags/categories/actors")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/categories"
        \.categoryUuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/categories"
        \.categoryUuid
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/categories"
        \.categoryUuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var search: String?

        public init(search: String? = nil) {
            self.search = search
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var schema: [Cloudflare.CloudforceOneEventsFieldDefinition]?

        public init(description: String? = nil, name: String? = nil, schema: [Cloudflare.CloudforceOneEventsFieldDefinition]? = nil) {
            self.description = description
            self.name = name
            self.schema = schema
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var categories: [Cloudflare.GetTagCategoryDetailReply]

        public init(categories: [Cloudflare.GetTagCategoryDetailReply]) {
            self.categories = categories
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.Tags3
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tags/create"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: String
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

        public init(
            value: String,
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
            tlp: String? = nil
        ) {
            self.value = value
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
        }
    }
}
