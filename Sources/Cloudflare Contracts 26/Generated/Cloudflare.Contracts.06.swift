public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts26.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts26.Accounts.Roles.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionRoleResponse
            func get(accountId: String, roleId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleRoleResponse
        }
    }
}

extension CloudflareContracts26.Accounts.Roles: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "roles"
        HTTP.Query.form(CloudflareContracts26.Accounts.Roles.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionRoleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionRoleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "roles"
        \.roleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleRoleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleRoleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Roles {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Roles.Request {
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

extension CloudflareContracts26.Accounts.Rules.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkOperations: BulkOperations.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, operationId: String) async throws(Cloudflare.Failure) -> Cloudflare.ListsBulkOperationResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.BulkOperations: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Rules.Lists.BulkOperations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rules/lists/bulk_operations"
        \.operationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsBulkOperationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsBulkOperationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                listId: String,
                _ query: CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ListsItemsListResponseCollection
            func create(
                accountId: String,
                listId: String,
                _ request: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.CreateBody]
            ) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsAsyncResponse
            func replace(
                accountId: String,
                listId: String,
                _ request: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ReplaceBody]
            ) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsAsyncResponse
            func delete(
                accountId: String,
                listId: String,
                _ request: CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete
            ) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsAsyncResponse
            func get(accountId: String, listId: String, itemId: String) async throws(Cloudflare.Failure) -> Cloudflare.ListsItemResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/rules/lists/bulk_operations/{}")
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
        "items"
        HTTP.Query.form(CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsItemsListResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsItemsListResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
        "items"
        HTTP.Body.json([CloudflareContracts26.Accounts.Rules.Lists.Items.Request.CreateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListsAsyncResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListsAsyncResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
        "items"
        HTTP.Body.json([CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ReplaceBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListsAsyncResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListsAsyncResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
        "items"
        HTTP.Body.json(CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListsAsyncResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListsAsyncResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
        "items"
        \.itemId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsItemResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsItemResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var search: String?

        public init(cursor: String? = nil, perPage: Int64? = nil, search: String? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.search = search
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case listsListItemIpComment(Cloudflare.ListsListItemIpComment)
        indirect case listsListItemRedirectComment(Cloudflare.ListsListItemRedirectComment)
        indirect case listsListItemHostnameComment(Cloudflare.ListsListItemHostnameComment)
        indirect case listsListItemAsnComment(Cloudflare.ListsListItemAsnComment)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case listsListItemIpComment(Cloudflare.ListsListItemIpComment)
        indirect case listsListItemRedirectComment(Cloudflare.ListsListItemRedirectComment)
        indirect case listsListItemHostnameComment(Cloudflare.ListsListItemHostnameComment)
        indirect case listsListItemAsnComment(Cloudflare.ListsListItemAsnComment)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var items: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete.Items]?

        public init(items: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete.Items]? = nil) {
            self.items = items
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["ip"]) { return .listsListItemIpComment(try Cloudflare.ListsListItemIpComment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["redirect"]) { return .listsListItemRedirectComment(try Cloudflare.ListsListItemRedirectComment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["hostname"]) { return .listsListItemHostnameComment(try Cloudflare.ListsListItemHostnameComment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["asn"]) { return .listsListItemAsnComment(try Cloudflare.ListsListItemAsnComment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listsListItemIpComment(let value): try Cloudflare.ListsListItemIpComment.coder.json(value)
                case .listsListItemRedirectComment(let value): try Cloudflare.ListsListItemRedirectComment.coder.json(value)
                case .listsListItemHostnameComment(let value): try Cloudflare.ListsListItemHostnameComment.coder.json(value)
                case .listsListItemAsnComment(let value): try Cloudflare.ListsListItemAsnComment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ReplaceBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["ip"]) { return .listsListItemIpComment(try Cloudflare.ListsListItemIpComment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["redirect"]) { return .listsListItemRedirectComment(try Cloudflare.ListsListItemRedirectComment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["hostname"]) { return .listsListItemHostnameComment(try Cloudflare.ListsListItemHostnameComment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["asn"]) { return .listsListItemAsnComment(try Cloudflare.ListsListItemAsnComment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listsListItemIpComment(let value): try Cloudflare.ListsListItemIpComment.coder.json(value)
                case .listsListItemRedirectComment(let value): try Cloudflare.ListsListItemRedirectComment.coder.json(value)
                case .listsListItemHostnameComment(let value): try Cloudflare.ListsListItemHostnameComment.coder.json(value)
                case .listsListItemAsnComment(let value): try Cloudflare.ListsListItemAsnComment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts26.Accounts.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var bulkOperations: CloudflareContracts26.Accounts.Rules.Lists.BulkOperations { get }
            var items: CloudflareContracts26.Accounts.Rules.Lists.Items { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsResponseCollection
            func create(accountId: String, _ request: CloudflareContracts26.Accounts.Rules.Lists.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ListsListResponseCollection
            func get(accountId: String, listId: String) async throws(Cloudflare.Failure) -> Cloudflare.ListsListResponseCollection
            func replace(
                accountId: String,
                listId: String,
                _ request: CloudflareContracts26.Accounts.Rules.Lists.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ListsListResponseCollection
            func delete(accountId: String, listId: String) async throws(Cloudflare.Failure) -> Cloudflare.ListsListDeleteResponseCollection
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Rules.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rules/lists"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        HTTP.Body.json(CloudflareContracts26.Accounts.Rules.Lists.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
        HTTP.Body.json(CloudflareContracts26.Accounts.Rules.Lists.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "rules/lists"
        \.listId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListsListDeleteResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListsListDeleteResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Rules.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var kind: CloudflareContracts26.Accounts.Rules.Lists.Request.Create.Kind
        public var name: String
        public var description: String?

        public init(kind: CloudflareContracts26.Accounts.Rules.Lists.Request.Create.Kind, name: String, description: String? = nil) {
            self.kind = kind
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Request.Create.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "redirect": .redirect
            case "hostname": .hostname
            case "asn": .asn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .redirect: "redirect"
        case .hostname: "hostname"
        case .asn: "asn"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rules.Lists.Request.Create {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case redirect
        case hostname
        case asn
        case other(String)
    }
}

extension CloudflareContracts26.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var lists: CloudflareContracts26.Accounts.Rules.Lists { get }
        }
    }
}

extension CloudflareContracts26.Accounts.Rules: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, rulesetPhase: String) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List
            func get(accountId: String, rulesetPhase: String, rulesetVersion: String) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint/versions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rulesets/phases"
        \.rulesetPhase
        "entrypoint/versions"
        \.rulesetVersion
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: [CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result]
        public let success: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success
        public var resultInfo: Cloudflare.RulesetsResultInfo?

        public init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: [CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result],
            resultInfo: Cloudflare.RulesetsResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: [CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result],
            success: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success,
            resultInfo: Cloudflare.RulesetsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RulesetsMessage]
        public var messages: [Cloudflare.RulesetsMessage]
        public var result: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result
        public let success: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success

        public init(errors: [Cloudflare.RulesetsMessage], messages: [Cloudflare.RulesetsMessage], result: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RulesetsMessage],
            messages: [Cloudflare.RulesetsMessage],
            result: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result,
            success: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "custom": .custom
            case "root": .root
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .custom: "custom"
        case .root: "root"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case root
        case zone
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Success {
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

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: String
        public var kind: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind
        public var phase: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase
        public var description: String?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: String,
            kind: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Kind,
            phase: CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List.Result.Phase,
            description: String? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.version = version
            self.kind = kind
            self.phase = phase
            self.description = description
        }
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get.Success {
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

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
