public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomStatusResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomStatusResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomStatusResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WaitingroomStatusResponse.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event_prequeueing": .eventPrequeueing
            case "not_queueing": .notQueueing
            case "queueing": .queueing
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eventPrequeueing: "event_prequeueing"
        case .notQueueing: "not_queueing"
        case .queueing: "queueing"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomStatusResponse.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventPrequeueing
        case notQueueing
        case queueing
        case suspended
        case other(String)
    }
}

extension Cloudflare.WaitingroomStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var estimatedQueuedUsers: Int64?
        public var estimatedTotalActiveUsers: Int64?
        public var eventId: String?
        public var maxEstimatedTimeMinutes: Int64?
        public var status: Cloudflare.WaitingroomStatusResponse.Result.Status?

        public init(
            estimatedQueuedUsers: Int64? = nil,
            estimatedTotalActiveUsers: Int64? = nil,
            eventId: String? = nil,
            maxEstimatedTimeMinutes: Int64? = nil,
            status: Cloudflare.WaitingroomStatusResponse.Result.Status? = nil
        ) {
            self.estimatedQueuedUsers = estimatedQueuedUsers
            self.estimatedTotalActiveUsers = estimatedTotalActiveUsers
            self.eventId = eventId
            self.maxEstimatedTimeMinutes = maxEstimatedTimeMinutes
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomWaitingroom
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomWaitingroom, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomWaitingRoomIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var result: Cloudflare.WaitingroomWaitingRoomIdResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WaitingroomWaitingRoomIdResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WaitingroomWaitingRoomIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessInfraPolicyReq: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessInfraPolicyReq.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var connectionRules: Cloudflare.AccessConnectionRulesInfra?
        public var mfaConfig: Cloudflare.AccessInfraMfaConfig?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessInfraPolicyReq.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            connectionRules: Cloudflare.AccessConnectionRulesInfra? = nil,
            mfaConfig: Cloudflare.AccessInfraMfaConfig? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.connectionRules = connectionRules
            self.mfaConfig = mfaConfig
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessInfraPolicyReq.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessInfraPolicyReq {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var decision: Cloudflare.AccessAppPolicyResponse.Decision?
        public var exclude: [Cloudflare.AccessRule]?
        public var id: String?
        public var include: [Cloudflare.AccessRule]?
        public var name: String?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var accountId: String?
        public var precedence: Int64?

        public init(
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            decision: Cloudflare.AccessAppPolicyResponse.Decision? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            id: String? = nil,
            include: [Cloudflare.AccessRule]? = nil,
            name: String? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accountId: String? = nil,
            precedence: Int64? = nil
        ) {
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.createdAt = createdAt
            self.decision = decision
            self.exclude = exclude
            self.id = id
            self.include = include
            self.name = name
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
            self.updatedAt = updatedAt
            self.accountId = accountId
            self.precedence = precedence
        }
    }
}

