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
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Devices.ClientVersions {
    public struct TargetEnvironments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.ClientVersions {
    public var targetEnvironments: Cloudflare.Path.Account.Devices.ClientVersions.TargetEnvironments { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.ClientVersions.TargetEnvironments {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.Reply.List {
        try await self.contract.accounts.devices.clientVersions.targetEnvironments.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct DeploymentGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var deploymentGroups: Cloudflare.Path.Account.Devices.DeploymentGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.DeploymentGroups {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.DeploymentGroups.Reply.List {
        try await self.contract.accounts.devices.deploymentGroups.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(name: String, versionConfig: [Cloudflare.TeamsDevicesVersionConfig], policyIds: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CreateDeploymentGroupReply {
        try await self.contract.accounts.devices.deploymentGroups.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.DeploymentGroups.Request.Create(name: name, versionConfig: versionConfig, policyIds: policyIds)
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct IpProfiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var ipProfiles: Cloudflare.Path.Account.Devices.IpProfiles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.IpProfiles {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.IpProfiles.Reply.List {
        try await self.contract.accounts.devices.ipProfiles.list(accountId: self.accountId, CloudflareContracts18.Accounts.Devices.IpProfiles.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        match: String,
        name: String,
        precedence: Int64,
        subnetId: String,
        description: String? = nil,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateIpProfileReply {
        try await self.contract.accounts.devices.ipProfiles.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.IpProfiles.Request.Create(match: match, name: name, precedence: precedence, subnetId: subnetId, description: description, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var logs: Cloudflare.Path.Account.Devices.Logs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Logs {
    public struct Posture: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Logs {
    public var posture: Cloudflare.Path.Account.Devices.Logs.Posture { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Logs.Posture {
    public func list(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        deviceId: String? = nil,
        ruleId: String? = nil,
        os: [String]? = nil,
        result: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Logs.Posture.Reply.List {
        try await self.contract.accounts.devices.logs.posture.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Logs.Posture.Request.ListQuery(since: since, until: until, deviceId: deviceId, ruleId: ruleId, os: os, result: result, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Networks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var networks: Cloudflare.Path.Account.Devices.Networks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Networks {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasResponseCollection {
        try await self.contract.accounts.devices.networks.list(accountId: self.accountId)
    }

    public func create(config: Cloudflare.TeamsDevicesTlsConfigRequest, name: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesComponentsSchemasSingleResponse {
        try await self.contract.accounts.devices.networks.create(accountId: self.accountId, CloudflareContracts18.Accounts.Devices.Networks.Request.Create(config: config, name: name))
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct OverrideCodes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var overrideCodes: Cloudflare.Path.Account.Devices.OverrideCodes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.OverrideCodes {
    public func create(
        durationHours: Int64,
        scope: CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create.Scope,
        deviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.OverrideCodes.Reply.Create {
        try await self.contract.accounts.devices.overrideCodes.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.OverrideCodes.Request.Create(durationHours: durationHours, scope: scope, deviceId: deviceId)
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct PhysicalDevices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var physicalDevices: Cloudflare.Path.Account.Devices.PhysicalDevices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.PhysicalDevices {
    public func list(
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
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.PhysicalDevices.Reply.List {
        try await self.contract.accounts.devices.physicalDevices.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.PhysicalDevices.Request.ListQuery(
                cursor: cursor,
                sortBy: sortBy,
                sortOrder: sortOrder,
                lastSeenUserEmail: lastSeenUserEmail,
                seenAfter: seenAfter,
                seenBefore: seenBefore,
                perPage: perPage,
                search: search,
                activeRegistrations: activeRegistrations,
                hasRegistrationType: hasRegistrationType,
                id: id,
                tag: tag,
                lastSeenRegistrationPolicyId: lastSeenRegistrationPolicyId,
                include: include
            )
        )
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var policies: Cloudflare.Path.Account.Devices.Policies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Policies {
    public func list(
        profileType: CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery.ProfileType? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponseCollection {
        try await self.contract.accounts.devices.policies.list(accountId: self.accountId, CloudflareContracts18.Accounts.Devices.Policies.Request.ListQuery(profileType: profileType))
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var policy: Cloudflare.Path.Account.Devices.Policy { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse { try await self.contract.accounts.devices.policy.get(accountId: self.accountId) }

    public func create(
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
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceSettingsResponse {
        try await self.contract.accounts.devices.policy.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.Request.Create(
                name: name,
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
                fallbackDomains: fallbackDomains,
                globalAcceleration: globalAcceleration,
                include: include,
                lanAllowMinutes: lanAllowMinutes,
                lanAllowSubnetSize: lanAllowSubnetSize,
                match: match,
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

    public func update(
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
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse {
        try await self.contract.accounts.devices.policy.update(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.Request.UpdateAccountIdRequest(
                allowModeSwitch: allowModeSwitch,
                allowUpdates: allowUpdates,
                allowedToLeave: allowedToLeave,
                alwaysExclude: alwaysExclude,
                alwaysInclude: alwaysInclude,
                autoConnect: autoConnect,
                captivePortal: captivePortal,
                description: description,
                disableAutoFallback: disableAutoFallback,
                dnsSearchSuffixes: dnsSearchSuffixes,
                enableDeviceCredentialAuthentication: enableDeviceCredentialAuthentication,
                enableNetbt: enableNetbt,
                exclude: exclude,
                excludeOfficeIps: excludeOfficeIps,
                globalAcceleration: globalAcceleration,
                include: include,
                lanAllowMinutes: lanAllowMinutes,
                lanAllowSubnetSize: lanAllowSubnetSize,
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
}

extension Cloudflare.Path.Account.Devices.Policy {
    public struct Exclude: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Policy {
    public var exclude: Cloudflare.Path.Account.Devices.Policy.Exclude { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Policy.Exclude {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection {
        try await self.contract.accounts.devices.policy.exclude.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.ListAccountIdQuery(page: page, perPage: perPage)
        )
    }

    public func replace(_ request: [Cloudflare.TeamsDevicesSplitTunnelRequest]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection {
        try await self.contract.accounts.devices.policy.exclude.replace(accountId: self.accountId, request)
    }

    public func delete(resetDefaults: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelResponseCollection {
        try await self.contract.accounts.devices.policy.exclude.delete(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.Exclude.Request.DeleteAccountIdQuery(resetDefaults: resetDefaults)
        )
    }
}

extension Cloudflare.Path.Account.Devices.Policy {
    public struct FallbackDomains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Policy {
    public var fallbackDomains: Cloudflare.Path.Account.Devices.Policy.FallbackDomains { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Policy.FallbackDomains {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
        try await self.contract.accounts.devices.policy.fallbackDomains.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ListAccountIdQuery(page: page, perPage: perPage)
        )
    }

    public func replace(
        _ request: [CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.ReplaceAccountIdRequestBody]
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
        try await self.contract.accounts.devices.policy.fallbackDomains.replace(accountId: self.accountId, request)
    }

    public func delete(resetDefaults: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
        try await self.contract.accounts.devices.policy.fallbackDomains.delete(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.Request.DeleteAccountIdQuery(resetDefaults: resetDefaults)
        )
    }
}

extension Cloudflare.Path.Account.Devices.Policy {
    public struct Include: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Policy {
    public var include: Cloudflare.Path.Account.Devices.Policy.Include { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Policy.Include {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection {
        try await self.contract.accounts.devices.policy.include.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Policy.Include.Request.ListAccountIdQuery(page: page, perPage: perPage)
        )
    }

    public func replace(_ request: [Cloudflare.TeamsDevicesSplitTunnelIncludeRequest]) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSplitTunnelIncludeResponseCollection {
        try await self.contract.accounts.devices.policy.include.replace(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Posture: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var posture: Cloudflare.Path.Account.Devices.Posture { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Posture {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesResponseCollection { try await self.contract.accounts.devices.posture.list(accountId: self.accountId) }

    public func create(
        name: String,
        type: CloudflareContracts18.Accounts.Devices.Posture.Request.Create.TypeValue,
        description: String? = nil,
        expiration: String? = nil,
        input: Cloudflare.TeamsDevicesInput? = nil,
        match: [Cloudflare.TeamsDevicesMatchItem]? = nil,
        schedule: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSingleResponse {
        try await self.contract.accounts.devices.posture.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Posture.Request.Create(name: name, type: type, description: description, expiration: expiration, input: input, match: match, schedule: schedule)
        )
    }
}

extension Cloudflare.Path.Account.Devices.Posture {
    public struct Integration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices.Posture {
    public var integration: Cloudflare.Path.Account.Devices.Posture.Integration { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Posture.Integration {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasResponseCollection {
        try await self.contract.accounts.devices.posture.integration.list(accountId: self.accountId)
    }

    public func create(
        config: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.Config,
        interval: String,
        name: String,
        type: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create.TypeValue
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasSingleResponse {
        try await self.contract.accounts.devices.posture.integration.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Create(config: config, interval: interval, name: name, type: type)
        )
    }
}

extension Cloudflare.Path.Account.Devices.Posture {
    public struct IntegrationStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let integrationId: String
    }
}

extension Cloudflare.Path.Account.Devices.Posture {
    public func integration(_ integrationId: String) -> Cloudflare.Path.Account.Devices.Posture.IntegrationStep { .init(contract: contract, accountId: accountId, integrationId: integrationId) }
}

extension Cloudflare.Path.Account.Devices.Posture.IntegrationStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasSingleResponse {
        try await self.contract.accounts.devices.posture.integration.get(accountId: self.accountId, integrationId: self.integrationId)
    }

    public func update(
        config: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.Config? = nil,
        interval: String? = nil,
        name: String? = nil,
        type: CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasSingleResponse {
        try await self.contract.accounts.devices.posture.integration.update(
            accountId: self.accountId,
            integrationId: self.integrationId,
            CloudflareContracts18.Accounts.Devices.Posture.Integration.Request.Update(config: config, interval: interval, name: name, type: type)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesSchemasIdResponse {
        try await self.contract.accounts.devices.posture.integration.delete(accountId: self.accountId, integrationId: self.integrationId)
    }
}

extension Cloudflare.Path.Account.Devices {
    public struct Registrations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var registrations: Cloudflare.Path.Account.Devices.Registrations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.Registrations {
    public func list(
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
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Registrations.Reply.List {
        try await self.contract.accounts.devices.registrations.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.Registrations.Request.ListQuery(
                userId: userId,
                seenAfter: seenAfter,
                seenBefore: seenBefore,
                status: status,
                registrationType: registrationType,
                perPage: perPage,
                search: search,
                sortBy: sortBy,
                sortOrder: sortOrder,
                cursor: cursor,
                id: id,
                deviceId: deviceId,
                policyId: policyId,
                include: include
            )
        )
    }

    public func delete(id: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteRegistrationsReply {
        try await self.contract.accounts.devices.registrations.delete(accountId: self.accountId, CloudflareContracts18.Accounts.Devices.Registrations.Request.DeleteAccountIdQuery(id: id))
    }
}
