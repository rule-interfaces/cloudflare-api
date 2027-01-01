public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> [Cloudflare.GetPermissionListReply]
            func create(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetPermissionListReply
            func replace(
                accountId: String,
                datasetId: String,
                grantId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply
            func delete(accountId: String, datasetId: String, grantId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "permissions"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "permissions"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "permissions"
        \.grantId
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteGroupDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteGroupDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "permissions"
        \.grantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteGroupDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteGroupDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.Role
        @Named("subjectId")
        public var subjectId: String
        @Named("subjectType")
        public var subjectType: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.SubjectType

        public init(
            role: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.Role,
            subjectId: String,
            subjectType: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.SubjectType
        ) {
            self.role = role
            self.subjectId = subjectId
            self.subjectType = subjectType
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var role: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace.Role

        public init(role: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace.Role) {
            self.role = role
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case group
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                datasetId: String,
                tagUuid: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetTagIndicatorsListReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "tags"
        \.tagUuid
        "indicators"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("indicatorType")
        public var indicatorType: String?
        @Named("relatedEvent")
        public var relatedEvent: [String]?
        public var search: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search]?

        public init(
            page: Int64? = nil,
            pageSize: Int64? = nil,
            indicatorType: String? = nil,
            relatedEvent: [String]? = nil,
            search: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search]? = nil
        ) {
            self.page = page
            self.pageSize = pageSize
            self.indicatorType = indicatorType
            self.relatedEvent = relatedEvent
            self.search = search
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Field {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Op {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Value {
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

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search {
    public enum Field: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case value
        case indicatorType
        case uuid
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search {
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

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Search: Hashable, Sendable, Form.Coded {
        public var field: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Field
        public var op: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Op
        public var value: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Value

        public init(
            field: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Field,
            op: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Op,
            value: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search.Value
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}
