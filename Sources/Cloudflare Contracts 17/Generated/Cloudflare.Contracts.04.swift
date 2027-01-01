public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegoModules: RegoModules.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseRegoModule
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.RegoModules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoModule
            func get(accountId: String, regoModuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoModule
            func replace(
                accountId: String,
                regoModuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.RegoModules.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoModule
            func delete(accountId: String, regoModuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.RegoModules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/rego-modules"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseRegoModule.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseRegoModule.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/rego-modules"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.RegoModules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseRegoModule.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseRegoModule.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/rego-modules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseRegoModule.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseRegoModule.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/rego-modules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.RegoModules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseRegoModule.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseRegoModule.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/rego-modules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Direction?
        public var name: String?
        public var packagePath: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            packagePath: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.packagePath = packagePath
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var regoSource: String

        public init(name: String, regoSource: String) {
            self.name = name
            self.regoSource = regoSource
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var regoSource: String

        public init(name: String, regoSource: String) {
            self.name = name
            self.regoSource = regoSource
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantNodeBatchResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "nodes/batch"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantNodeBatchResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantNodeBatchResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var creates: [Cloudflare.CwsTenantNodeBody]
        public var deletes: [Cloudflare.CwsTenantNodeBatchDelete]
        public var updates: [Cloudflare.CwsTenantNodeBatchUpdate]

        public init(creates: [Cloudflare.CwsTenantNodeBody], deletes: [Cloudflare.CwsTenantNodeBatchDelete], updates: [Cloudflare.CwsTenantNodeBatchUpdate]) {
            self.creates = creates
            self.deletes = deletes
            self.updates = updates
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch { get }
            func list(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseTenantStructureNode
            func create(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructureNode
            func get(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                nodeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructureNode
            func replace(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                nodeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructureNode
            func delete(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                nodeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "nodes"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseTenantStructureNode.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseTenantStructureNode.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "nodes"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantStructureNode.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantStructureNode.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "nodes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantStructureNode.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantStructureNode.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "nodes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantStructureNode.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantStructureNode.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "nodes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Direction?
        public var nodeKind: String?
        public var nativeId: String?
        public var name: String?
        public var parent: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Direction? = nil,
            nodeKind: String? = nil,
            nativeId: String? = nil,
            name: String? = nil,
            parent: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.nodeKind = nodeKind
            self.nativeId = nativeId
            self.name = name
            self.parent = parent
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nativeId: String
        public var nodeKind: String
        public var name: String?
        public var parent: String?

        public init(nativeId: String, nodeKind: String, name: String? = nil, parent: String? = nil) {
            self.nativeId = nativeId
            self.nodeKind = nodeKind
            self.name = name
            self.parent = parent
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var nativeId: String
        public var nodeKind: String
        public var name: String?
        public var parent: String?

        public init(nativeId: String, nodeKind: String, name: String? = nil, parent: String? = nil) {
            self.nativeId = nativeId
            self.nodeKind = nodeKind
            self.name = name
            self.parent = parent
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
