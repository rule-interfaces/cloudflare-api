public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts35.Zones.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserPolicyChecks: UserPolicyChecks.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyCheckResponse2
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.UserPolicyChecks: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Apps.UserPolicyChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "user_policy_checks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessPolicyCheckResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessPolicyCheckResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var ca: CloudflareContracts35.Zones.Access.Apps.Ca { get }
            var policies: CloudflareContracts35.Zones.Access.Apps.Policies { get }
            var settings: CloudflareContracts35.Zones.Access.Apps.Settings { get }
            var userPolicyChecks: CloudflareContracts35.Zones.Access.Apps.UserPolicyChecks { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection22
            func create(zoneId: String, _ request: Cloudflare.AccessApps) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Access.Apps.Reply.Create
            func get(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse22
            func replace(zoneId: String, appId: String, _ request: Cloudflare.AccessApps) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Access.Apps.Reply.Replace
            func delete(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
            func revokeTokens(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse2
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/apps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection22.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection22.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/apps"
        HTTP.Body.json(Cloudflare.AccessApps.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.Access.Apps.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.Access.Apps.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/access/apps/ca")
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse22.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse22.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        HTTP.Body.json(Cloudflare.AccessApps.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.Access.Apps.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.Access.Apps.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.RevokeTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "revoke_tokens"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessEmptyResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessEmptyResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps {
    public enum Reply {}
}

extension CloudflareContracts35.Zones.Access.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.Access.Apps.Reply.Create.Success
        public var result: Cloudflare.AccessApps?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessApps? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts35.Zones.Access.Apps.Reply.Create.Success, result: Cloudflare.AccessApps?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.Access.Apps.Reply.Replace.Success
        public var result: Cloudflare.AccessApps?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessApps? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts35.Zones.Access.Apps.Reply.Replace.Success, result: Cloudflare.AccessApps?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Reply.Create.Success {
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

extension CloudflareContracts35.Zones.Access.Apps.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Reply.Replace.Success {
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

extension CloudflareContracts35.Zones.Access.Apps.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts35.Zones.Access.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames2
            func replace(
                zoneId: String,
                _ request: CloudflareContracts35.Zones.Access.Certificates.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames2
        }
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Settings: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Certificates.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/certificates/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollectionHostnames2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollectionHostnames2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/certificates/settings"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Certificates.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollectionHostnames2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollectionHostnames2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Settings {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Certificates.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var settings: [Cloudflare.AccessSettings2]

        public init(settings: [Cloudflare.AccessSettings2]) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts35.Zones.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts35.Zones.Access.Certificates.Settings { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection21
            func create(zoneId: String, _ request: CloudflareContracts35.Zones.Access.Certificates.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse21
            func get(zoneId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse21
            func replace(
                zoneId: String,
                certificateId: String,
                _ request: CloudflareContracts35.Zones.Access.Certificates.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse21
            func delete(zoneId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3
        }
    }
}

extension CloudflareContracts35.Zones.Access.Certificates: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/certificates"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection21.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection21.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/certificates"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Certificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse21.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse21.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/access/certificates/settings")
        "client/v4/zones"
        \.zoneId
        "access/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse21.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse21.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/zones/{}/access/certificates/settings")
        "client/v4/zones"
        \.zoneId
        "access/certificates"
        \.certificateId
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Certificates.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse21.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse21.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Certificates {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var name: String
        public var associatedHostnames: [String]?

        public init(certificate: String, name: String, associatedHostnames: [String]? = nil) {
            self.certificate = certificate
            self.name = name
            self.associatedHostnames = associatedHostnames
        }
    }
}

extension CloudflareContracts35.Zones.Access.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var associatedHostnames: [String]
        public var name: String?

        public init(associatedHostnames: [String], name: String? = nil) {
            self.associatedHostnames = associatedHostnames
            self.name = name
        }
    }
}
