public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Coder
import Coder_Macros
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

extension CloudflareContracts1.Accounts.Access.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse13
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Keys.Rotate: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Keys.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/keys/rotate"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse13.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse13.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Keys.Rotate {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Keys.Rotate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var algorithm: CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery.Algorithm?

        public init(algorithm: CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery.Algorithm? = nil) {
            self.algorithm = algorithm
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery.Algorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery {
    public enum Algorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rs256 = "RS256"
        case mlDsa44 = "ML-DSA-44"
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var rotate: CloudflareContracts1.Accounts.Access.Keys.Rotate { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse13
            func replace(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Keys.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse13
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Keys: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse13.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse13.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Keys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/keys"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Keys.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse13.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse13.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Keys {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enablePostQuantumKeys: Bool?
        public var keyRotationIntervalDays: Int64?

        public init(enablePostQuantumKeys: Bool? = nil, keyRotationIntervalDays: Int64? = nil) {
            self.enablePostQuantumKeys = enablePostQuantumKeys
            self.keyRotationIntervalDays = keyRotationIntervalDays
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessRequests: AccessRequests.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection11
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/logs/access_requests"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection11.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection11.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var direction: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var page: Int64?
        public var perPage: Int64?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var emailExact: Bool?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("allowedOp")
        public var allowedOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AllowedOp?
        @Named("country_codeOp")
        public var countryCodeOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.CountryCodeOp?
        @Named("app_typeOp")
        public var appTypeOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppTypeOp?
        @Named("app_uidOp")
        public var appUidOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppUidOp?
        @Named("ray_idOp")
        public var rayIdOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.RayIdOp?
        @Named("emailOp")
        public var emailOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.EmailOp?
        @Named("idpOp")
        public var idpOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.IdpOp?
        @Named("non_identityOp")
        public var nonIdentityOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.NonIdentityOp?
        @Named("user_idOp")
        public var userIdOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.UserIdOp?
        public var fields: String?

        public init(
            limit: Int64? = nil,
            direction: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            emailExact: Bool? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            allowedOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AllowedOp? = nil,
            countryCodeOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.CountryCodeOp? = nil,
            appTypeOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppTypeOp? = nil,
            appUidOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppUidOp? = nil,
            rayIdOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.RayIdOp? = nil,
            emailOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.EmailOp? = nil,
            idpOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.IdpOp? = nil,
            nonIdentityOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.NonIdentityOp? = nil,
            userIdOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.UserIdOp? = nil,
            fields: String? = nil
        ) {
            self.limit = limit
            self.direction = direction
            self.since = since
            self.until = until
            self.page = page
            self.perPage = perPage
            self.email = email
            self.emailExact = emailExact
            self.userId = userId
            self.allowedOp = allowedOp
            self.countryCodeOp = countryCodeOp
            self.appTypeOp = appTypeOp
            self.appUidOp = appUidOp
            self.rayIdOp = rayIdOp
            self.emailOp = emailOp
            self.idpOp = idpOp
            self.nonIdentityOp = nonIdentityOp
            self.userIdOp = userIdOp
            self.fields = fields
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AllowedOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.CountryCodeOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppTypeOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppUidOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.RayIdOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.EmailOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.IdpOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.NonIdentityOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.UserIdOp {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum AllowedOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum CountryCodeOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum AppTypeOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum AppUidOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum RayIdOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum EmailOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
        case contains
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum IdpOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum NonIdentityOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery {
    public enum UserIdOp: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eq
        case neq
    }
}
