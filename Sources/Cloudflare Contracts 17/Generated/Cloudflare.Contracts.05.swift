public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TenantStructures: TenantStructures.Interface, Sendable {
        public protocol Interface {
            var nodes: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes { get }
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseTenantStructure
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructure
            func get(accountId: String, structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructure
            func replace(
                accountId: String,
                structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructure
            func delete(accountId: String, structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseTenantStructure.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseTenantStructure.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantStructure.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantStructure.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantStructure.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantStructure.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseTenantStructure.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseTenantStructure.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/tenant-structures"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Direction?
        public var name: String?
        public var importPath: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            importPath: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.importPath = importPath
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var application: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create.Application
        public var name: String
        public var importPath: String?

        public init(application: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create.Application, name: String, importPath: String? = nil) {
            self.application = application
            self.name = name
            self.importPath = importPath
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var application: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace.Application
        public var name: String
        public var importPath: String?

        public init(application: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace.Application, name: String, importPath: String? = nil) {
            self.application = application
            self.name = name
            self.importPath = importPath
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create.Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create {
    public enum Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case cloudflare
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace.Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace {
    public enum Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case cloudflare
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workloads: Workloads.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseWorkload
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.Workloads.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseWorkload
            func get(accountId: String, workloadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseWorkload
            func replace(
                accountId: String,
                workloadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.Workloads.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseWorkload
            func delete(accountId: String, workloadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.Workloads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/workloads"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseWorkload.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseWorkload.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/workloads"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.Workloads.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseWorkload.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseWorkload.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/workloads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseWorkload.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseWorkload.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/workloads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.Workloads.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseWorkload.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseWorkload.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/workloads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Direction?
        public var name: String?
        public var policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.policySetId = policySetId
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filter: String
        public var name: String
        public var description: String?
        public var tags: [String: String]?

        public init(filter: String, name: String, description: String? = nil, tags: [String: String]? = nil) {
            self.filter = filter
            self.name = name
            self.description = description
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var filter: String
        public var name: String
        public var description: String?
        public var tags: [String: String]?

        public init(filter: String, name: String, description: String? = nil, tags: [String: String]? = nil) {
            self.filter = filter
            self.name = name
            self.description = description
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cws: Cws.Interface, Sendable {
        public protocol Interface {
            var basicAuthCredentials: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials { get }
            var deployments: CloudflareContracts17.Accounts.Cws.Deployments { get }
            var domainAcls: CloudflareContracts17.Accounts.Cws.DomainAcls { get }
            var policies: CloudflareContracts17.Accounts.Cws.Policies { get }
            var policySets: CloudflareContracts17.Accounts.Cws.PolicySets { get }
            var regoMetadata: CloudflareContracts17.Accounts.Cws.RegoMetadata { get }
            var regoModules: CloudflareContracts17.Accounts.Cws.RegoModules { get }
            var tenantStructures: CloudflareContracts17.Accounts.Cws.TenantStructures { get }
            var workloads: CloudflareContracts17.Accounts.Cws.Workloads { get }
        }
    }
}

extension CloudflareContracts17.Accounts.Cws: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bookmark: Bookmark.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                databaseId: String,
                _ query: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "time_travel/bookmark"
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Success
        public var result: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Success,
            result: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var bookmark: String?

        public init(bookmark: String? = nil) {
            self.bookmark = bookmark
        }
    }
}
