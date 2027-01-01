public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_7
import Cloudflare_Contracts_8
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import JSON

extension Cloudflare.Path.Account.Magic.Bgp {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: String
    }
}

extension Cloudflare.Path.Account.Magic.Bgp {
    public func profile(_ profileId: String) -> Cloudflare.Path.Account.Magic.Bgp.Profile { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Magic.Bgp.Profile {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse {
        try await self.contract.accounts.magic.bgp.filterProfiles.get(accountId: self.accountId, profileId: self.profileId)
    }

    public func replace(
        description: String? = nil,
        matchAction: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace.MatchAction? = nil,
        name: String? = nil,
        targets: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse {
        try await self.contract.accounts.magic.bgp.filterProfiles.replace(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace(description: description, matchAction: matchAction, name: name, targets: targets)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse {
        try await self.contract.accounts.magic.bgp.filterProfiles.delete(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Cf1Sites: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var cf1Sites: Cloudflare.Path.Account.Magic.Cf1Sites { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Cf1Sites {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SitesCollectionResponse { try await self.contract.accounts.magic.cf1Sites.list(accountId: self.accountId) }

    public func create(_ request: [Cloudflare.MagicCf1Site]) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SitesCollectionResponse {
        try await self.contract.accounts.magic.cf1Sites.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct CfInterconnects: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var cfInterconnects: Cloudflare.Path.Account.Magic.CfInterconnects { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.CfInterconnects {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse {
        try await self.contract.accounts.magic.cfInterconnects.get(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func replace(
        _ headers: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdHeaders,
        _ request: JSON
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse {
        try await self.contract.accounts.magic.cfInterconnects.replace(accountId: self.accountId, headers, request)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Connectors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var connectors: Cloudflare.Path.Account.Magic.Connectors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Connectors {
    public func list(
        deviceType: CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery.DeviceType? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsListResponse {
        try await self.contract.accounts.magic.connectors.list(accountId: self.accountId, CloudflareContracts7.Accounts.Magic.Connectors.Request.ListQuery(deviceType: deviceType))
    }

    public func create(
        device: Cloudflare.MconnCustomerDeviceOptions,
        activated: Bool? = nil,
        interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Create.InterruptWindowDaysOfWeek]? = nil,
        interruptWindowDurationHours: Int64? = nil,
        interruptWindowEmbargoDates: [String]? = nil,
        interruptWindowHourOfDay: Int64? = nil,
        notes: String? = nil,
        timezone: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsCreateResponse {
        try await self.contract.accounts.magic.connectors.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.Connectors.Request.Create(
                device: device,
                activated: activated,
                interruptWindowDaysOfWeek: interruptWindowDaysOfWeek,
                interruptWindowDurationHours: interruptWindowDurationHours,
                interruptWindowEmbargoDates: interruptWindowEmbargoDates,
                interruptWindowHourOfDay: interruptWindowHourOfDay,
                notes: notes,
                timezone: timezone
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct GreTunnels: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var greTunnels: Cloudflare.Path.Account.Magic.GreTunnels { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.GreTunnels {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelsCollectionResponse {
        try await self.contract.accounts.magic.greTunnels.get(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func create(
        cloudflareGreEndpoint: String,
        customerGreEndpoint: String,
        interfaceAddress: String,
        name: String,
        automaticReturnRouting: Bool? = nil,
        bgp: Cloudflare.MagicBgpConfig? = nil,
        description: String? = nil,
        healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
        interfaceAddress6: String? = nil,
        mtu: Int64? = nil,
        ttl: Int64? = nil,
        xMagicNewHcTarget: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicCreateGreTunnelResponse {
        try await self.contract.accounts.magic.greTunnels.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.CreateHeaders(xMagicNewHcTarget: xMagicNewHcTarget),
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.Create(
                cloudflareGreEndpoint: cloudflareGreEndpoint,
                customerGreEndpoint: customerGreEndpoint,
                interfaceAddress: interfaceAddress,
                name: name,
                automaticReturnRouting: automaticReturnRouting,
                bgp: bgp,
                description: description,
                healthCheck: healthCheck,
                interfaceAddress6: interfaceAddress6,
                mtu: mtu,
                ttl: ttl
            )
        )
    }

    public func replace(
        _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdHeaders,
        _ request: JSON
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicModifiedTunnelsCollectionResponse {
        try await self.contract.accounts.magic.greTunnels.replace(accountId: self.accountId, headers, request)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct IpsecTunnels: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var ipsecTunnels: Cloudflare.Path.Account.Magic.IpsecTunnels { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.IpsecTunnels {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelsCollectionResponse {
        try await self.contract.accounts.magic.ipsecTunnels.get(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func create(
        cloudflareEndpoint: String,
        interfaceAddress: String,
        name: String,
        automaticReturnRouting: Bool? = nil,
        bgp: Cloudflare.MagicBgpConfig? = nil,
        customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities? = nil,
        customerEndpoint: String? = nil,
        description: String? = nil,
        healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
        interfaceAddress6: String? = nil,
        psk: String? = nil,
        replayProtection: Bool? = nil,
        xMagicNewHcTarget: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasCreateIpsecTunnelResponse {
        try await self.contract.accounts.magic.ipsecTunnels.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.CreateHeaders(xMagicNewHcTarget: xMagicNewHcTarget),
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.Create(
                cloudflareEndpoint: cloudflareEndpoint,
                interfaceAddress: interfaceAddress,
                name: name,
                automaticReturnRouting: automaticReturnRouting,
                bgp: bgp,
                customRemoteIdentities: customRemoteIdentities,
                customerEndpoint: customerEndpoint,
                description: description,
                healthCheck: healthCheck,
                interfaceAddress6: interfaceAddress6,
                psk: psk,
                replayProtection: replayProtection
            )
        )
    }

    public func replace(
        _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdHeaders,
        _ request: JSON
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse {
        try await self.contract.accounts.magic.ipsecTunnels.replace(accountId: self.accountId, headers, request)
    }
}

extension Cloudflare.Path.Account.Magic.IpsecTunnels {
    public struct Psk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.IpsecTunnels {
    public var psk: Cloudflare.Path.Account.Magic.IpsecTunnels.Psk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.IpsecTunnels.Psk {
    public func create(psks: [Cloudflare.MagicIpsecTunnelPskEntry], validateOnly: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicIpsecTunnelsPskResponse {
        try await self.contract.accounts.magic.ipsecTunnels.psk.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request.CreateQuery(validateOnly: validateOnly),
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request.Create(psks: psks)
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct RedundancyGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var redundancyGroups: Cloudflare.Path.Account.Magic.RedundancyGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.RedundancyGroups {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupsCollectionResponse { try await self.contract.accounts.magic.redundancyGroups.get(accountId: self.accountId) }

    public func create(
        name: String,
        description: String? = nil,
        members: [Cloudflare.MagicRedundancyMemberRequest]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupSingleResponse {
        try await self.contract.accounts.magic.redundancyGroups.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request.Create(name: name, description: description, members: members)
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Routes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var routes: Cloudflare.Path.Account.Magic.Routes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Routes {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicRoutesCollectionResponse { try await self.contract.accounts.magic.routes.get(accountId: self.accountId) }

    public func create(
        nexthop: String,
        prefix: String,
        priority: Int64,
        description: String? = nil,
        scope: Cloudflare.MagicScope? = nil,
        weight: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicCreateRouteResponse {
        try await self.contract.accounts.magic.routes.create(
            accountId: self.accountId,
            CloudflareContracts8.Accounts.Magic.Routes.Request.Create(nexthop: nexthop, prefix: prefix, priority: priority, description: description, scope: scope, weight: weight)
        )
    }

    public func replace(routes: [Cloudflare.MagicRouteUpdateSingleRequest]) async throws(Cloudflare.Failure) -> Cloudflare.MagicMultipleRouteModifiedResponse {
        try await self.contract.accounts.magic.routes.replace(accountId: self.accountId, CloudflareContracts8.Accounts.Magic.Routes.Request.ReplaceAccountIdRequest(routes: routes))
    }

    public func delete(routes: [Cloudflare.MagicRouteDeleteId]) async throws(Cloudflare.Failure) -> Cloudflare.MagicMultipleRouteDeleteResponse {
        try await self.contract.accounts.magic.routes.delete(accountId: self.accountId, CloudflareContracts8.Accounts.Magic.Routes.Request.DeleteAccountIdRequest(routes: routes))
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Sites: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var sites: Cloudflare.Path.Account.Magic.Sites { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Sites {
    public func list(connectorid: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicSitesCollectionResponse {
        try await self.contract.accounts.magic.sites.list(accountId: self.accountId, CloudflareContracts8.Accounts.Magic.Sites.Request.ListQuery(connectorid: connectorid))
    }

    public func create(
        name: String,
        connectorId: String? = nil,
        description: String? = nil,
        haMode: Bool? = nil,
        location: Cloudflare.MagicSiteLocation? = nil,
        secondaryConnectorId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteSingleResponse {
        try await self.contract.accounts.magic.sites.create(
            accountId: self.accountId,
            CloudflareContracts8.Accounts.Magic.Sites.Request.Create(
                name: name,
                connectorId: connectorId,
                description: description,
                haMode: haMode,
                location: location,
                secondaryConnectorId: secondaryConnectorId
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct AccountApp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let accountAppId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func accountApp(_ accountAppId: String) -> Cloudflare.Path.Account.Magic.AccountApp { .init(contract: contract, accountId: accountId, accountAppId: accountAppId) }
}

extension Cloudflare.Path.Account.Magic.AccountApp {
    public func replace(
        hostnames: [String]? = nil,
        ipSubnets: [String]? = nil,
        name: String? = nil,
        sourceSubnets: [String]? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse {
        try await self.contract.accounts.magic.apps.replace(
            accountId: self.accountId,
            accountAppId: self.accountAppId,
            CloudflareContracts7.Accounts.Magic.Apps.Request.Replace(hostnames: hostnames, ipSubnets: ipSubnets, name: name, sourceSubnets: sourceSubnets, type: type)
        )
    }

    public func update(
        hostnames: [String]? = nil,
        ipSubnets: [String]? = nil,
        name: String? = nil,
        sourceSubnets: [String]? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse {
        try await self.contract.accounts.magic.apps.update(
            accountId: self.accountId,
            accountAppId: self.accountAppId,
            CloudflareContracts7.Accounts.Magic.Apps.Request.Update(hostnames: hostnames, ipSubnets: ipSubnets, name: name, sourceSubnets: sourceSubnets, type: type)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse {
        try await self.contract.accounts.magic.apps.delete(accountId: self.accountId, accountAppId: self.accountAppId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Cf1Site: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let cf1SiteId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func cf1Site(_ cf1SiteId: String) -> Cloudflare.Path.Account.Magic.Cf1Site { .init(contract: contract, accountId: accountId, cf1SiteId: cf1SiteId) }
}

extension Cloudflare.Path.Account.Magic.Cf1Site {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteSingleResponse {
        try await self.contract.accounts.magic.cf1Sites.get(accountId: self.accountId, cf1SiteId: self.cf1SiteId)
    }

    public func update(description: String? = nil, location: Cloudflare.MagicCf1SiteLocation? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteSingleResponse {
        try await self.contract.accounts.magic.cf1Sites.update(
            accountId: self.accountId,
            cf1SiteId: self.cf1SiteId,
            CloudflareContracts7.Accounts.Magic.Cf1Sites.Request.Update(description: description, location: location, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteSingleResponse {
        try await self.contract.accounts.magic.cf1Sites.delete(accountId: self.accountId, cf1SiteId: self.cf1SiteId)
    }
}

extension Cloudflare.Path.Account.Magic.Cf1Site {
    public struct Ramps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let cf1SiteId: String
    }
}

extension Cloudflare.Path.Account.Magic.Cf1Site {
    public var ramps: Cloudflare.Path.Account.Magic.Cf1Site.Ramps { .init(contract: contract, accountId: accountId, cf1SiteId: cf1SiteId) }
}

extension Cloudflare.Path.Account.Magic.Cf1Site.Ramps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampsCollectionResponse {
        try await self.contract.accounts.magic.cf1Sites.ramps.list(accountId: self.accountId, cf1SiteId: self.cf1SiteId)
    }

    public func create(_ request: [Cloudflare.MagicCf1SiteRampBody]) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampsCollectionResponse {
        try await self.contract.accounts.magic.cf1Sites.ramps.create(accountId: self.accountId, cf1SiteId: self.cf1SiteId, request)
    }
}

extension Cloudflare.Path.Account.Magic.Cf1Site {
    public struct Ramp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let cf1SiteId: String
        package let rampId: String
    }
}

extension Cloudflare.Path.Account.Magic.Cf1Site {
    public func ramp(_ rampId: String) -> Cloudflare.Path.Account.Magic.Cf1Site.Ramp { .init(contract: contract, accountId: accountId, cf1SiteId: cf1SiteId, rampId: rampId) }
}

extension Cloudflare.Path.Account.Magic.Cf1Site.Ramp {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampSingleResponse {
        try await self.contract.accounts.magic.cf1Sites.ramps.get(accountId: self.accountId, cf1SiteId: self.cf1SiteId, rampId: self.rampId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampSingleResponse {
        try await self.contract.accounts.magic.cf1Sites.ramps.delete(accountId: self.accountId, cf1SiteId: self.cf1SiteId, rampId: self.rampId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct CfInterconnect: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let cfInterconnectId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func cfInterconnect(_ cfInterconnectId: String) -> Cloudflare.Path.Account.Magic.CfInterconnect { .init(contract: contract, accountId: accountId, cfInterconnectId: cfInterconnectId) }
}

extension Cloudflare.Path.Account.Magic.CfInterconnect {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasTunnelSingleResponse {
        try await self.contract.accounts.magic.cfInterconnects.get(
            accountId: self.accountId,
            cfInterconnectId: self.cfInterconnectId,
            CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdCfInterconnectIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func replace(
        automaticReturnRouting: Bool? = nil,
        bgp: Cloudflare.MagicInterconnectBgpConfig? = nil,
        description: String? = nil,
        gre: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId.Gre? = nil,
        healthCheck: Cloudflare.MagicInterconnectHealthCheck? = nil,
        interfaceAddress: String? = nil,
        interfaceAddress6: String? = nil,
        mtu: Int64? = nil,
        name: String? = nil,
        xMagicNewHcTarget: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasTunnelModifiedResponse {
        try await self.contract.accounts.magic.cfInterconnects.replace(
            accountId: self.accountId,
            cfInterconnectId: self.cfInterconnectId,
            CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget),
            CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId(
                automaticReturnRouting: automaticReturnRouting,
                bgp: bgp,
                description: description,
                gre: gre,
                healthCheck: healthCheck,
                interfaceAddress: interfaceAddress,
                interfaceAddress6: interfaceAddress6,
                mtu: mtu,
                name: name
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Connector: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func connector(_ connectorId: String) -> Cloudflare.Path.Account.Magic.Connector { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsGetResponse {
        try await self.contract.accounts.magic.connectors.get(accountId: self.accountId, connectorId: self.connectorId)
    }

    public func replace(
        activated: Bool? = nil,
        interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace.InterruptWindowDaysOfWeek]? = nil,
        interruptWindowDurationHours: Int64? = nil,
        interruptWindowEmbargoDates: [String]? = nil,
        interruptWindowHourOfDay: Int64? = nil,
        notes: String? = nil,
        timezone: String? = nil,
        provisionLicense: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsUpdateResponse {
        try await self.contract.accounts.magic.connectors.replace(
            accountId: self.accountId,
            connectorId: self.connectorId,
            CloudflareContracts7.Accounts.Magic.Connectors.Request.Replace(
                activated: activated,
                interruptWindowDaysOfWeek: interruptWindowDaysOfWeek,
                interruptWindowDurationHours: interruptWindowDurationHours,
                interruptWindowEmbargoDates: interruptWindowEmbargoDates,
                interruptWindowHourOfDay: interruptWindowHourOfDay,
                notes: notes,
                timezone: timezone,
                provisionLicense: provisionLicense
            )
        )
    }

    public func update(
        activated: Bool? = nil,
        interruptWindowDaysOfWeek: [CloudflareContracts7.Accounts.Magic.Connectors.Request.Update.InterruptWindowDaysOfWeek]? = nil,
        interruptWindowDurationHours: Int64? = nil,
        interruptWindowEmbargoDates: [String]? = nil,
        interruptWindowHourOfDay: Int64? = nil,
        notes: String? = nil,
        timezone: String? = nil,
        provisionLicense: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsEditResponse {
        try await self.contract.accounts.magic.connectors.update(
            accountId: self.accountId,
            connectorId: self.connectorId,
            CloudflareContracts7.Accounts.Magic.Connectors.Request.Update(
                activated: activated,
                interruptWindowDaysOfWeek: interruptWindowDaysOfWeek,
                interruptWindowDurationHours: interruptWindowDurationHours,
                interruptWindowEmbargoDates: interruptWindowEmbargoDates,
                interruptWindowHourOfDay: interruptWindowHourOfDay,
                notes: notes,
                timezone: timezone,
                provisionLicense: provisionLicense
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MconnCustomerConnectorsDeleteResponse {
        try await self.contract.accounts.magic.connectors.delete(accountId: self.accountId, connectorId: self.connectorId)
    }
}
