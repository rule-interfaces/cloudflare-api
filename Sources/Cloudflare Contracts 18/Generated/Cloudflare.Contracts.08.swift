public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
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

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            var revoke: CloudflareContracts18.Accounts.Devices.Registrations.Revoke { get }
            var unrevoke: CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke { get }
            var overrideCodes: CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Registrations.Reply.List
            func delete(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Registrations.Request.DeleteAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteRegistrationsReply
            func get(
                accountId: String,
                registrationId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Registrations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Registrations.Reply.Get
            func delete(accountId: String, registrationId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeviceReply
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Registrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/registrations"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.Registrations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.Registrations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.DeleteAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/registrations"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Registrations.Request.DeleteAccountIdQuery.self).minimum(1, "id") { $0.id.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteRegistrationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteRegistrationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/registrations"
        \.registrationId
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Registrations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.Registrations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.Registrations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.DeleteAccountIdRegistrationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/registrations"
        \.registrationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeviceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeviceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("user.id")
        public var userId: [String]?
        public var seenAfter: String?
        public var seenBefore: String?
        public var status: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.Status?
        public var registrationType: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.RegistrationType?
        public var perPage: UInt64?
        public var search: String?
        public var sortBy: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.SortBy?
        public var sortOrder: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.SortOrder?
        public var cursor: String?
        public var id: [String]?
        @Named("device.id")
        public var deviceId: String?
        @Named("policy.id")
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var include: String?

        public init(
            userId: [String]? = nil,
            seenAfter: String? = nil,
            seenBefore: String? = nil,
            status: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.Status? = nil,
            registrationType: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.RegistrationType? = nil,
            perPage: UInt64? = nil,
            search: String? = nil,
            sortBy: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.SortBy? = nil,
            sortOrder: CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.SortOrder? = nil,
            cursor: String? = nil,
            id: [String]? = nil,
            deviceId: String? = nil,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            include: String? = nil
        ) {
            self.userId = userId
            self.seenAfter = seenAfter
            self.seenBefore = seenBefore
            self.status = status
            self.registrationType = registrationType
            self.perPage = perPage
            self.search = search
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.cursor = cursor
            self.id = id
            self.deviceId = deviceId
            self.policyId = policyId
            self.include = include
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesRegistration]
        public var success: Bool
        public var resultInfo: Cloudflare.TeamsDevicesCursorResultInfo?

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            result: [Cloudflare.TeamsDevicesRegistration],
            success: Bool,
            resultInfo: Cloudflare.TeamsDevicesCursorResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.TeamsDevicesRegistration
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.TeamsDevicesRegistration, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.RegistrationType {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case all
        case revoked
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case warp
        case browserExtension = "browser_extension"
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case userName = "user.name"
        case userEmail = "user.email"
        case lastSeenAt = "last_seen_at"
        case createdAt = "created_at"
    }
}

extension CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts18.Accounts.Devices.Resilience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disconnect: Disconnect.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesGlobalWarpOverrideResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesGlobalWarpOverrideResponse
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Resilience.Disconnect: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/resilience/disconnect"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/resilience/disconnect"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Resilience.Disconnect {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var disconnect: Bool
        public var justification: String?

        public init(disconnect: Bool, justification: String? = nil) {
            self.disconnect = disconnect
            self.justification = justification
        }
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resilience: Resilience.Interface, Sendable {
        public protocol Interface {
            var disconnect: CloudflareContracts18.Accounts.Devices.Resilience.Disconnect { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Resilience: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: [String]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesApiResponseSingle
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Revoke: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/revoke"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
