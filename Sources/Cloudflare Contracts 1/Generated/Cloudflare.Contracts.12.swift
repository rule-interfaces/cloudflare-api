public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension CloudflareContracts1.Accounts.Access.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdpDiagnostics: IdpDiagnostics.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/logs/idp_diagnostics"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var rayId: String?
        public var userEmail: String?
        public var env: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Env?
        public var outcome: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Outcome?
        public var since: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Since?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rayId: String? = nil,
            userEmail: String? = nil,
            env: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Env? = nil,
            outcome: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Outcome? = nil,
            since: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Since? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.idpId = idpId
            self.rayId = rayId
            self.userEmail = userEmail
            self.env = env
            self.outcome = outcome
            self.since = since
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics {
    public enum Reply {}
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List.Success
        public var result: [Cloudflare.AccessSession]?
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.AccessSession]? = nil, resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List.Success,
            result: [Cloudflare.AccessSession]?,
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Env {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Outcome {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Since {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Int64.fields, node) { return .integer(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery {
    public enum Env: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case test
        case prod
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery {
    public enum Outcome: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failed
        case degraded
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List.Success {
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

extension CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts1.Accounts.Access.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JitRequests: JitRequests.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection12
            func get(accountId: String, knockRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseSingle
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/logs/jit_requests"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection12.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection12.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/logs/jit_requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery.Status?
        public var search: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            status: CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery.Status? = nil,
            search: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.status = status
            self.search = search
            self.since = since
            self.until = until
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case approved = "APPROVED"
        case denied = "DENIED"
        case canceled = "CANCELED"
        case spent = "SPENT"
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Updates: Updates.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUpdateLogsResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/logs/scim/updates"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUpdateLogsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUpdateLogsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var idpId: [String]
        public var limit: Int64?
        public var direction: CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Status]?
        public var resourceType: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.ResourceType]?
        public var requestMethod: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.RequestMethod]?
        public var resourceUserEmail: [Coder::Coder.Text<Email::Email.Address>]?
        public var resourceGroupName: [String]?
        public var cfResourceId: [String]?
        public var idpResourceId: [String]?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            idpId: [String],
            limit: Int64? = nil,
            direction: CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Status]? = nil,
            resourceType: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.ResourceType]? = nil,
            requestMethod: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.RequestMethod]? = nil,
            resourceUserEmail: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            resourceGroupName: [String]? = nil,
            cfResourceId: [String]? = nil,
            idpResourceId: [String]? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.idpId = idpId
            self.limit = limit
            self.direction = direction
            self.since = since
            self.until = until
            self.status = status
            self.resourceType = resourceType
            self.requestMethod = requestMethod
            self.resourceUserEmail = resourceUserEmail
            self.resourceGroupName = resourceGroupName
            self.cfResourceId = cfResourceId
            self.idpResourceId = idpResourceId
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.RequestMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case failure = "FAILURE"
        case success = "SUCCESS"
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user = "USER"
        case group = "GROUP"
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery {
    public enum RequestMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case delete = "DELETE"
        case patch = "PATCH"
        case post = "POST"
        case put = "PUT"
    }
}
