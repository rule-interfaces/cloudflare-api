public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
import Cloudflare_Contracts_7
public import Cloudflare_Contracts_8
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7

extension Cloudflare.Path.Account.Magic.Connector {
    public struct Interrupts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector {
    public var interrupts: Cloudflare.Path.Account.Magic.Connector.Interrupts { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector.Interrupts {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MconnConnectorInterruptsListResponse {
        try await self.contract.accounts.magic.connectors.interrupts.list(accountId: self.accountId, connectorId: self.connectorId)
    }

    public func create(
        reboot: Cloudflare.Reboot? = nil,
        restart: Cloudflare.Reboot? = nil,
        shutdown: Cloudflare.Reboot? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MconnConnectorInterruptsCreateResponse {
        try await self.contract.accounts.magic.connectors.interrupts.create(
            accountId: self.accountId,
            connectorId: self.connectorId,
            CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Request.Create(reboot: reboot, restart: restart, shutdown: shutdown)
        )
    }
}

extension Cloudflare.Path.Account.Magic.Connector {
    public struct Telemetry: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector {
    public var telemetry: Cloudflare.Path.Account.Magic.Connector.Telemetry { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public var events: Cloudflare.Path.Account.Magic.Connector.Telemetry.Events { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Events {
    public func get(from: Int64, to: Int64, limit: Int64? = nil, cursor: String? = nil, k: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerEventsListSuccess {
        try await self.contract.accounts.magic.connectors.telemetry.events.get(
            accountId: self.accountId,
            connectorId: self.connectorId,
            CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Request.GetAccountIdConnectorIdQuery(from: from, to: to, limit: limit, cursor: cursor, k: k)
        )
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Events {
    public struct Latest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Events {
    public var latest: Cloudflare.Path.Account.Magic.Connector.Telemetry.Events.Latest { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Events.Latest {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerEventsLatestGetSuccess {
        try await self.contract.accounts.magic.connectors.telemetry.events.latest.get(accountId: self.accountId, connectorId: self.connectorId)
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public struct Snapshots: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public var snapshots: Cloudflare.Path.Account.Magic.Connector.Telemetry.Snapshots { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Snapshots {
    public func get(from: Int64, to: Int64, limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerSnapshotsListSuccess {
        try await self.contract.accounts.magic.connectors.telemetry.snapshots.get(
            accountId: self.accountId,
            connectorId: self.connectorId,
            CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Request.GetAccountIdConnectorIdQuery(from: from, to: to, limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Snapshots {
    public struct Latest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Snapshots {
    public var latest: Cloudflare.Path.Account.Magic.Connector.Telemetry.Snapshots.Latest { .init(contract: contract, accountId: accountId, connectorId: connectorId) }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Snapshots.Latest {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerSnapshotsLatestGetSuccess {
        try await self.contract.accounts.magic.connectors.telemetry.snapshots.latest.get(accountId: self.accountId, connectorId: self.connectorId)
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public struct Event: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
        package let event: String
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public func event(_ event: String) -> Cloudflare.Path.Account.Magic.Connector.Telemetry.Event { .init(contract: contract, accountId: accountId, connectorId: connectorId, event: event) }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.Event {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerEventsGetSuccess {
        try await self.contract.accounts.magic.connectors.telemetry.events.get(accountId: self.accountId, connectorId: self.connectorId, event: self.event)
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public struct SnapshotT: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let connectorId: String
        package let snapshotT: Double
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry {
    public func snapshotT(_ snapshotT: Double) -> Cloudflare.Path.Account.Magic.Connector.Telemetry.SnapshotT {
        .init(contract: contract, accountId: accountId, connectorId: connectorId, snapshotT: snapshotT)
    }
}

extension Cloudflare.Path.Account.Magic.Connector.Telemetry.SnapshotT {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerSnapshotsGetSuccess {
        try await self.contract.accounts.magic.connectors.telemetry.snapshots.get(accountId: self.accountId, connectorId: self.connectorId, snapshotT: self.snapshotT)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct GreTunnel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let greTunnelId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func greTunnel(_ greTunnelId: String) -> Cloudflare.Path.Account.Magic.GreTunnel { .init(contract: contract, accountId: accountId, greTunnelId: greTunnelId) }
}

extension Cloudflare.Path.Account.Magic.GreTunnel {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelSingleResponse {
        try await self.contract.accounts.magic.greTunnels.get(
            accountId: self.accountId,
            greTunnelId: self.greTunnelId,
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdGreTunnelIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func replace(
        cloudflareGreEndpoint: String,
        customerGreEndpoint: String,
        interfaceAddress: String,
        name: String,
        automaticReturnRouting: Bool? = nil,
        description: String? = nil,
        healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
        interfaceAddress6: String? = nil,
        mtu: Int64? = nil,
        ttl: Int64? = nil,
        xMagicNewHcTarget: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelModifiedResponse {
        try await self.contract.accounts.magic.greTunnels.replace(
            accountId: self.accountId,
            greTunnelId: self.greTunnelId,
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget),
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelId(
                cloudflareGreEndpoint: cloudflareGreEndpoint,
                customerGreEndpoint: customerGreEndpoint,
                interfaceAddress: interfaceAddress,
                name: name,
                automaticReturnRouting: automaticReturnRouting,
                description: description,
                healthCheck: healthCheck,
                interfaceAddress6: interfaceAddress6,
                mtu: mtu,
                ttl: ttl
            )
        )
    }

    public func delete(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelDeletedResponse {
        try await self.contract.accounts.magic.greTunnels.delete(
            accountId: self.accountId,
            greTunnelId: self.greTunnelId,
            CloudflareContracts7.Accounts.Magic.GreTunnels.Request.DeleteHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct IpsecTunnel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ipsecTunnelId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func ipsecTunnel(_ ipsecTunnelId: String) -> Cloudflare.Path.Account.Magic.IpsecTunnel { .init(contract: contract, accountId: accountId, ipsecTunnelId: ipsecTunnelId) }
}

extension Cloudflare.Path.Account.Magic.IpsecTunnel {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelSingleResponse {
        try await self.contract.accounts.magic.ipsecTunnels.get(
            accountId: self.accountId,
            ipsecTunnelId: self.ipsecTunnelId,
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdIpsecTunnelIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func replace(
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
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelModifiedResponse {
        try await self.contract.accounts.magic.ipsecTunnels.replace(
            accountId: self.accountId,
            ipsecTunnelId: self.ipsecTunnelId,
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelIdHeaders(xMagicNewHcTarget: xMagicNewHcTarget),
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelId(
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

    public func delete(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelDeletedResponse {
        try await self.contract.accounts.magic.ipsecTunnels.delete(
            accountId: self.accountId,
            ipsecTunnelId: self.ipsecTunnelId,
            CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.DeleteHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func pskGenerate() async throws(Cloudflare.Failure) -> Cloudflare.MagicPskGenerationResponse {
        try await self.contract.accounts.magic.ipsecTunnels.pskGenerate(accountId: self.accountId, ipsecTunnelId: self.ipsecTunnelId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct RedundancyGroup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let redundancyGroupId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func redundancyGroup(_ redundancyGroupId: String) -> Cloudflare.Path.Account.Magic.RedundancyGroup { .init(contract: contract, accountId: accountId, redundancyGroupId: redundancyGroupId) }
}

extension Cloudflare.Path.Account.Magic.RedundancyGroup {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupWithMembersResponse {
        try await self.contract.accounts.magic.redundancyGroups.get(accountId: self.accountId, redundancyGroupId: self.redundancyGroupId)
    }

    public func replace(
        name: String,
        description: String? = nil,
        members: [Cloudflare.MagicRedundancyMemberRequest]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupSingleResponse {
        try await self.contract.accounts.magic.redundancyGroups.replace(
            accountId: self.accountId,
            redundancyGroupId: self.redundancyGroupId,
            CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request.Replace(name: name, description: description, members: members)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicDeleteRedundancyGroupResponse {
        try await self.contract.accounts.magic.redundancyGroups.delete(accountId: self.accountId, redundancyGroupId: self.redundancyGroupId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Route: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let routeId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func route(_ routeId: String) -> Cloudflare.Path.Account.Magic.Route { .init(contract: contract, accountId: accountId, routeId: routeId) }
}

extension Cloudflare.Path.Account.Magic.Route {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicRouteSingleResponse { try await self.contract.accounts.magic.routes.get(accountId: self.accountId, routeId: self.routeId) }

    public func replace(
        nexthop: String,
        prefix: String,
        priority: Int64,
        description: String? = nil,
        scope: Cloudflare.MagicScope? = nil,
        weight: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicRouteModifiedResponse {
        try await self.contract.accounts.magic.routes.replace(
            accountId: self.accountId,
            routeId: self.routeId,
            CloudflareContracts8.Accounts.Magic.Routes.Request.ReplaceAccountIdRouteId(nexthop: nexthop, prefix: prefix, priority: priority, description: description, scope: scope, weight: weight)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicRouteDeletedResponse {
        try await self.contract.accounts.magic.routes.delete(accountId: self.accountId, routeId: self.routeId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Site: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public func site(_ siteId: String) -> Cloudflare.Path.Account.Magic.Site { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Magic.Site {
    public func get(xMagicNewHcTarget: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteSingleResponse {
        try await self.contract.accounts.magic.sites.get(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.Request.GetHeaders(xMagicNewHcTarget: xMagicNewHcTarget)
        )
    }

    public func replace(
        connectorId: String? = nil,
        description: String? = nil,
        haMode: Bool? = nil,
        location: Cloudflare.MagicSiteLocation? = nil,
        name: String? = nil,
        secondaryConnectorId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteModifiedResponse {
        try await self.contract.accounts.magic.sites.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.Request.Replace(
                connectorId: connectorId,
                description: description,
                haMode: haMode,
                location: location,
                name: name,
                secondaryConnectorId: secondaryConnectorId
            )
        )
    }

    public func update(
        connectorId: String? = nil,
        description: String? = nil,
        haMode: Bool? = nil,
        location: Cloudflare.MagicSiteLocation? = nil,
        name: String? = nil,
        secondaryConnectorId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteModifiedResponse {
        try await self.contract.accounts.magic.sites.update(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.Request.Update(
                connectorId: connectorId,
                description: description,
                haMode: haMode,
                location: location,
                name: name,
                secondaryConnectorId: secondaryConnectorId
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteDeletedResponse {
        try await self.contract.accounts.magic.sites.delete(accountId: self.accountId, siteId: self.siteId)
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct Acls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public var acls: Cloudflare.Path.Account.Magic.Site.Acls { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Magic.Site.Acls {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicAclsCollectionResponse {
        try await self.contract.accounts.magic.sites.acls.list(accountId: self.accountId, siteId: self.siteId)
    }

    public func create(
        lan1: Cloudflare.MagicLanAclConfiguration,
        lan2: Cloudflare.MagicLanAclConfiguration,
        name: String,
        description: String? = nil,
        forwardLocally: Bool? = nil,
        protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create.Protocols]? = nil,
        unidirectional: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclSingleResponse {
        try await self.contract.accounts.magic.sites.acls.create(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create(
                lan1: lan1,
                lan2: lan2,
                name: name,
                description: description,
                forwardLocally: forwardLocally,
                protocols: protocols,
                unidirectional: unidirectional
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct AppConfigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public var appConfigs: Cloudflare.Path.Account.Magic.Site.AppConfigs { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Magic.Site.AppConfigs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigsCollectionResponse {
        try await self.contract.accounts.magic.sites.appConfigs.list(accountId: self.accountId, siteId: self.siteId)
    }

    public func create(
        breakout: Bool? = nil,
        preferredWans: [String]? = nil,
        priority: Int64? = nil,
        accountAppId: String? = nil,
        managedAppId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse {
        try await self.contract.accounts.magic.sites.appConfigs.create(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Create(
                breakout: breakout,
                preferredWans: preferredWans,
                priority: priority,
                accountAppId: accountAppId,
                managedAppId: managedAppId
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct Lans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public var lans: Cloudflare.Path.Account.Magic.Site.Lans { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Magic.Site.Lans {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicLansCollectionResponse {
        try await self.contract.accounts.magic.sites.lans.list(accountId: self.accountId, siteId: self.siteId)
    }

    public func create(
        bondId: Int64? = nil,
        haLink: Bool? = nil,
        isBreakout: Bool? = nil,
        isPrioritized: Bool? = nil,
        name: String? = nil,
        nat: Cloudflare.MagicNat? = nil,
        physport: Int64? = nil,
        remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
        routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
        staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
        vlanTag: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicLansCollectionResponse {
        try await self.contract.accounts.magic.sites.lans.create(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Create(
                bondId: bondId,
                haLink: haLink,
                isBreakout: isBreakout,
                isPrioritized: isPrioritized,
                name: name,
                nat: nat,
                physport: physport,
                remoteSubnets: remoteSubnets,
                routedSubnets: routedSubnets,
                staticAddressing: staticAddressing,
                vlanTag: vlanTag
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct NetflowConfig: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public var netflowConfig: Cloudflare.Path.Account.Magic.Site.NetflowConfig { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Magic.Site.NetflowConfig {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse {
        try await self.contract.accounts.magic.sites.netflowConfig.get(accountId: self.accountId, siteId: self.siteId)
    }

    public func create(
        activeTimeout: Int64? = nil,
        collectorIp: String? = nil,
        collectorPort: Int64? = nil,
        inactiveTimeout: Int64? = nil,
        samplingRate: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse {
        try await self.contract.accounts.magic.sites.netflowConfig.create(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Create(
                activeTimeout: activeTimeout,
                collectorIp: collectorIp,
                collectorPort: collectorPort,
                inactiveTimeout: inactiveTimeout,
                samplingRate: samplingRate
            )
        )
    }

    public func replace(
        activeTimeout: Int64? = nil,
        collectorIp: String? = nil,
        collectorPort: Int64? = nil,
        inactiveTimeout: Int64? = nil,
        samplingRate: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse {
        try await self.contract.accounts.magic.sites.netflowConfig.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Replace(
                activeTimeout: activeTimeout,
                collectorIp: collectorIp,
                collectorPort: collectorPort,
                inactiveTimeout: inactiveTimeout,
                samplingRate: samplingRate
            )
        )
    }

    public func update(
        activeTimeout: Int64? = nil,
        collectorIp: String? = nil,
        collectorPort: Int64? = nil,
        inactiveTimeout: Int64? = nil,
        samplingRate: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse {
        try await self.contract.accounts.magic.sites.netflowConfig.update(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Update(
                activeTimeout: activeTimeout,
                collectorIp: collectorIp,
                collectorPort: collectorPort,
                inactiveTimeout: inactiveTimeout,
                samplingRate: samplingRate
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse {
        try await self.contract.accounts.magic.sites.netflowConfig.delete(accountId: self.accountId, siteId: self.siteId)
    }
}