extension Cloudflare.AccessAppPolicyResponse.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppPolicyResponse {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessInfraPolicyResp: Hashable, Sendable, JSON.Coded {
        public var connectionRules: Cloudflare.AccessConnectionRulesInfra?
        public var mfaConfig: Cloudflare.AccessInfraMfaConfig?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var decision: Cloudflare.AccessInfraPolicyResp.Decision?
        public var exclude: [Cloudflare.AccessRule]?
        public var id: String?
        public var include: [Cloudflare.AccessRule]?
        public var name: String?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            connectionRules: Cloudflare.AccessConnectionRulesInfra? = nil,
            mfaConfig: Cloudflare.AccessInfraMfaConfig? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            decision: Cloudflare.AccessInfraPolicyResp.Decision? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            id: String? = nil,
            include: [Cloudflare.AccessRule]? = nil,
            name: String? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.connectionRules = connectionRules
            self.mfaConfig = mfaConfig
            self.createdAt = createdAt
            self.decision = decision
            self.exclude = exclude
            self.id = id
            self.include = include
            self.name = name
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.AccessInfraPolicyResp.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessInfraPolicyResp {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroups2: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exclude: [Cloudflare.AccessRule]?
        public var id: String?
        public var include: [Cloudflare.AccessRule]?
        public var isDefault: [Cloudflare.AccessRule]?
        public var name: String?
        public var require: [Cloudflare.AccessRule]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            id: String? = nil,
            include: [Cloudflare.AccessRule]? = nil,
            isDefault: [Cloudflare.AccessRule]? = nil,
            name: String? = nil,
            require: [Cloudflare.AccessRule]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.exclude = exclude
            self.id = id
            self.include = include
            self.isDefault = isDefault
            self.name = name
            self.require = require
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelConfig: Hashable, Sendable, JSON.Coded {
        public var ingress: [Cloudflare.TunnelIngressRule]?
        @Named("originRequest")
        public var originRequest: Cloudflare.TunnelOriginRequest?
        @Named("warp-routing")
        public var warpRouting: Cloudflare.TunnelConfig.WarpRouting?

        public init(ingress: [Cloudflare.TunnelIngressRule]? = nil, originRequest: Cloudflare.TunnelOriginRequest? = nil, warpRouting: Cloudflare.TunnelConfig.WarpRouting? = nil) {
            self.ingress = ingress
            self.originRequest = originRequest
            self.warpRouting = warpRouting
        }
    }
}

extension Cloudflare.TunnelConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarpRouting: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDeviceSettingsPolicy: Hashable, Sendable, JSON.Coded {
        public var allowModeSwitch: Bool?
        public var allowUpdates: Bool?
        public var allowedToLeave: Bool?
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
        public var exclude: [Cloudflare.TeamsDevicesSplitTunnel]?
        public var excludeOfficeIps: Bool?
        public var fallbackDomains: [Cloudflare.TeamsDevicesFallbackDomain]?
        public var gatewayUniqueId: String?
        public var globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration?
        public var include: [Cloudflare.TeamsDevicesSplitTunnelInclude]?
        public var lanAllowMinutes: Double?
        public var lanAllowSubnetSize: Double?
        public var match: String?
        public var name: String?
        public var policyId: String?
        public var precedence: Int64?
        public var profileType: Cloudflare.TeamsDevicesDeviceSettingsPolicy.ProfileType?
        public var registerInterfaceIpWithDns: Bool?
        public var sccmVpnBoundarySupport: Bool?
        public var serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2?
        public var supportUrl: String?
        public var switchLocked: Bool?
        public var targetTests: [Cloudflare.TeamsDevicesTargetDexTest]?
        public var tunnelProtocol: String?
        public var uninstallProtection: Bool?
        public var virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworks?

