public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts20.Accounts.Gateway.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Lists.Upload.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Upload: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Lists.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/lists/upload"
        HTTP.Body.multipart(CloudflareContracts20.Accounts.Gateway.Lists.Upload.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Upload {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Upload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Upload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                listId: String,
                _ query: CloudflareContracts20.Accounts.Gateway.Lists.Items.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListItemResponseCollection
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Items: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Lists.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        \.listId
        "items"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Lists.Items.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayListItemResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayListItemResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Items {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Items.Request {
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

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var upload: CloudflareContracts20.Accounts.Gateway.Lists.Upload { get }
            var items: CloudflareContracts20.Accounts.Gateway.Lists.Items { get }
            func list(accountId: String, _ query: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection3
            func create(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Lists.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponseWithListItems
            func get(accountId: String, listId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListSingleResponse
            func replace(
                accountId: String,
                listId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListSingleResponse
            func update(
                accountId: String,
                listId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Lists.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListSingleResponse
            func delete(accountId: String, listId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponseWithListItems.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponseWithListItems.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        \.listId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayListSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayListSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        \.listId
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayListSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayListSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        \.listId
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Lists.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayListSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayListSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/lists"
        \.listId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.TypeValue?
        public var filter: [String]?
        public var search: String?
        public var orderBy: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.Direction?

        public init(
            type: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.TypeValue? = nil,
            filter: [String]? = nil,
            search: String? = nil,
            orderBy: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.Direction? = nil
        ) {
            self.type = type
            self.filter = filter
            self.search = search
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.TypeValue
        public var description: String?
        public var items: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.Items]?

        public init(
            name: String,
            type: CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.TypeValue,
            description: String? = nil,
            items: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.Items]? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.items = items
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var items: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace.Items]?

        public init(name: String, description: String? = nil, items: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace.Items]? = nil) {
            self.name = name
            self.description = description
            self.items = items
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var append: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Update.Append]?
        public var remove: [String]?

        public init(append: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Update.Append]? = nil, remove: [String]? = nil) {
            self.append = append
            self.remove = remove
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serial = "SERIAL"
        case url = "URL"
        case domain = "DOMAIN"
        case email = "EMAIL"
        case ip = "IP"
        case category = "CATEGORY"
        case location = "LOCATION"
        case device = "DEVICE"
        case aaguid = "AAGUID"
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case itemCount = "item_count"
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERIAL": .serial
            case "URL": .url
            case "DOMAIN": .domain
            case "EMAIL": .email
            case "IP": .ip
            case "CATEGORY": .category
            case "LOCATION": .location
            case "DEVICE": .device
            case "AAGUID": .aaguid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serial: "SERIAL"
        case .url: "URL"
        case .domain: "DOMAIN"
        case .email: "EMAIL"
        case .ip: "IP"
        case .category: "CATEGORY"
        case .location: "LOCATION"
        case .device: "DEVICE"
        case .aaguid: "AAGUID"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var value: String?

        public init(description: String? = nil, value: String? = nil) {
            self.description = description
            self.value = value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serial
        case url
        case domain
        case email
        case ip
        case category
        case location
        case device
        case aaguid
        case other(String)
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var value: String?

        public init(description: String? = nil, value: String? = nil) {
            self.description = description
            self.value = value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Lists.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Append: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var value: String?

        public init(description: String? = nil, value: String? = nil) {
            self.description = description
            self.value = value
        }
    }
}
