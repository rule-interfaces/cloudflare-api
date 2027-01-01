public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts41.Zones.Settings.Zaraz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Default: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/default"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply.GetHeaders, Cloudflare.ZarazZarazConfigReturn>
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Export: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/export"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply.GetHeaders>, HTTP.Reply.JSON<Cloudflare.ZarazZarazConfigReturn.Codec>>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.ZarazZarazConfigReturn.coder)),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Export {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply.GetHeaders {
    public static var names: [String] { ["Content-Disposition"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition)
    }

    public var values: Values { .init(contentDisposition: contentDisposition) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigHistoryResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Configs: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/history/configs"
        HTTP.Query.form(CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazConfigHistoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazConfigHistoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Configs {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: Cloudflare.Joined<Int64>

        public init(ids: Cloudflare.Joined<Int64>) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            var configs: CloudflareContracts41.Zones.Settings.Zaraz.History.Configs { get }
            func list(zoneId: String, _ query: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazHistoryResponse
            func replace(zoneId: String, _ request: Int64) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/history"
        HTTP.Query.form(CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazHistoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazHistoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/history"
        HTTP.Body.json(Int64.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        @Named("sortField")
        public var sortField: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortField?
        @Named("sortOrder")
        public var sortOrder: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortOrder?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            sortField: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortField? = nil,
            sortOrder: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortOrder? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.sortField = sortField
            self.sortOrder = sortOrder
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case userId = "user_id"
        case description
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Zaraz.Publish.Reply.Create
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Publish: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.Publish.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/publish"
        HTTP.Body.json(String.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.Zaraz.Publish.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.Zaraz.Publish.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Publish {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Publish.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: String

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: String) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflow: Workflow.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazWorkflowResponse
            func replace(zoneId: String, _ request: String) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazWorkflowResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Workflow: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.Workflow.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/workflow"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazWorkflowResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazWorkflowResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Workflow.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/workflow"
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazWorkflowResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazWorkflowResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zaraz: Zaraz.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts41.Zones.Settings.Zaraz.Config { get }
            var `default`: CloudflareContracts41.Zones.Settings.Zaraz.Default { get }
            var export: CloudflareContracts41.Zones.Settings.Zaraz.Export { get }
            var history: CloudflareContracts41.Zones.Settings.Zaraz.History { get }
            var publish: CloudflareContracts41.Zones.Settings.Zaraz.Publish { get }
            var workflow: CloudflareContracts41.Zones.Settings.Zaraz.Workflow { get }
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz: HTTP.Interface {}
