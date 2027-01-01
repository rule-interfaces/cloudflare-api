public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                eventId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply]
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/by-id"
        \.eventId
        "relationships"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetId")
        public var datasetId: String
        public var direction: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.Direction?
        @Named("maxDepth")
        public var maxDepth: Int64?
        @Named("relationshipTypes")
        public var relationshipTypes: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.RelationshipTypes?
        @Named("indicatorTypeIds")
        public var indicatorTypeIds: [String]?
        @Named("includeParent")
        public var includeParent: Bool?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            datasetId: String,
            direction: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.Direction? = nil,
            maxDepth: Int64? = nil,
            relationshipTypes: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.RelationshipTypes? = nil,
            indicatorTypeIds: [String]? = nil,
            includeParent: Bool? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.datasetId = datasetId
            self.direction = direction
            self.maxDepth = maxDepth
            self.relationshipTypes = relationshipTypes
            self.indicatorTypeIds = indicatorTypeIds
            self.includeParent = includeParent
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.RelationshipTypes {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ancestors
        case descendants
        case both
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery {
    public indirect enum RelationshipTypes: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ById: ById.Interface, Sendable {
        public protocol Interface {
            var relationships: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships { get }
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.ById: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> [Cloudflare.GetCategoryListReply]
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Catalog: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Catalog.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories/catalog"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories/create"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("killChain")
        public var killChain: Int64
        public var name: String
        @Named("mitreAttack")
        public var mitreAttack: [String]?
        @Named("mitreCapec")
        public var mitreCapec: [String]?
        public var shortname: String?

        public init(killChain: Int64, name: String, mitreAttack: [String]? = nil, mitreCapec: [String]? = nil, shortname: String? = nil) {
            self.killChain = killChain
            self.name = name
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.shortname = shortname
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            var catalog: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Catalog { get }
            var create: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create { get }
            func list(accountId: String, _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.ListQuery) async throws(Cloudflare.Failure) -> [Cloudflare.GetCategoryListReply]
            func get(accountId: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
            func update(
                accountId: String,
                categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
            func updateCategoryId(
                accountId: String,
                categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.UpdateCategoryId
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
            func delete(accountId: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.ListQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/categories/catalog")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/categories/create")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.Update.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.UpdateCategoryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.UpdateCategoryId.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]?

        public init(datasetIds: [String]? = nil) {
            self.datasetIds = datasetIds
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("killChain")
        public var killChain: Int64?
        @Named("mitreAttack")
        public var mitreAttack: [String]?
        @Named("mitreCapec")
        public var mitreCapec: [String]?
        public var name: String?
        public var shortname: String?

        public init(killChain: Int64? = nil, mitreAttack: [String]? = nil, mitreCapec: [String]? = nil, name: String? = nil, shortname: String? = nil) {
            self.killChain = killChain
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.name = name
            self.shortname = shortname
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCategoryId: Hashable, Sendable, JSON.Coded {
        @Named("killChain")
        public var killChain: Int64?
        @Named("mitreAttack")
        public var mitreAttack: [String]?
        @Named("mitreCapec")
        public var mitreCapec: [String]?
        public var name: String?
        public var shortname: String?

        public init(killChain: Int64? = nil, mitreAttack: [String]? = nil, mitreCapec: [String]? = nil, name: String? = nil, shortname: String? = nil) {
            self.killChain = killChain
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.name = name
            self.shortname = shortname
        }
    }
}
