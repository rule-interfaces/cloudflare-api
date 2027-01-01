public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/relationships/create"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("childIds")
        public var childIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        @Named("datasetId")
        public var datasetId: String
        @Named("parentId")
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("relationshipType")
        public var relationshipType: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create.RelationshipType

        public init(
            childIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            datasetId: String,
            parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationshipType: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create.RelationshipType
        ) {
            self.childIds = childIds
            self.datasetId = datasetId
            self.parentId = parentId
            self.relationshipType = relationshipType
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var relationships: [CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Relationships]
        public var success: Bool
        @Named("childIds")
        public var childIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var errors: [CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Errors]?
        @Named("relationshipsCreated")
        public var relationshipsCreated: Double?

        public init(
            message: String,
            relationships: [CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Relationships],
            success: Bool,
            childIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            errors: [CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Errors]? = nil,
            relationshipsCreated: Double? = nil
        ) {
            self.message = message
            self.relationships = relationships
            self.success = success
            self.childIds = childIds
            self.errors = errors
            self.relationshipsCreated = relationshipsCreated
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create.RelationshipType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "related_to": .relatedTo
            case "caused_by": .causedBy
            case "attributed_to": .attributedTo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relatedTo: "related_to"
        case .causedBy: "caused_by"
        case .attributedTo: "attributed_to"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create {
    public enum RelationshipType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relatedTo
        case causedBy
        case attributedTo
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Relationships.RelationshipType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "related_to": .relatedTo
            case "caused_by": .causedBy
            case "attributed_to": .attributedTo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relatedTo: "related_to"
        case .causedBy: "caused_by"
        case .attributedTo: "attributed_to"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Relationships {
    public enum RelationshipType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relatedTo
        case causedBy
        case attributedTo
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        @Named("childId")
        public var childId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var error: String
        @Named("errorType")
        public var errorType: String?

        public init(childId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, error: String, errorType: String? = nil) {
            self.childId = childId
            self.error = error
            self.errorType = errorType
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationships: Hashable, Sendable, JSON.Coded {
        @Named("childDatasetId")
        public var childDatasetId: String
        @Named("childId")
        public var childId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("parentDatasetId")
        public var parentDatasetId: String
        @Named("parentId")
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("relationshipType")
        public var relationshipType: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Relationships.RelationshipType

        public init(
            childDatasetId: String,
            childId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            parentDatasetId: String,
            parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationshipType: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create.Relationships.RelationshipType
        ) {
            self.childDatasetId = childDatasetId
            self.childId = childId
            self.parentDatasetId = parentDatasetId
            self.parentId = parentId
            self.relationshipType = relationshipType
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var create: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create { get }
            func list(
                accountId: String,
                eventId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply]
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/events/categories/{}",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}",
            "client/v4/accounts/{}/cloudforce-one/events/queries/{}",
            "client/v4/accounts/{}/cloudforce-one/events/tag-categories/{}",
            "client/v4/accounts/{}/cloudforce-one/events/tags/{}"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
        "relationships"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetId")
        public var datasetId: String
        public var direction: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.Direction?
        @Named("maxDepth")
        public var maxDepth: Int64?
        @Named("relationshipTypes")
        public var relationshipTypes: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.RelationshipTypes?
        @Named("indicatorTypeIds")
        public var indicatorTypeIds: [String]?
        @Named("includeParent")
        public var includeParent: Bool?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            datasetId: String,
            direction: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.Direction? = nil,
            maxDepth: Int64? = nil,
            relationshipTypes: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.RelationshipTypes? = nil,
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.RelationshipTypes {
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ancestors
        case descendants
        case both
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery {
    public indirect enum RelationshipTypes: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagCategories: TagCategories.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, categoryUuid: String) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply
            func update(
                accountId: String,
                categoryUuid: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply
            func delete(accountId: String, categoryUuid: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tag-categories"
        \.categoryUuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tag-categories"
        \.categoryUuid
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/tag-categories"
        \.categoryUuid
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Request {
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
