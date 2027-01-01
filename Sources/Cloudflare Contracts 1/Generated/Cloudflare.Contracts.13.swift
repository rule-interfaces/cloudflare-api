public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts1.Accounts.Access.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var updates: CloudflareContracts1.Accounts.Access.Logs.Scim.Updates { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs.Scim: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var accessRequests: CloudflareContracts1.Accounts.Access.Logs.AccessRequests { get }
            var idpDiagnostics: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics { get }
            var jitRequests: CloudflareContracts1.Accounts.Access.Logs.JitRequests { get }
            var scim: CloudflareContracts1.Accounts.Access.Logs.Scim { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Logs: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Doh: Doh.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get
            func replace(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.Organizations.Doh.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/organizations/doh"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/organizations/doh"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.Doh.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dohJwtDuration: String?
        public var serviceTokenId: String?

        public init(dohJwtDuration: String? = nil, serviceTokenId: String? = nil) {
            self.dohJwtDuration = dohJwtDuration
            self.serviceTokenId = serviceTokenId
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh {
    public enum Reply {}
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Success
        public var result: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Success,
            result: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Success
        public var result: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Success,
            result: CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get.Success {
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

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReporter: String?
        public var name: String?
        public var tags: [String: String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dohJwtDuration: String?

        public init(
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReporter: String? = nil,
            name: String? = nil,
            tags: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dohJwtDuration: String? = nil
        ) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.duration = duration
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.leakReportUrl = leakReportUrl
            self.leakReportedAt = leakReportedAt
            self.leakReporter = leakReporter
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.dohJwtDuration = dohJwtDuration
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace.Success {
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

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReporter: String?
        public var name: String?
        public var tags: [String: String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dohJwtDuration: String?

        public init(
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReporter: String? = nil,
            name: String? = nil,
            tags: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dohJwtDuration: String? = nil
        ) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.duration = duration
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.leakReportUrl = leakReportUrl
            self.leakReportedAt = leakReportedAt
            self.leakReporter = leakReporter
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.dohJwtDuration = dohJwtDuration
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeUser: RevokeUser.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.RevokeUser: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/organizations/revoke_user"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.RevokeUser {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var devices: Bool?
        public var userUid: String?
        public var warpSessionReauth: Bool?

        public init(email: String, devices: Bool? = nil, userUid: String? = nil, warpSessionReauth: Bool? = nil) {
            self.email = email
            self.devices = devices
            self.userUid = userUid
            self.warpSessionReauth = warpSessionReauth
        }
    }
}