        public init(
            allowModeSwitch: Bool? = nil,
            allowUpdates: Bool? = nil,
            allowedToLeave: Bool? = nil,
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
            exclude: [Cloudflare.TeamsDevicesSplitTunnel]? = nil,
            excludeOfficeIps: Bool? = nil,
            fallbackDomains: [Cloudflare.TeamsDevicesFallbackDomain]? = nil,
            gatewayUniqueId: String? = nil,
            globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration? = nil,
            include: [Cloudflare.TeamsDevicesSplitTunnelInclude]? = nil,
            lanAllowMinutes: Double? = nil,
            lanAllowSubnetSize: Double? = nil,
            match: String? = nil,
            name: String? = nil,
            policyId: String? = nil,
            precedence: Int64? = nil,
            profileType: Cloudflare.TeamsDevicesDeviceSettingsPolicy.ProfileType? = nil,
            registerInterfaceIpWithDns: Bool? = nil,
            sccmVpnBoundarySupport: Bool? = nil,
            serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2? = nil,
            supportUrl: String? = nil,
            switchLocked: Bool? = nil,
            targetTests: [Cloudflare.TeamsDevicesTargetDexTest]? = nil,
            tunnelProtocol: String? = nil,
            uninstallProtection: Bool? = nil,
            virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworks? = nil
        ) {
            self.allowModeSwitch = allowModeSwitch
            self.allowUpdates = allowUpdates
            self.allowedToLeave = allowedToLeave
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
            self.gatewayUniqueId = gatewayUniqueId
            self.globalAcceleration = globalAcceleration
            self.include = include
            self.lanAllowMinutes = lanAllowMinutes
            self.lanAllowSubnetSize = lanAllowSubnetSize
            self.match = match
            self.name = name
            self.policyId = policyId
            self.precedence = precedence
            self.profileType = profileType
            self.registerInterfaceIpWithDns = registerInterfaceIpWithDns
            self.sccmVpnBoundarySupport = sccmVpnBoundarySupport
            self.serviceModeV2 = serviceModeV2
            self.supportUrl = supportUrl
            self.switchLocked = switchLocked
            self.targetTests = targetTests
            self.tunnelProtocol = tunnelProtocol
            self.uninstallProtection = uninstallProtection
            self.virtualNetworks = virtualNetworks
        }
    }
}

extension Cloudflare.TeamsDevicesDeviceSettingsPolicy.ProfileType {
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

extension Cloudflare.TeamsDevicesDeviceSettingsPolicy {
    public enum ProfileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warp
        case browserExtension
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDefaultDeviceSettingsPolicy: Hashable, Sendable, JSON.Coded {
        public var allowModeSwitch: Bool?
        public var allowUpdates: Bool?
        public var allowedToLeave: Bool?
        public var autoConnect: Int64?
        public var captivePortal: Int64?
        public var `default`: Bool?
        public var description: String?
        public var disableAutoFallback: Bool?
        public var dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]?
        public var enableDeviceCredentialAuthentication: Bool?
        public var enableNetbt: Bool?
        public var enabled: Bool?
        public var exclude: [Cloudflare.TeamsDevicesSplitTunnel]?
        public var excludeOfficeIps: Bool?
        public var fallbackDomains: [Cloudflare.TeamsDevicesFallbackDomain]?
        public var gatewayUniqueId: String?
        public var globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration?
        public var include: [Cloudflare.TeamsDevicesSplitTunnelInclude]?
        public var lanAllowMinutes: Double?
        public var lanAllowSubnetSize: Double?
        public var policyId: String?
        public var profileType: Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy.ProfileType?
        public var registerInterfaceIpWithDns: Bool?
        public var sccmVpnBoundarySupport: Bool?
        public var serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2?
        public var supportUrl: String?
        public var switchLocked: Bool?
        public var tunnelProtocol: String?
        public var uninstallProtection: Bool?
        public var virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworks?

        public init(
            allowModeSwitch: Bool? = nil,
            allowUpdates: Bool? = nil,
            allowedToLeave: Bool? = nil,
            autoConnect: Int64? = nil,
            captivePortal: Int64? = nil,
            default: Bool? = nil,
            description: String? = nil,
            disableAutoFallback: Bool? = nil,
            dnsSearchSuffixes: [Cloudflare.TeamsDevicesDnsSearchSuffix]? = nil,
            enableDeviceCredentialAuthentication: Bool? = nil,
            enableNetbt: Bool? = nil,
            enabled: Bool? = nil,
            exclude: [Cloudflare.TeamsDevicesSplitTunnel]? = nil,
            excludeOfficeIps: Bool? = nil,
            fallbackDomains: [Cloudflare.TeamsDevicesFallbackDomain]? = nil,
            gatewayUniqueId: String? = nil,
            globalAcceleration: Cloudflare.TeamsDevicesGlobalAcceleration? = nil,
            include: [Cloudflare.TeamsDevicesSplitTunnelInclude]? = nil,
            lanAllowMinutes: Double? = nil,
            lanAllowSubnetSize: Double? = nil,
            policyId: String? = nil,
            profileType: Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy.ProfileType? = nil,
            registerInterfaceIpWithDns: Bool? = nil,
            sccmVpnBoundarySupport: Bool? = nil,
            serviceModeV2: Cloudflare.TeamsDevicesServiceModeV2? = nil,
            supportUrl: String? = nil,
            switchLocked: Bool? = nil,
            tunnelProtocol: String? = nil,
            uninstallProtection: Bool? = nil,
            virtualNetworks: Cloudflare.TeamsDevicesVirtualNetworks? = nil
        ) {
            self.allowModeSwitch = allowModeSwitch
            self.allowUpdates = allowUpdates
            self.allowedToLeave = allowedToLeave
            self.autoConnect = autoConnect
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
            self.gatewayUniqueId = gatewayUniqueId
            self.globalAcceleration = globalAcceleration
            self.include = include
            self.lanAllowMinutes = lanAllowMinutes
            self.lanAllowSubnetSize = lanAllowSubnetSize
            self.policyId = policyId
            self.profileType = profileType
            self.registerInterfaceIpWithDns = registerInterfaceIpWithDns
            self.sccmVpnBoundarySupport = sccmVpnBoundarySupport
            self.serviceModeV2 = serviceModeV2
            self.supportUrl = supportUrl
            self.switchLocked = switchLocked
            self.tunnelProtocol = tunnelProtocol
            self.uninstallProtection = uninstallProtection
            self.virtualNetworks = virtualNetworks
        }
    }
}

extension Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy.ProfileType {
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

extension Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy {
    public enum ProfileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warp
        case browserExtension
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicePostureRules: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var expiration: String?
        public var id: String?
        public var input: Cloudflare.TeamsDevicesInput?
        public var match: [Cloudflare.TeamsDevicesMatchItem]?
        public var name: String?
        public var schedule: String?
        public var type: Cloudflare.TeamsDevicesDevicePostureRules.TypeValue?

