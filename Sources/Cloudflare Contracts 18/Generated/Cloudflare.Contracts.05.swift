public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts18.Accounts.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            var exclude: CloudflareContracts18.Accounts.Devices.Policy.Exclude { get }
            var fallbackDomains: CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains { get }
            var include: CloudflareContracts18.Accounts.Devices.Policy.Include { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse
            func create(accountId: String, _ request: CloudflareContracts18.Accounts.Devices.Policy.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponse
            func update(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse
            func get(accountId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponse
            func update(
                accountId: String,
                policyId: String,
                _ request: CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponse
            func delete(accountId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponseCollection
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Devices.Policy.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "devices/policy"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Policy.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.GetAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/devices/policy/exclude", "client/v4/accounts/{}/devices/policy/fallback_domains", "client/v4/accounts/{}/devices/policy/include")
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.UpdateAccountIdPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
        HTTP.Body.json(CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDeviceSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDeviceSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/devices/policy/exclude", "client/v4/accounts/{}/devices/policy/fallback_domains")
        "client/v4/accounts"
        \.accountId
        "devices/policy"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var allowModeSwitch: Bool?
        public var allowUpdates: Bool?
        public var allowedToLeave: Bool?
        public var alwaysExclude: [JSON]?
        public var alwaysInclude: [JSON]?
        public var autoConnect: Int64?
        public var browserExtensionConfig: Cloudflare.TeamsDevicesBrowserExtensionConfig?
        public var captivePortal: Int64?
        public var `default`: Bool?
        public var description: String?
        public var disableAutoFallback: Bool?
        public var dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]?
        public var enableDeviceCredentialAuthentication: Bool?
        public var enableNetbt: Bool?
        public var enabled: Bool?
        public var exclude: [Cloudflare.TeamsDevicesSplitTunnelRequest]?
        public var excludeOfficeIps: Bool?
        public var fallbackDomains: [CloudflareContracts18.Accounts.Devices.Policy.Request.Create.FallbackDomains]?
        public var globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration?
        public var include: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]?
        public var lanAllowMinutes: Int64?
        public var lanAllowSubnetSize: Int64?
        public var match: String?
        public var precedence: Int64?
        public var profileType: CloudflareContracts18.Accounts.Devices.Policy.Request.Create.ProfileType?
        public var registerInterfaceIpWithDns: Bool?
        public var sccmVpnBoundarySupport: Bool?
        public var serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2?
        public var speedTestSettings: JSON?
        public var supportUrl: String?
        public var switchLocked: Bool?
        public var tunnelProtocol: String?
        public var uninstallProtection: Bool?
        public var virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworks?

        public init(
            name: String,
            allowModeSwitch: Bool? = nil,
            allowUpdates: Bool? = nil,
            allowedToLeave: Bool? = nil,
            alwaysExclude: [JSON]? = nil,
            alwaysInclude: [JSON]? = nil,
            autoConnect: Int64? = nil,
            browserExtensionConfig: Cloudflare.TeamsDevicesBrowserExtensionConfig? = nil,
            captivePortal: Int64? = nil,
            default: Bool? = nil,
            description: String? = nil,
            disableAutoFallback: Bool? = nil,
            dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]? = nil,
            enableDeviceCredentialAuthentication: Bool? = nil,
            enableNetbt: Bool? = nil,
            enabled: Bool? = nil,
            exclude: [Cloudflare.TeamsDevicesSplitTunnelRequest]? = nil,
            excludeOfficeIps: Bool? = nil,
            fallbackDomains: [CloudflareContracts18.Accounts.Devices.Policy.Request.Create.FallbackDomains]? = nil,
            globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration? = nil,
            include: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]? = nil,
            lanAllowMinutes: Int64? = nil,
            lanAllowSubnetSize: Int64? = nil,
            match: String? = nil,
            precedence: Int64? = nil,
            profileType: CloudflareContracts18.Accounts.Devices.Policy.Request.Create.ProfileType? = nil,
            registerInterfaceIpWithDns: Bool? = nil,
            sccmVpnBoundarySupport: Bool? = nil,
            serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2? = nil,
            speedTestSettings: JSON? = nil,
            supportUrl: String? = nil,
            switchLocked: Bool? = nil,
            tunnelProtocol: String? = nil,
            uninstallProtection: Bool? = nil,
            virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworks? = nil
        ) {
            self.name = name
            self.allowModeSwitch = allowModeSwitch
            self.allowUpdates = allowUpdates
            self.allowedToLeave = allowedToLeave
            self.alwaysExclude = alwaysExclude
            self.alwaysInclude = alwaysInclude
            self.autoConnect = autoConnect
            self.browserExtensionConfig = browserExtensionConfig
            self.captivePortal = captivePortal
            self.`default` = `default`
            self.description = description
            self.disableAutoFallback = disableAutoFallback
            self.dnsSearchSuffixes = dnsSearchSuffixes
            self.enableDeviceCredentialAuthentication = enableDeviceCredentialAuthentication
            self.enableNetbt = enableNetbt
            self.enabled = enabled
            self.exclude = exclude
            self.excludeOfficeIps = excludeOfficeIps
            self.fallbackDomains = fallbackDomains
            self.globalAcceleration = globalAcceleration
            self.include = include
            self.lanAllowMinutes = lanAllowMinutes
            self.lanAllowSubnetSize = lanAllowSubnetSize
            self.match = match
            self.precedence = precedence
            self.profileType = profileType
            self.registerInterfaceIpWithDns = registerInterfaceIpWithDns
            self.sccmVpnBoundarySupport = sccmVpnBoundarySupport
            self.serviceModeV2 = serviceModeV2
            self.speedTestSettings = speedTestSettings
            self.supportUrl = supportUrl
            self.switchLocked = switchLocked
            self.tunnelProtocol = tunnelProtocol
            self.uninstallProtection = uninstallProtection
            self.virtualNetworks = virtualNetworks
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var allowModeSwitch: Bool?
        public var allowUpdates: Bool?
        public var allowedToLeave: Bool?
        public var alwaysExclude: [JSON]?
        public var alwaysInclude: [JSON]?
        public var autoConnect: Int64?
        public var captivePortal: Int64?
        public var description: String?
        public var disableAutoFallback: Bool?
        public var dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]?
        public var enableDeviceCredentialAuthentication: Bool?
        public var enableNetbt: Bool?
        public var exclude: [Cloudflare.TeamsDevicesSplitTunnelRequest]?
        public var excludeOfficeIps: Bool?
        public var globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration?
        public var include: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]?
        public var lanAllowMinutes: Int64?
        public var lanAllowSubnetSize: Int64?
        public var registerInterfaceIpWithDns: Bool?
        public var sccmVpnBoundarySupport: Bool?
        public var serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2?
        public var speedTestSettings: JSON?
        public var supportUrl: String?
        public var switchLocked: Bool?
        public var tunnelProtocol: String?
        public var uninstallProtection: Bool?
        public var virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworksUpdateRequest?

        public init(
            allowModeSwitch: Bool? = nil,
            allowUpdates: Bool? = nil,
            allowedToLeave: Bool? = nil,
            alwaysExclude: [JSON]? = nil,
            alwaysInclude: [JSON]? = nil,
            autoConnect: Int64? = nil,
            captivePortal: Int64? = nil,
            description: String? = nil,
            disableAutoFallback: Bool? = nil,
            dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]? = nil,
            enableDeviceCredentialAuthentication: Bool? = nil,
            enableNetbt: Bool? = nil,
            exclude: [Cloudflare.TeamsDevicesSplitTunnelRequest]? = nil,
            excludeOfficeIps: Bool? = nil,
            globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration? = nil,
            include: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]? = nil,
            lanAllowMinutes: Int64? = nil,
            lanAllowSubnetSize: Int64? = nil,
            registerInterfaceIpWithDns: Bool? = nil,
            sccmVpnBoundarySupport: Bool? = nil,
            serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2? = nil,
            speedTestSettings: JSON? = nil,
            supportUrl: String? = nil,
            switchLocked: Bool? = nil,
            tunnelProtocol: String? = nil,
            uninstallProtection: Bool? = nil,
            virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworksUpdateRequest? = nil
        ) {
            self.allowModeSwitch = allowModeSwitch
            self.allowUpdates = allowUpdates
            self.allowedToLeave = allowedToLeave
            self.alwaysExclude = alwaysExclude
            self.alwaysInclude = alwaysInclude
            self.autoConnect = autoConnect
            self.captivePortal = captivePortal
            self.description = description
            self.disableAutoFallback = disableAutoFallback
            self.dnsSearchSuffixes = dnsSearchSuffixes
            self.enableDeviceCredentialAuthentication = enableDeviceCredentialAuthentication
            self.enableNetbt = enableNetbt
            self.exclude = exclude
            self.excludeOfficeIps = excludeOfficeIps
            self.globalAcceleration = globalAcceleration
            self.include = include
            self.lanAllowMinutes = lanAllowMinutes
            self.lanAllowSubnetSize = lanAllowSubnetSize
            self.registerInterfaceIpWithDns = registerInterfaceIpWithDns
            self.sccmVpnBoundarySupport = sccmVpnBoundarySupport
            self.serviceModeV2 = serviceModeV2
            self.speedTestSettings = speedTestSettings
            self.supportUrl = supportUrl
            self.switchLocked = switchLocked
            self.tunnelProtocol = tunnelProtocol
            self.uninstallProtection = uninstallProtection
            self.virtualNetworks = virtualNetworks
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdPolicyId: Hashable, Sendable, JSON.Coded {
        public var allowModeSwitch: Bool?
        public var allowUpdates: Bool?
        public var allowedToLeave: Bool?
        public var alwaysExclude: [JSON]?
        public var alwaysInclude: [JSON]?
        public var autoConnect: Int64?
        public var browserExtensionConfig: Cloudflare.TeamsDevicesBrowserExtensionConfig?
        public var captivePortal: Int64?
        public var `default`: Bool?
        public var description: String?
        public var disableAutoFallback: Bool?
        public var dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]?
        public var enableDeviceCredentialAuthentication: Bool?
        public var enableNetbt: Bool?
        public var enabled: Bool?
        public var exclude: [Cloudflare.TeamsDevicesSplitTunnelRequest]?
        public var excludeOfficeIps: Bool?
        public var globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration?
        public var include: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]?
        public var lanAllowMinutes: Int64?
        public var lanAllowSubnetSize: Int64?
        public var match: String?
        public var name: String?
        public var precedence: Int64?
        public var profileType: CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId.ProfileType?
        public var registerInterfaceIpWithDns: Bool?
        public var sccmVpnBoundarySupport: Bool?
        public var serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2?
        public var speedTestSettings: JSON?
        public var supportUrl: String?
        public var switchLocked: Bool?
        public var tunnelProtocol: String?
        public var uninstallProtection: Bool?
        public var virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworksUpdateRequest?

        public init(
            allowModeSwitch: Bool? = nil,
            allowUpdates: Bool? = nil,
            allowedToLeave: Bool? = nil,
            alwaysExclude: [JSON]? = nil,
            alwaysInclude: [JSON]? = nil,
            autoConnect: Int64? = nil,
            browserExtensionConfig: Cloudflare.TeamsDevicesBrowserExtensionConfig? = nil,
            captivePortal: Int64? = nil,
            default: Bool? = nil,
            description: String? = nil,
            disableAutoFallback: Bool? = nil,
            dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]? = nil,
            enableDeviceCredentialAuthentication: Bool? = nil,
            enableNetbt: Bool? = nil,
            enabled: Bool? = nil,
            exclude: [Cloudflare.TeamsDevicesSplitTunnelRequest]? = nil,
            excludeOfficeIps: Bool? = nil,
            globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration? = nil,
            include: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]? = nil,
            lanAllowMinutes: Int64? = nil,
            lanAllowSubnetSize: Int64? = nil,
            match: String? = nil,
            name: String? = nil,
            precedence: Int64? = nil,
            profileType: CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId.ProfileType? = nil,
            registerInterfaceIpWithDns: Bool? = nil,
            sccmVpnBoundarySupport: Bool? = nil,
            serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2? = nil,
            speedTestSettings: JSON? = nil,
            supportUrl: String? = nil,
            switchLocked: Bool? = nil,
            tunnelProtocol: String? = nil,
            uninstallProtection: Bool? = nil,
            virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworksUpdateRequest? = nil
        ) {
            self.allowModeSwitch = allowModeSwitch
            self.allowUpdates = allowUpdates
            self.allowedToLeave = allowedToLeave
            self.alwaysExclude = alwaysExclude
            self.alwaysInclude = alwaysInclude
            self.autoConnect = autoConnect
            self.browserExtensionConfig = browserExtensionConfig
            self.captivePortal = captivePortal
            self.`default` = `default`
            self.description = description
            self.disableAutoFallback = disableAutoFallback
            self.dnsSearchSuffixes = dnsSearchSuffixes
            self.enableDeviceCredentialAuthentication = enableDeviceCredentialAuthentication
            self.enableNetbt = enableNetbt
            self.enabled = enabled
            self.exclude = exclude
            self.excludeOfficeIps = excludeOfficeIps
            self.globalAcceleration = globalAcceleration
            self.include = include
            self.lanAllowMinutes = lanAllowMinutes
            self.lanAllowSubnetSize = lanAllowSubnetSize
            self.match = match
            self.name = name
            self.precedence = precedence
            self.profileType = profileType
            self.registerInterfaceIpWithDns = registerInterfaceIpWithDns
            self.sccmVpnBoundarySupport = sccmVpnBoundarySupport
            self.serviceModeV2 = serviceModeV2
            self.speedTestSettings = speedTestSettings
            self.supportUrl = supportUrl
            self.switchLocked = switchLocked
            self.tunnelProtocol = tunnelProtocol
            self.uninstallProtection = uninstallProtection
            self.virtualNetworks = virtualNetworks
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request.Create.ProfileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "warp": .warp
            case "browser_extension": .browserExtension
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warp: "warp"
        case .browserExtension: "browser_extension"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FallbackDomains: Hashable, Sendable, JSON.Coded {
        public var suffix: String
        public var description: String?
        public var dnsServer: [String]?

        public init(suffix: String, description: String? = nil, dnsServer: [String]? = nil) {
            self.suffix = suffix
            self.description = description
            self.dnsServer = dnsServer
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request.Create {
    public enum ProfileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warp
        case browserExtension
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId.ProfileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "warp": .warp
            case "browser_extension": .browserExtension
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warp: "warp"
        case .browserExtension: "browser_extension"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId {
    public enum ProfileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warp
        case browserExtension
        case other(String)
    }
}
