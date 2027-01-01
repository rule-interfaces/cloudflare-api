public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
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

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts23.Accounts.Members.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionMemberResponseWithPolicies
            func create(accountId: String, _ request: CloudflareContracts23.Accounts.Members.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMemberResponseWithPolicies
            func get(accountId: String, memberId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMemberResponseWithPolicies
            func replace(
                accountId: String,
                memberId: String,
                _ request: CloudflareContracts23.Accounts.Members.Request.ReplaceBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMemberResponseWithPolicies
            func delete(accountId: String, memberId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts23.Accounts.Members: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "members"
        HTTP.Query.form(CloudflareContracts23.Accounts.Members.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionMemberResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionMemberResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "members"
        HTTP.Body.json(CloudflareContracts23.Accounts.Members.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleMemberResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleMemberResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleMemberResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleMemberResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "members"
        \.memberId
        HTTP.Body.json(CloudflareContracts23.Accounts.Members.Request.ReplaceBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleMemberResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleMemberResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Members {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var order: CloudflareContracts23.Accounts.Members.Request.ListQuery.Order?
        public var status: CloudflareContracts23.Accounts.Members.Request.ListQuery.Status?
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts23.Accounts.Members.Request.ListQuery.Direction?

        public init(
            order: CloudflareContracts23.Accounts.Members.Request.ListQuery.Order? = nil,
            status: CloudflareContracts23.Accounts.Members.Request.ListQuery.Status? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts23.Accounts.Members.Request.ListQuery.Direction? = nil
        ) {
            self.order = order
            self.status = status
            self.page = page
            self.perPage = perPage
            self.direction = direction
        }
    }
}

extension CloudflareContracts23.Accounts.Members.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case iamCreateMemberWithRoles(Cloudflare.IamCreateMemberWithRoles)
        indirect case iamCreateMemberWithPolicies(Cloudflare.IamCreateMemberWithPolicies)
        case other(JSON)
    }
}

extension CloudflareContracts23.Accounts.Members.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case iamUpdateMemberWithRoles(Cloudflare.IamUpdateMemberWithRoles)
        indirect case iamUpdateMemberWithPolicies(Cloudflare.IamUpdateMemberWithPolicies)
        case other(JSON)
    }
}

extension CloudflareContracts23.Accounts.Members.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.Members.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.Members.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.Members.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case userFirstName = "user.first_name"
        case userLastName = "user.last_name"
        case userEmail = "user.email"
        case status
    }
}

extension CloudflareContracts23.Accounts.Members.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case pending
        case rejected
    }
}

extension CloudflareContracts23.Accounts.Members.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts23.Accounts.Members.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["email", "roles"]) { return .iamCreateMemberWithRoles(try Cloudflare.IamCreateMemberWithRoles.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["email", "policies"]) { return .iamCreateMemberWithPolicies(try Cloudflare.IamCreateMemberWithPolicies.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .iamCreateMemberWithRoles(let value): try Cloudflare.IamCreateMemberWithRoles.coder.json(value)
                case .iamCreateMemberWithPolicies(let value): try Cloudflare.IamCreateMemberWithPolicies.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts23.Accounts.Members.Request.ReplaceBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["policies"]) { return .iamUpdateMemberWithPolicies(try Cloudflare.IamUpdateMemberWithPolicies.coder.parse(json: json)) }
                if json.isObject { return .iamUpdateMemberWithRoles(try Cloudflare.IamUpdateMemberWithRoles.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .iamUpdateMemberWithRoles(let value): try Cloudflare.IamUpdateMemberWithRoles.coder.json(value)
                case .iamUpdateMemberWithPolicies(let value): try Cloudflare.IamUpdateMemberWithPolicies.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Full: Full.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Full: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Mnm.Config.Full.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mnm/config/full"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
