public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posture: Posture.Interface, Sendable {
        public protocol Interface {
            var check: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check { get }
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhysicalDevices: PhysicalDevices.Interface, Sendable {
        public protocol Interface {
            var posture: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.PhysicalDevices.Reply.List
            func get(
                accountId: String,
                deviceId: String,
                _ query: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetDeviceReply
            func update(
                accountId: String,
                deviceId: String,
                _ request: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetDeviceReply
            func delete(accountId: String, deviceId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeviceReply
            func revoke(accountId: String, deviceId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeviceReply
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/physical-devices"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Devices.PhysicalDevices.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/physical-devices"
        \.deviceId
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetDeviceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetDeviceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/physical-devices"
        \.deviceId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetDeviceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetDeviceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/physical-devices"
        \.deviceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeviceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeviceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/physical-devices"
        \.deviceId
        "revoke"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeviceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeviceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var sortBy: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.SortBy?
        public var sortOrder: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.SortOrder?
        @Named("last_seen_user.email")
        public var lastSeenUserEmail: String?
        public var seenAfter: String?
        public var seenBefore: String?
        public var perPage: UInt64?
        public var search: String?
        public var activeRegistrations: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.ActiveRegistrations?
        public var hasRegistrationType: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.HasRegistrationType?
        public var id: [String]?
        public var tag: [String]?
        @Named("last_seen_registration.policy.id")
        public var lastSeenRegistrationPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var include: String?

        public init(
            cursor: String? = nil,
            sortBy: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.SortBy? = nil,
            sortOrder: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.SortOrder? = nil,
            lastSeenUserEmail: String? = nil,
            seenAfter: String? = nil,
            seenBefore: String? = nil,
            perPage: UInt64? = nil,
            search: String? = nil,
            activeRegistrations: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.ActiveRegistrations? = nil,
            hasRegistrationType: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.HasRegistrationType? = nil,
            id: [String]? = nil,
            tag: [String]? = nil,
            lastSeenRegistrationPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            include: String? = nil
        ) {
            self.cursor = cursor
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.lastSeenUserEmail = lastSeenUserEmail
            self.seenAfter = seenAfter
            self.seenBefore = seenBefore
            self.perPage = perPage
            self.search = search
            self.activeRegistrations = activeRegistrations
            self.hasRegistrationType = hasRegistrationType
            self.id = id
            self.tag = tag
            self.lastSeenRegistrationPolicyId = lastSeenRegistrationPolicyId
            self.include = include
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var tags: [String: String]?

        public init(tags: [String: String]? = nil) {
            self.tags = tags
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: [Cloudflare.TeamsDevicesPhysicalDevice]
        public var success: Bool
        public var resultInfo: Cloudflare.TeamsDevicesCursorResultInfo?

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            result: [Cloudflare.TeamsDevicesPhysicalDevice],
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

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.ActiveRegistrations {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery.HasRegistrationType {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case clientVersion = "client_version"
        case lastSeenUserEmail = "last_seen_user.email"
        case lastSeenAt = "last_seen_at"
        case activeRegistrations = "active_registrations"
        case createdAt = "created_at"
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery {
    public enum ActiveRegistrations: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case include
        case only
        case exclude
    }
}

extension CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery {
    public enum HasRegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case warp
        case browserExtension = "browser_extension"
    }
}

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policies: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policies"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policies {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var profileType: CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery.ProfileType?

        public init(profileType: CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery.ProfileType? = nil) {
            self.profileType = profileType
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery.ProfileType {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery {
    public enum ProfileType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case warp
        case browserExtension = "browser_extension"
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exclude: Exclude.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.ListAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection
            func replace(accountId: String, _ request: [Cloudflare.TeamsDevicesSplitTunnelRequest]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection
            func delete(
                accountId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.DeleteAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection
            func list(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.ListAccountIdPolicyIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection
            func replace(
                accountId: String,
                policyId: String,
                _ request: [Cloudflare.TeamsDevicesSplitTunnelRequest]
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection
            func delete(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.DeleteAccountIdPolicyIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.ListAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy/exclude"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.ListAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.ReplaceAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/policy/exclude"
        HTTP.Body.json([Cloudflare.TeamsDevicesSplitTunnelRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.DeleteAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/policy/exclude"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.DeleteAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.ListAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "exclude"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.ListAccountIdPolicyIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.ReplaceAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "exclude"
        HTTP.Body.json([Cloudflare.TeamsDevicesSplitTunnelRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.DeleteAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        "exclude"
        HTTP.Query.form(CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.DeleteAccountIdPolicyIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesSplitTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesSplitTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var resetDefaults: Bool?

        public init(resetDefaults: Bool? = nil) {
            self.resetDefaults = resetDefaults
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListAccountIdPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var resetDefaults: Bool?

        public init(resetDefaults: Bool? = nil) {
            self.resetDefaults = resetDefaults
        }
    }
}
