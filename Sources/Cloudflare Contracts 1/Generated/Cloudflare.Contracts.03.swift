public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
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

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Portals: Portals.Interface, Sendable {
        public protocol Interface {
            var servers: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreatePortalsReply
            func get(accountId: String, portalId: String) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreatePortalsReply
            func replace(
                accountId: String,
                portalId: String,
                _ request: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreatePortalsReply
            func delete(accountId: String, portalId: String) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/portals"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/portals"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreatePortalsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreatePortalsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/portals"
        \.portalId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreatePortalsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreatePortalsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/portals"
        \.portalId
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiCreatePortalsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiCreatePortalsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/portals"
        \.portalId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request {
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

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var id: String
        public var name: String
        public var allowCodeMode: Bool?
        public var codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create.CodeMode?
        public var description: String?
        public var secureWebGateway: Bool?
        public var servers: [Cloudflare.Servers]?

        public init(
            hostname: String,
            id: String,
            name: String,
            allowCodeMode: Bool? = nil,
            codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create.CodeMode? = nil,
            description: String? = nil,
            secureWebGateway: Bool? = nil,
            servers: [Cloudflare.Servers]? = nil
        ) {
            self.hostname = hostname
            self.id = id
            self.name = name
            self.allowCodeMode = allowCodeMode
            self.codeMode = codeMode
            self.description = description
            self.secureWebGateway = secureWebGateway
            self.servers = servers
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowCodeMode: Bool?
        public var codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace.CodeMode?
        public var description: String?
        public var hostname: String?
        public var name: String?
        public var secureWebGateway: Bool?
        public var servers: [Cloudflare.Servers]?

        public init(
            allowCodeMode: Bool? = nil,
            codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace.CodeMode? = nil,
            description: String? = nil,
            hostname: String? = nil,
            name: String? = nil,
            secureWebGateway: Bool? = nil,
            servers: [Cloudflare.Servers]? = nil
        ) {
            self.allowCodeMode = allowCodeMode
            self.codeMode = codeMode
            self.description = description
            self.hostname = hostname
            self.name = name
            self.secureWebGateway = secureWebGateway
            self.servers = servers
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals {
    public enum Reply {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result7]
        public var success: Bool

        public init(result: [Cloudflare.Result7], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Result
        public var success: Bool

        public init(result: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create.CodeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "opt_in": .optIn
            case "default_on": .defaultOn
            case "enforced": .enforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .optIn: "opt_in"
        case .defaultOn: "default_on"
        case .enforced: "enforced"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create {
    public enum CodeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case optIn
        case defaultOn
        case enforced
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace.CodeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "opt_in": .optIn
            case "default_on": .defaultOn
            case "enforced": .enforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .optIn: "opt_in"
        case .defaultOn: "default_on"
        case .enforced: "enforced"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace {
    public enum CodeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case optIn
        case defaultOn
        case enforced
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Result.CodeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "opt_in": .optIn
            case "default_on": .defaultOn
            case "enforced": .enforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .optIn: "opt_in"
        case .defaultOn: "default_on"
        case .enforced: "enforced"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Result {
    public enum CodeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case optIn
        case defaultOn
        case enforced
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var id: String
        public var name: String
        public var allowCodeMode: Bool?
        public var codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Result.CodeMode?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var description: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: String?
        public var secureWebGateway: Bool?

        public init(
            hostname: String,
            id: String,
            name: String,
            allowCodeMode: Bool? = nil,
            codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete.Result.CodeMode? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: String? = nil,
            secureWebGateway: Bool? = nil
        ) {
            self.hostname = hostname
            self.id = id
            self.name = name
            self.allowCodeMode = allowCodeMode
            self.codeMode = codeMode
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.secureWebGateway = secureWebGateway
        }
    }
}
