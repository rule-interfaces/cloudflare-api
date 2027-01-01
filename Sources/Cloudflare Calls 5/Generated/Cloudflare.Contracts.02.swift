public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_4
public import Cloudflare_Contracts_18
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import JSON

extension Cloudflare.Path.Account.Devices.Registrations {
    public struct Revoke: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Registrations {
    public var revoke: Cloudflare.Path.Account.Devices.Registrations.Revoke { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Registrations.Revoke {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(id: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteRegistrationsReply {
        try await self.contract.accounts.devices.registrations.revoke.create(accountId: self.accountId, CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Request.CreateQuery(id: id))
    }
}

extension Cloudflare.Path.Account.Devices.Registrations {
    public struct Unrevoke: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Registrations {
    public var unrevoke: Cloudflare.Path.Account.Devices.Registrations.Unrevoke { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Registrations.Unrevoke {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(id: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteRegistrationsReply {
        try await self.contract.accounts.devices.registrations.unrevoke.create(accountId: self.accountId, CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Request.CreateQuery(id: id))
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Resilience: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var resilience: Cloudflare.Path.Account.Devices.Resilience { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Resilience {
    public struct Disconnect: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Resilience {
    public var disconnect: Cloudflare.Path.Account.Devices.Resilience.Disconnect { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Resilience.Disconnect {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesGlobalWarpOverrideResponse {
        try await self.contract.accounts.devices.resilience.disconnect.get(accountId: self.accountId)
    }

    public func create(disconnect: Bool, justification: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesGlobalWarpOverrideResponse {
        try await self.contract.accounts.devices.resilience.disconnect.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Request.Create(disconnect: disconnect, justification: justification)
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Revoke: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var revoke: Cloudflare.Path.Account.Devices.Revoke { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Revoke {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: [String]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesApiResponseSingle {
        try await self.contract.accounts.devices.revoke.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var settings: Cloudflare.Path.Account.Devices.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse {
        try await self.contract.accounts.devices.settings.get(accountId: self.accountId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        disableForTime: Int64? = nil,
        externalEmergencySignalEnabled: Bool? = nil,
        externalEmergencySignalFingerprint: String? = nil,
        externalEmergencySignalInterval: String? = nil,
        externalEmergencySignalUrl: String? = nil,
        gatewayProxyEnabled: Bool? = nil,
        gatewayUdpProxyEnabled: Bool? = nil,
        rootCertificateInstallationEnabled: Bool? = nil,
        useZtVirtualIp: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse {
        try await self.contract.accounts.devices.settings.replace(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Settings.Request.Replace(
                disableForTime: disableForTime,
                externalEmergencySignalEnabled: externalEmergencySignalEnabled,
                externalEmergencySignalFingerprint: externalEmergencySignalFingerprint,
                externalEmergencySignalInterval: externalEmergencySignalInterval,
                externalEmergencySignalUrl: externalEmergencySignalUrl,
                gatewayProxyEnabled: gatewayProxyEnabled,
                gatewayUdpProxyEnabled: gatewayUdpProxyEnabled,
                rootCertificateInstallationEnabled: rootCertificateInstallationEnabled,
                useZtVirtualIp: useZtVirtualIp
            )
        )
    }

    public func update(
        disableForTime: Int64? = nil,
        externalEmergencySignalEnabled: Bool? = nil,
        externalEmergencySignalFingerprint: String? = nil,
        externalEmergencySignalInterval: String? = nil,
        externalEmergencySignalUrl: String? = nil,
        gatewayProxyEnabled: Bool? = nil,
        gatewayUdpProxyEnabled: Bool? = nil,
        rootCertificateInstallationEnabled: Bool? = nil,
        useZtVirtualIp: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse {
        try await self.contract.accounts.devices.settings.update(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Settings.Request.Update(
                disableForTime: disableForTime,
                externalEmergencySignalEnabled: externalEmergencySignalEnabled,
                externalEmergencySignalFingerprint: externalEmergencySignalFingerprint,
                externalEmergencySignalInterval: externalEmergencySignalInterval,
                externalEmergencySignalUrl: externalEmergencySignalUrl,
                gatewayProxyEnabled: gatewayProxyEnabled,
                gatewayUdpProxyEnabled: gatewayUdpProxyEnabled,
                rootCertificateInstallationEnabled: rootCertificateInstallationEnabled,
                useZtVirtualIp: useZtVirtualIp
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse {
        try await self.contract.accounts.devices.settings.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Unrevoke: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var unrevoke: Cloudflare.Path.Account.Devices.Unrevoke { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Unrevoke {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: [String]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesApiResponseSingle {
        try await self.contract.accounts.devices.unrevoke.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func group(_ groupId: String) -> Cloudflare.Path.Account.Devices.Group { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.Devices.Group {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CreateDeploymentGroupReply {
        try await self.contract.accounts.devices.deploymentGroups.get(accountId: self.accountId, groupId: self.groupId)
    }

    public func update(
        name: String? = nil,
        policyIds: [String]? = nil,
        versionConfig: [Cloudflare.TeamsDevicesVersionConfig]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateDeploymentGroupReply {
        try await self.contract.accounts.devices.deploymentGroups.update(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.Update(name: name, policyIds: policyIds, versionConfig: versionConfig)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeploymentGroupReply {
        try await self.contract.accounts.devices.deploymentGroups.delete(accountId: self.accountId, groupId: self.groupId)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func profile(_ profileId: String) -> Cloudflare.Path.Account.Devices.Profile { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Devices.Profile {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CreateIpProfileReply {
        try await self.contract.accounts.devices.ipProfiles.get(accountId: self.accountId, profileId: self.profileId)
    }

    public func update(
        description: String? = nil,
        enabled: Bool? = nil,
        match: String? = nil,
        name: String? = nil,
        precedence: Int64? = nil,
        subnetId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateIpProfileReply {
        try await self.contract.accounts.devices.ipProfiles.update(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts18.Accounts.Devices.IpProfiles.Request.Update(description: description, enabled: enabled, match: match, name: name, precedence: precedence, subnetId: subnetId)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeploymentGroupReply {
        try await self.contract.accounts.devices.ipProfiles.delete(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Network: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let networkId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func network(_ networkId: String) -> Cloudflare.Path.Account.Devices.Network { .init(contract: contract, accountId: accountId, networkId: networkId) }
}

extension Cloudflare.Path.Account.Devices.Network {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasSingleResponse {
        try await self.contract.accounts.devices.networks.get(accountId: self.accountId, networkId: self.networkId)
    }

    public func replace(
        config: Cloudflare.TeamsDevicesTlsConfigRequest? = nil,
        name: String? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasSingleResponse {
        try await self.contract.accounts.devices.networks.replace(
            accountId: self.accountId,
            networkId: self.networkId,
            CloudflareContracts18.Accounts.Devices.Networks.Request.Replace(config: config, name: name, type: type)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasResponseCollection {
        try await self.contract.accounts.devices.networks.delete(accountId: self.accountId, networkId: self.networkId)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Device: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func device(_ deviceId: String) -> Cloudflare.Path.Account.Devices.Device { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Devices.Device {
    public func get(include: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.GetDeviceReply {
        try await self.contract.accounts.devices.physicalDevices.get(
            accountId: self.accountId,
            deviceId: self.deviceId,
            CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.GetQuery(include: include)
        )
    }

    public func update(tags: [String: String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.GetDeviceReply {
        try await self.contract.accounts.devices.physicalDevices.update(
            accountId: self.accountId,
            deviceId: self.deviceId,
            CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.Update(tags: tags)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeviceReply {
        try await self.contract.accounts.devices.physicalDevices.delete(accountId: self.accountId, deviceId: self.deviceId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func revoke() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeviceReply {
        try await self.contract.accounts.devices.physicalDevices.revoke(accountId: self.accountId, deviceId: self.deviceId)
    }
}

extension Cloudflare.Path.Account.Devices.Device {
    public struct Posture: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Devices.Device {
    public var posture: Cloudflare.Path.Account.Devices.Device.Posture { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Devices.Device.Posture {
    public struct Check: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Devices.Device.Posture {
    public var check: Cloudflare.Path.Account.Devices.Device.Posture.Check { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Devices.Device.Posture.Check {
    public func list(
        postureCategory: CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery.PostureCategory? = nil,
        platform: Bool? = nil,
        enrich: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Reply.List {
        try await self.contract.accounts.devices.physicalDevices.posture.check.list(
            accountId: self.accountId,
            deviceId: self.deviceId,
            CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.Request.ListQuery(postureCategory: postureCategory, platform: platform, enrich: enrich, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct PolicyStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func policy(_ policyId: String) -> Cloudflare.Path.Account.Devices.PolicyStep { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponse {
        try await self.contract.accounts.devices.policy.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func update(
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
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponse {
        try await self.contract.accounts.devices.policy.update(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdPolicyId(
                allowModeSwitch: allowModeSwitch,
                allowUpdates: allowUpdates,
                allowedToLeave: allowedToLeave,
                alwaysExclude: alwaysExclude,
                alwaysInclude: alwaysInclude,
                autoConnect: autoConnect,
                browserExtensionConfig: browserExtensionConfig,
                captivePortal: captivePortal,
                default: `default`,
                description: description,
                disableAutoFallback: disableAutoFallback,
                dnsSearchSuffixes: dnsSearchSuffixes,
                enableDeviceCredentialAuthentication: enableDeviceCredentialAuthentication,
                enableNetbt: enableNetbt,
                enabled: enabled,
                exclude: exclude,
                excludeOfficeIps: excludeOfficeIps,
                globalAcceleration: globalAcceleration,
                include: include,
                lanAllowMinutes: lanAllowMinutes,
                lanAllowSubnetSize: lanAllowSubnetSize,
                match: match,
                name: name,
                precedence: precedence,
                profileType: profileType,
                registerInterfaceIpWithDns: registerInterfaceIpWithDns,
                sccmVpnBoundarySupport: sccmVpnBoundarySupport,
                serviceModeV2: serviceModeV2,
                speedTestSettings: speedTestSettings,
                supportUrl: supportUrl,
                switchLocked: switchLocked,
                tunnelProtocol: tunnelProtocol,
                uninstallProtection: uninstallProtection,
                virtualNetworks: virtualNetworks
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponseCollection {
        try await self.contract.accounts.devices.policy.delete(accountId: self.accountId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public struct Exclude: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public var exclude: Cloudflare.Path.Account.Devices.PolicyStep.Exclude { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Devices.PolicyStep.Exclude {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection {
        try await self.contract.accounts.devices.policy.exclude.list(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.ListAccountIdPolicyIdQuery(page: page, perPage: perPage)
        )
    }

    public func replace(_ request: [Cloudflare.TeamsDevicesSplitTunnelRequest]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection {
        try await self.contract.accounts.devices.policy.exclude.replace(accountId: self.accountId, policyId: self.policyId, request)
    }

    public func delete(resetDefaults: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection {
        try await self.contract.accounts.devices.policy.exclude.delete(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.DeleteAccountIdPolicyIdQuery(resetDefaults: resetDefaults)
        )
    }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public struct FallbackDomains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public var fallbackDomains: Cloudflare.Path.Account.Devices.PolicyStep.FallbackDomains { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Devices.PolicyStep.FallbackDomains {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
        try await self.contract.accounts.devices.policy.fallbackDomains.list(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ListAccountIdPolicyIdQuery(page: page, perPage: perPage)
        )
    }

    public func replace(
        _ request: [CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ReplaceAccountIdPolicyIdBody]
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
        try await self.contract.accounts.devices.policy.fallbackDomains.replace(accountId: self.accountId, policyId: self.policyId, request)
    }

    public func delete(resetDefaults: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
        try await self.contract.accounts.devices.policy.fallbackDomains.delete(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.DeleteAccountIdPolicyIdQuery(resetDefaults: resetDefaults)
        )
    }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public struct Include: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Devices.PolicyStep {
    public var include: Cloudflare.Path.Account.Devices.PolicyStep.Include { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Devices.PolicyStep.Include {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection {
        try await self.contract.accounts.devices.policy.include.list(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts18.Accounts.Devices.Policy.Include.Request.ListAccountIdPolicyIdQuery(page: page, perPage: perPage)
        )
    }

    public func replace(_ request: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection {
        try await self.contract.accounts.devices.policy.include.replace(accountId: self.accountId, policyId: self.policyId, request)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Devices.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Devices.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSingleResponse {
        try await self.contract.accounts.devices.posture.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func replace(
        name: String,
        type: CloudflareContracts18.Accounts.Devices.Posture.Request.Replace.TypeValue,
        description: String? = nil,
        expiration: String? = nil,
        input: Cloudflare.TeamsDevicesInput? = nil,
        match: [Cloudflare.TeamsDevicesMatchItem]? = nil,
        schedule: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSingleResponse {
        try await self.contract.accounts.devices.posture.replace(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts18.Accounts.Devices.Posture.Request.Replace(name: name, type: type, description: description, expiration: expiration, input: input, match: match, schedule: schedule)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesIdResponse {
        try await self.contract.accounts.devices.posture.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}
