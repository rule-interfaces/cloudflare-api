public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_14
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts44.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserPolicyChecks: UserPolicyChecks.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyCheckResponse
        }
    }
}

extension CloudflareContracts44.Access.Apps.UserPolicyChecks: HTTP.Interface {}

extension CloudflareContracts44.Access.Apps.UserPolicyChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/user_policy_checks", "client/v4/zones/{}/access/apps/{}/user_policy_checks")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "user_policy_checks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessPolicyCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessPolicyCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var ca: CloudflareContracts44.Access.Apps.Ca { get }
            var policies: CloudflareContracts44.Access.Apps.Policies { get }
            var settings: CloudflareContracts44.Access.Apps.Settings { get }
            var userPolicyChecks: CloudflareContracts44.Access.Apps.UserPolicyChecks { get }
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts44.Access.Apps.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection7
            func create(accountOrZone: String, accountOrZoneId: String, _ request: Cloudflare.AccessAppRequest) async throws(Cloudflare.Failure) -> CloudflareContracts44.Access.Apps.Reply.Create
            func get(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse9
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                appId: String,
                _ request: Cloudflare.AccessAppRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts44.Access.Apps.Reply.Replace
            func delete(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
            func revokeTokens(accountOrZone: String, accountOrZoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse2
        }
    }
}

extension CloudflareContracts44.Access.Apps: HTTP.Interface {}

extension CloudflareContracts44.Access.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps", "client/v4/zones/{}/access/apps")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        HTTP.Query.form(CloudflareContracts44.Access.Apps.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps", "client/v4/zones/{}/access/apps")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        HTTP.Body.json(Cloudflare.AccessAppRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts44.Access.Apps.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts44.Access.Apps.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/access/apps/ca",
            "client/v4/accounts/{}/access/apps/{}",
            "client/v4/zones/{}/access/apps/ca",
            "client/v4/zones/{}/access/apps/{}",
            "client/v4/{}/{}/access/apps/ca"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse9.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse9.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}", "client/v4/zones/{}/access/apps/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        HTTP.Body.json(Cloudflare.AccessAppRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts44.Access.Apps.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts44.Access.Apps.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}", "client/v4/zones/{}/access/apps/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps.RevokeTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/apps/{}/revoke_tokens", "client/v4/zones/{}/access/apps/{}/revoke_tokens")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/apps"
        \.appId
        "revoke_tokens"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessEmptyResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessEmptyResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Apps {
    public enum Request {}
}

extension CloudflareContracts44.Access.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var domain: String?
        public var aud: String?
        public var targetAttributes: String?
        public var exact: Bool?
        public var search: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            name: String? = nil,
            domain: String? = nil,
            aud: String? = nil,
            targetAttributes: String? = nil,
            exact: Bool? = nil,
            search: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.name = name
            self.domain = domain
            self.aud = aud
            self.targetAttributes = targetAttributes
            self.exact = exact
            self.search = search
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts44.Access.Apps {
    public enum Reply {}
}

extension CloudflareContracts44.Access.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts44.Access.Apps.Reply.Create.Success
        public var result: Cloudflare.AccessAppResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessAppResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts44.Access.Apps.Reply.Create.Success, result: Cloudflare.AccessAppResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts44.Access.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts44.Access.Apps.Reply.Replace.Success
        public var result: Cloudflare.AccessAppResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessAppResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts44.Access.Apps.Reply.Replace.Success, result: Cloudflare.AccessAppResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts44.Access.Apps.Reply.Create.Success {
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

extension CloudflareContracts44.Access.Apps.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts44.Access.Apps.Reply.Replace.Success {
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

extension CloudflareContracts44.Access.Apps.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
