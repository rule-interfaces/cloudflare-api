public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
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

extension CloudflareContracts1.Accounts.Access.PolicyTests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                policyTestId: String,
                _ query: CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyUsersResp
        }
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Users: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/policy-tests"
        \.policyTestId
        "users"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessPolicyUsersResp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessPolicyUsersResp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Users {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery.Status?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery.Status? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
        }
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case fail
        case error
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PolicyTests: PolicyTests.Interface, Sendable {
        public protocol Interface {
            var users: CloudflareContracts1.Accounts.Access.PolicyTests.Users { get }
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyInitResp
            func get(accountId: String, policyTestId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyUpdateResp
        }
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/policy-tests"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessPolicyInitResp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessPolicyInitResp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/policy-tests"
        \.policyTestId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessPolicyUpdateResp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessPolicyUpdateResp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policies: [CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create.Policies]?

        public init(policies: [CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create.Policies]? = nil) {
            self.policies = policies
        }
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) { return .accessPolicyReq(try Cloudflare.AccessPolicyReq.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyReq(let value): try Cloudflare.AccessPolicyReq.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyReq(Cloudflare.AccessPolicyReq)
        indirect case text(String)
        case other(JSON)
    }
}
