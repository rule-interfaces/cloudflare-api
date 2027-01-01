public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_7
import Coder_Macros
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

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts43.Memberships.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts43.Memberships.Reply.GetQuery
            func get(membershipId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMembershipResponseWithPolicies
            func replace(membershipId: String, _ request: CloudflareContracts43.Memberships.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMembershipResponseWithPolicies
            func delete(membershipId: String) async throws(Cloudflare.Failure) -> CloudflareContracts43.Memberships.Reply.Delete
        }
    }
}

extension CloudflareContracts43.Memberships: HTTP.Interface {}

extension CloudflareContracts43.Memberships.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/memberships"
        HTTP.Query.form(CloudflareContracts43.Memberships.Request.GetQuery.self)
    }
}

extension CloudflareContracts43.Memberships.GetMembershipId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/memberships"
        \.membershipId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleMembershipResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleMembershipResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Memberships.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/memberships"
        \.membershipId
        HTTP.Body.json(CloudflareContracts43.Memberships.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleMembershipResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleMembershipResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Memberships.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/memberships"
        \.membershipId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Memberships.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Memberships.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Memberships {
    public enum Request {}
}

extension CloudflareContracts43.Memberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("account.name")
        public var accountName: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts43.Memberships.Request.GetQuery.Order?
        public var direction: CloudflareContracts43.Memberships.Request.GetQuery.Direction?
        public var name: String?
        public var status: CloudflareContracts43.Memberships.Request.GetQuery.Status?

        public init(
            accountName: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts43.Memberships.Request.GetQuery.Order? = nil,
            direction: CloudflareContracts43.Memberships.Request.GetQuery.Direction? = nil,
            name: String? = nil,
            status: CloudflareContracts43.Memberships.Request.GetQuery.Status? = nil
        ) {
            self.accountName = accountName
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.status = status
        }
    }
}

extension CloudflareContracts43.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts43.Memberships.Request.Replace.Status

        public init(status: CloudflareContracts43.Memberships.Request.Replace.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts43.Memberships {
    public enum Reply {}
}

extension CloudflareContracts43.Memberships.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case iamCollectionMembershipResponse(Cloudflare.IamCollectionMembershipResponse)
        indirect case iamCollectionMembershipResponseWithPolicies(Cloudflare.IamCollectionMembershipResponseWithPolicies)
        case other(JSON)
    }
}

extension CloudflareContracts43.Memberships.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts43.Memberships.Reply.Delete.Success
        public var result: CloudflareContracts43.Memberships.Reply.Delete.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts43.Memberships.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts43.Memberships.Reply.Delete.Success,
            result: CloudflareContracts43.Memberships.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Memberships.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Memberships.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Memberships.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Memberships.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case accountName = "account.name"
        case status
    }
}

extension CloudflareContracts43.Memberships.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts43.Memberships.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case pending
        case rejected
    }
}

extension CloudflareContracts43.Memberships.Reply.GetQuery {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["success"] == .bool(true) {
                    do throws(JSON.Error) {
                        return .iamCollectionMembershipResponse(try Cloudflare.IamCollectionMembershipResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["success"] == .bool(true) {
                    return .iamCollectionMembershipResponseWithPolicies(try Cloudflare.IamCollectionMembershipResponseWithPolicies.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .iamCollectionMembershipResponse(let value): try Cloudflare.IamCollectionMembershipResponse.coder.json(value)
                case .iamCollectionMembershipResponseWithPolicies(let value): try Cloudflare.IamCollectionMembershipResponseWithPolicies.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts43.Memberships.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts43.Memberships.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case other(String)
    }
}

extension CloudflareContracts43.Memberships.Reply.Delete.Success {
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

extension CloudflareContracts43.Memberships.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Memberships.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts43.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scopes: Scopes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionOauthScopesResponse
        }
    }
}

extension CloudflareContracts43.Oauth.Scopes: HTTP.Interface {}

extension CloudflareContracts43.Oauth.Scopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/oauth/scopes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionOauthScopesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionOauthScopesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var scopes: CloudflareContracts43.Oauth.Scopes { get }
        }
    }
}

extension CloudflareContracts43.Oauth: HTTP.Interface {}
