public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts44.Access.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeUser: RevokeUser.Interface, Sendable {
        public protocol Interface {
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts44.Access.Organizations.RevokeUser.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse
        }
    }
}

extension CloudflareContracts44.Access.Organizations.RevokeUser: HTTP.Interface {}

extension CloudflareContracts44.Access.Organizations.RevokeUser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/organizations/revoke_user", "client/v4/zones/{}/access/organizations/revoke_user")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/organizations/revoke_user"
        HTTP.Body.json(CloudflareContracts44.Access.Organizations.RevokeUser.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Organizations.RevokeUser {
    public enum Request {}
}

extension CloudflareContracts44.Access.Organizations.RevokeUser.Request {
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

extension CloudflareContracts44.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var revokeUser: CloudflareContracts44.Access.Organizations.RevokeUser { get }
            func get(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessGetResponse
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts44.Access.Organizations.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts44.Access.Organizations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse
            func update(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts44.Access.Organizations.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse
        }
    }
}

extension CloudflareContracts44.Access.Organizations: HTTP.Interface {}

extension CloudflareContracts44.Access.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/organizations", "client/v4/zones/{}/access/organizations")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/organizations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessGetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessGetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/organizations", "client/v4/zones/{}/access/organizations")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts44.Access.Organizations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Organizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/organizations", "client/v4/zones/{}/access/organizations")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts44.Access.Organizations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/access/organizations")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts44.Access.Organizations.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Organizations {
    public enum Request {}
}

extension CloudflareContracts44.Access.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var allowAuthenticateViaWarp: Bool?
        public var authDomain: String?
        public var autoRedirectToIdentity: Bool?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var disableEndUserAppCreation: Bool?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var mfaConfig: Cloudflare.AccessOrgMfaConfig?
        public var mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements?
        public var mfaRequiredForAllApps: Bool?
        public var name: String?
        public var serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity?
        public var sessionDuration: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var userSeatExpirationInactiveTime: String?
        @Named("warp_auth_non_browser_401")
        public var warpAuthNonBrowser401: Bool?
        public var warpAuthSessionDuration: String?

        public init(
            allowAuthenticateViaWarp: Bool? = nil,
            authDomain: String? = nil,
            autoRedirectToIdentity: Bool? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            disableEndUserAppCreation: Bool? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
            mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
            mfaRequiredForAllApps: Bool? = nil,
            name: String? = nil,
            serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
            sessionDuration: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            userSeatExpirationInactiveTime: String? = nil,
            warpAuthNonBrowser401: Bool? = nil,
            warpAuthSessionDuration: String? = nil
        ) {
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.authDomain = authDomain
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.disableEndUserAppCreation = disableEndUserAppCreation
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.mfaConfig = mfaConfig
            self.mfaPivKeyRequirements = mfaPivKeyRequirements
            self.mfaRequiredForAllApps = mfaRequiredForAllApps
            self.name = name
            self.serviceTokenInactivity = serviceTokenInactivity
            self.sessionDuration = sessionDuration
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
            self.warpAuthNonBrowser401 = warpAuthNonBrowser401
            self.warpAuthSessionDuration = warpAuthSessionDuration
        }
    }
}

extension CloudflareContracts44.Access.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowAuthenticateViaWarp: Bool?
        public var authDomain: String?
        public var autoRedirectToIdentity: Bool?
        public var customPages: Cloudflare.AccessCustomPages?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var disableEndUserAppCreation: Bool?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var mfaConfig: Cloudflare.AccessOrgMfaConfig?
        public var mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements?
        public var mfaRequiredForAllApps: Bool?
        public var name: String?
        public var serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity?
        public var sessionDuration: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var userSeatExpirationInactiveTime: String?
        @Named("warp_auth_non_browser_401")
        public var warpAuthNonBrowser401: Bool?
        public var warpAuthSessionDuration: String?

        public init(
            allowAuthenticateViaWarp: Bool? = nil,
            authDomain: String? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customPages: Cloudflare.AccessCustomPages? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            disableEndUserAppCreation: Bool? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
            mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
            mfaRequiredForAllApps: Bool? = nil,
            name: String? = nil,
            serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
            sessionDuration: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            userSeatExpirationInactiveTime: String? = nil,
            warpAuthNonBrowser401: Bool? = nil,
            warpAuthSessionDuration: String? = nil
        ) {
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.authDomain = authDomain
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customPages = customPages
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.disableEndUserAppCreation = disableEndUserAppCreation
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.mfaConfig = mfaConfig
            self.mfaPivKeyRequirements = mfaPivKeyRequirements
            self.mfaRequiredForAllApps = mfaRequiredForAllApps
            self.name = name
            self.serviceTokenInactivity = serviceTokenInactivity
            self.sessionDuration = sessionDuration
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
            self.warpAuthNonBrowser401 = warpAuthNonBrowser401
            self.warpAuthSessionDuration = warpAuthSessionDuration
        }
    }
}

extension CloudflareContracts44.Access.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowAuthenticateViaWarp: Bool?
        public var authDomain: String?
        public var autoRedirectToIdentity: Bool?
        public var customPages: Cloudflare.AccessCustomPages?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var disableEndUserAppCreation: Bool?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var mfaConfig: Cloudflare.AccessOrgMfaConfig?
        public var mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements?
        public var mfaRequiredForAllApps: Bool?
        public var name: String?
        public var serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity?
        public var sessionDuration: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var userSeatExpirationInactiveTime: String?
        @Named("warp_auth_non_browser_401")
        public var warpAuthNonBrowser401: Bool?
        public var warpAuthSessionDuration: String?

        public init(
            allowAuthenticateViaWarp: Bool? = nil,
            authDomain: String? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customPages: Cloudflare.AccessCustomPages? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            disableEndUserAppCreation: Bool? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
            mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
            mfaRequiredForAllApps: Bool? = nil,
            name: String? = nil,
            serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
            sessionDuration: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            userSeatExpirationInactiveTime: String? = nil,
            warpAuthNonBrowser401: Bool? = nil,
            warpAuthSessionDuration: String? = nil
        ) {
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.authDomain = authDomain
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customPages = customPages
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.disableEndUserAppCreation = disableEndUserAppCreation
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.mfaConfig = mfaConfig
            self.mfaPivKeyRequirements = mfaPivKeyRequirements
            self.mfaRequiredForAllApps = mfaRequiredForAllApps
            self.name = name
            self.serviceTokenInactivity = serviceTokenInactivity
            self.sessionDuration = sessionDuration
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
            self.warpAuthNonBrowser401 = warpAuthNonBrowser401
            self.warpAuthSessionDuration = warpAuthSessionDuration
        }
    }
}
