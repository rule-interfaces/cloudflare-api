public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts1.Accounts.Access.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrustSettings: TrustSettings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse
            func update(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/organizations/trust_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessTrustSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessTrustSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/organizations/trust_settings"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessTrustSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessTrustSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "access/organizations/trust_settings"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessTrustSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessTrustSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/organizations/trust_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessTrustSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessTrustSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var grantTrustToAllAccountsInOrg: Bool
        public var trustingAccounts: [String]?

        public init(grantTrustToAllAccountsInOrg: Bool, trustingAccounts: [String]? = nil) {
            self.grantTrustToAllAccountsInOrg = grantTrustToAllAccountsInOrg
            self.trustingAccounts = trustingAccounts
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var grantTrustToAllAccountsInOrg: Bool?
        public var trustingAccounts: [String]?

        public init(grantTrustToAllAccountsInOrg: Bool? = nil, trustingAccounts: [String]? = nil) {
            self.grantTrustToAllAccountsInOrg = grantTrustToAllAccountsInOrg
            self.trustingAccounts = trustingAccounts
        }
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var doh: CloudflareContracts1.Accounts.Access.Organizations.Doh { get }
            var revokeUser: CloudflareContracts1.Accounts.Access.Organizations.RevokeUser { get }
            var trustSettings: CloudflareContracts1.Accounts.Access.Organizations.TrustSettings { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessGetResponse
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Organizations.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse
            func replace(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Organizations.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse
            func update(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Organizations.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/organizations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessGetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessGetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Organizations.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Organizations {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Organizations.Request {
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

extension CloudflareContracts1.Accounts.Access.Organizations.Request {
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

extension CloudflareContracts1.Accounts.Access.Organizations.Request {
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