        public init(
            description: String? = nil,
            enabled: Bool? = nil,
            expiration: String? = nil,
            id: String? = nil,
            input: Cloudflare.TeamsDevicesInput? = nil,
            match: [Cloudflare.TeamsDevicesMatchItem]? = nil,
            name: String? = nil,
            schedule: String? = nil,
            type: Cloudflare.TeamsDevicesDevicePostureRules.TypeValue? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.expiration = expiration
            self.id = id
            self.input = input
            self.match = match
            self.name = name
            self.schedule = schedule
            self.type = type
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureRules.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "application": .application
            case "tanium": .tanium
            case "gateway": .gateway
            case "warp": .warp
            case "disk_encryption": .diskEncryption
            case "serial_number": .serialNumber
            case "sentinelone": .sentinelone
            case "carbonblack": .carbonblack
            case "firewall": .firewall
            case "os_version": .osVersion
            case "domain_joined": .domainJoined
            case "client_certificate": .clientCertificate
            case "client_certificate_v2": .clientCertificateV2
            case "antivirus": .antivirus
            case "unique_client_id": .uniqueClientId
            case "kolide": .kolide
            case "tanium_s2s": .taniumS2s
            case "crowdstrike_s2s": .crowdstrikeS2s
            case "intune": .intune
            case "workspace_one": .workspaceOne
            case "sentinelone_s2s": .sentineloneS2s
            case "custom_s2s": .customS2s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .application: "application"
        case .tanium: "tanium"
        case .gateway: "gateway"
        case .warp: "warp"
        case .diskEncryption: "disk_encryption"
        case .serialNumber: "serial_number"
        case .sentinelone: "sentinelone"
        case .carbonblack: "carbonblack"
        case .firewall: "firewall"
        case .osVersion: "os_version"
        case .domainJoined: "domain_joined"
        case .clientCertificate: "client_certificate"
        case .clientCertificateV2: "client_certificate_v2"
        case .antivirus: "antivirus"
        case .uniqueClientId: "unique_client_id"
        case .kolide: "kolide"
        case .taniumS2s: "tanium_s2s"
        case .crowdstrikeS2s: "crowdstrike_s2s"
        case .intune: "intune"
        case .workspaceOne: "workspace_one"
        case .sentineloneS2s: "sentinelone_s2s"
        case .customS2s: "custom_s2s"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureRules {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case application
        case tanium
        case gateway
        case warp
        case diskEncryption
        case serialNumber
        case sentinelone
        case carbonblack
        case firewall
        case osVersion
        case domainJoined
        case clientCertificate
        case clientCertificateV2
        case antivirus
        case uniqueClientId
        case kolide
        case taniumS2s
        case crowdstrikeS2s
        case intune
        case workspaceOne
        case sentineloneS2s
        case customS2s
        case other(String)
    }
}
