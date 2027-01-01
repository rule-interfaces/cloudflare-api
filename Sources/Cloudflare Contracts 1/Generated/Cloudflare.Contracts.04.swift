public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Servers: Servers.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply
            func get(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply
            func replace(
                accountId: String,
                id: String,
                _ request: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply
            func delete(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply
            func sync(accountId: String, id: String) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/servers"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/servers"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreateServersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreateServersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/servers"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreateServersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreateServersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/servers"
        \.id
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreateServersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreateServersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/servers"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreateServersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreateServersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Sync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/servers"
        \.id
        "sync"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.search = search
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authType: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.AuthType
        public var hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: String
        public var name: String
        public var authCredentials: String?
        public var automaticXaaEnabled: Bool?
        public var clientSecret: String?
        public var description: String?
        public var isSharedOauthCallbackEnabled: Bool?
        public var secureWebGateway: Bool?
        public var updatedPrompts: [Cloudflare.UpdatedPrompts2]?
        public var updatedTools: [Cloudflare.UpdatedPrompts2]?
        public var xaaMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.XaaMode?

        public init(
            authType: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.AuthType,
            hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: String,
            name: String,
            authCredentials: String? = nil,
            automaticXaaEnabled: Bool? = nil,
            clientSecret: String? = nil,
            description: String? = nil,
            isSharedOauthCallbackEnabled: Bool? = nil,
            secureWebGateway: Bool? = nil,
            updatedPrompts: [Cloudflare.UpdatedPrompts2]? = nil,
            updatedTools: [Cloudflare.UpdatedPrompts2]? = nil,
            xaaMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.XaaMode? = nil
        ) {
            self.authType = authType
            self.hostname = hostname
            self.id = id
            self.name = name
            self.authCredentials = authCredentials
            self.automaticXaaEnabled = automaticXaaEnabled
            self.clientSecret = clientSecret
            self.description = description
            self.isSharedOauthCallbackEnabled = isSharedOauthCallbackEnabled
            self.secureWebGateway = secureWebGateway
            self.updatedPrompts = updatedPrompts
            self.updatedTools = updatedTools
            self.xaaMode = xaaMode
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authCredentials: String?
        public var automaticXaaEnabled: Bool?
        public var clientSecret: String?
        public var description: String?
        public var isSharedOauthCallbackEnabled: Bool?
        public var name: String?
        public var secureWebGateway: Bool?
        public var updatedPrompts: [Cloudflare.UpdatedPrompts2]?
        public var updatedTools: [Cloudflare.UpdatedPrompts2]?
        public var xaaMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace.XaaMode?

        public init(
            authCredentials: String? = nil,
            automaticXaaEnabled: Bool? = nil,
            clientSecret: String? = nil,
            description: String? = nil,
            isSharedOauthCallbackEnabled: Bool? = nil,
            name: String? = nil,
            secureWebGateway: Bool? = nil,
            updatedPrompts: [Cloudflare.UpdatedPrompts2]? = nil,
            updatedTools: [Cloudflare.UpdatedPrompts2]? = nil,
            xaaMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace.XaaMode? = nil
        ) {
            self.authCredentials = authCredentials
            self.automaticXaaEnabled = automaticXaaEnabled
            self.clientSecret = clientSecret
            self.description = description
            self.isSharedOauthCallbackEnabled = isSharedOauthCallbackEnabled
            self.name = name
            self.secureWebGateway = secureWebGateway
            self.updatedPrompts = updatedPrompts
            self.updatedTools = updatedTools
            self.xaaMode = xaaMode
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers {
    public enum Reply {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result8]
        public var success: Bool

        public init(result: [Cloudflare.Result8], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sync: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Result
        public var success: Bool

        public init(result: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth": .oauth
            case "bearer": .bearer
            case "unauthenticated": .unauthenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth: "oauth"
        case .bearer: "bearer"
        case .unauthenticated: "unauthenticated"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.XaaMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "allow_unadvertised": .allowUnadvertised
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .allowUnadvertised: "allow_unadvertised"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case bearer
        case unauthenticated
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create {
    public enum XaaMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case allowUnadvertised
        case off
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authType": authType as Any,
                "hostname": hostname as Any,
                "id": id as Any,
                "name": name as Any,
                "authCredentials": authCredentials.map { _ in "hidden" } as Any,
                "automaticXaaEnabled": automaticXaaEnabled as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "description": description as Any,
                "isSharedOauthCallbackEnabled": isSharedOauthCallbackEnabled as Any,
                "secureWebGateway": secureWebGateway as Any,
                "updatedPrompts": updatedPrompts as Any,
                "updatedTools": updatedTools as Any,
                "xaaMode": xaaMode as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace.XaaMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "allow_unadvertised": .allowUnadvertised
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .allowUnadvertised: "allow_unadvertised"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace {
    public enum XaaMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case allowUnadvertised
        case off
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authCredentials": authCredentials.map { _ in "hidden" } as Any,
                "automaticXaaEnabled": automaticXaaEnabled as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "description": description as Any,
                "isSharedOauthCallbackEnabled": isSharedOauthCallbackEnabled as Any,
                "name": name as Any,
                "secureWebGateway": secureWebGateway as Any,
                "updatedPrompts": updatedPrompts as Any,
                "updatedTools": updatedTools as Any,
                "xaaMode": xaaMode as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "waiting": .waiting
            case "ready": .ready
            case "stale": .stale
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waiting: "waiting"
        case .ready: "ready"
        case .stale: "stale"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waiting
        case ready
        case stale
        case error
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var errorDetails: Cloudflare.ErrorDetails?
        public var status: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Result.Status?

        public init(error: String? = nil, errorDetails: Cloudflare.ErrorDetails? = nil, status: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync.Result.Status? = nil) {
            self.error = error
            self.errorDetails = errorDetails
            self.status = status
        }
    }
}
