public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_20
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Gateway {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let listId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func list(_ listId: String) -> Cloudflare.Path.Account.Gateway.List { .init(contract: contract, accountId: accountId, listId: listId) }
}

extension Cloudflare.Path.Account.Gateway.List {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListSingleResponse {
        try await self.contract.accounts.gateway.lists.get(accountId: self.accountId, listId: self.listId)
    }

    public func replace(
        name: String,
        description: String? = nil,
        items: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace.Items]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListSingleResponse {
        try await self.contract.accounts.gateway.lists.replace(
            accountId: self.accountId,
            listId: self.listId,
            CloudflareContracts20.Accounts.Gateway.Lists.Request.Replace(name: name, description: description, items: items)
        )
    }

    public func update(
        append: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Update.Append]? = nil,
        remove: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListSingleResponse {
        try await self.contract.accounts.gateway.lists.update(
            accountId: self.accountId,
            listId: self.listId,
            CloudflareContracts20.Accounts.Gateway.Lists.Request.Update(append: append, remove: remove)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse {
        try await self.contract.accounts.gateway.lists.delete(accountId: self.accountId, listId: self.listId)
    }
}

extension Cloudflare.Path.Account.Gateway.List {
    public struct Items: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let listId: String
    }
}

extension Cloudflare.Path.Account.Gateway.List {
    public var items: Cloudflare.Path.Account.Gateway.List.Items { .init(contract: contract, accountId: accountId, listId: listId) }
}

extension Cloudflare.Path.Account.Gateway.List.Items {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayListItemResponseCollection {
        try await self.contract.accounts.gateway.lists.items.list(
            accountId: self.accountId,
            listId: self.listId,
            CloudflareContracts20.Accounts.Gateway.Lists.Items.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Location: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let locationId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func location(_ locationId: String) -> Cloudflare.Path.Account.Gateway.Location { .init(contract: contract, accountId: accountId, locationId: locationId) }
}

extension Cloudflare.Path.Account.Gateway.Location {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse3 {
        try await self.contract.accounts.gateway.locations.get(accountId: self.accountId, locationId: self.locationId)
    }

    public func replace(
        name: String,
        clientDefault: Bool? = nil,
        dns64Enabled: Bool? = nil,
        dnsDestinationIpsId: String? = nil,
        ecsSupport: Bool? = nil,
        endpoints: Cloudflare.ZeroTrustGatewayEndpoints? = nil,
        maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl? = nil,
        networks: [Cloudflare.ZeroTrustGatewayIpv4Network]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse3 {
        try await self.contract.accounts.gateway.locations.replace(
            accountId: self.accountId,
            locationId: self.locationId,
            CloudflareContracts20.Accounts.Gateway.Locations.Request.Replace(
                name: name,
                clientDefault: clientDefault,
                dns64Enabled: dns64Enabled,
                dnsDestinationIpsId: dnsDestinationIpsId,
                ecsSupport: ecsSupport,
                endpoints: endpoints,
                maxTtl: maxTtl,
                networks: networks
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse {
        try await self.contract.accounts.gateway.locations.delete(accountId: self.accountId, locationId: self.locationId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Operation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let operationId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func operation(_ operationId: String) -> Cloudflare.Path.Account.Gateway.Operation { .init(contract: contract, accountId: accountId, operationId: operationId) }
}

extension Cloudflare.Path.Account.Gateway.Operation {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse2 {
        try await self.contract.accounts.gateway.operations.get(accountId: self.accountId, operationId: self.operationId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Pacfile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let pacfileId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func pacfile(_ pacfileId: String) -> Cloudflare.Path.Account.Gateway.Pacfile { .init(contract: contract, accountId: accountId, pacfileId: pacfileId) }
}

extension Cloudflare.Path.Account.Gateway.Pacfile {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse7 {
        try await self.contract.accounts.gateway.pacfiles.get(accountId: self.accountId, pacfileId: self.pacfileId)
    }

    public func replace(contents: String, description: String, name: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse7 {
        try await self.contract.accounts.gateway.pacfiles.replace(
            accountId: self.accountId,
            pacfileId: self.pacfileId,
            CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.Replace(contents: contents, description: description, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse {
        try await self.contract.accounts.gateway.pacfiles.delete(accountId: self.accountId, pacfileId: self.pacfileId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func profile(_ profileId: String) -> Cloudflare.Path.Account.Gateway.Profile { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Gateway.Profile {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse8 {
        try await self.contract.accounts.gateway.profiles.get(accountId: self.accountId, profileId: self.profileId)
    }

    public func replace(expression: String, name: String, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse8 {
        try await self.contract.accounts.gateway.profiles.replace(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts20.Accounts.Gateway.Profiles.Request.Replace(expression: expression, name: name, description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse {
        try await self.contract.accounts.gateway.profiles.delete(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Gateway.Profile {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: String
    }
}

extension Cloudflare.Path.Account.Gateway.Profile {
    public var references: Cloudflare.Path.Account.Gateway.Profile.References { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Gateway.Profile.References {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayReferencesResponse {
        try await self.contract.accounts.gateway.profiles.references.get(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct ProxyEndpoint: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let proxyEndpointId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func proxyEndpoint(_ proxyEndpointId: String) -> Cloudflare.Path.Account.Gateway.ProxyEndpoint { .init(contract: contract, accountId: accountId, proxyEndpointId: proxyEndpointId) }
}

extension Cloudflare.Path.Account.Gateway.ProxyEndpoint {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse5 {
        try await self.contract.accounts.gateway.proxyEndpoints.get(accountId: self.accountId, proxyEndpointId: self.proxyEndpointId)
    }

    public func update(ips: [String]? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse5 {
        try await self.contract.accounts.gateway.proxyEndpoints.update(
            accountId: self.accountId,
            proxyEndpointId: self.proxyEndpointId,
            CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Update(ips: ips, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse {
        try await self.contract.accounts.gateway.proxyEndpoints.delete(accountId: self.accountId, proxyEndpointId: self.proxyEndpointId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func rule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Gateway.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Gateway.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4 {
        try await self.contract.accounts.gateway.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func replace(
        action: CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Action,
        name: String,
        description: String? = nil,
        devicePosture: String? = nil,
        enabled: Bool? = nil,
        expiration: Cloudflare.ZeroTrustGatewayExpiration? = nil,
        filters: [CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace.Filters]? = nil,
        identity: String? = nil,
        precedence: Int64? = nil,
        ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings? = nil,
        schedule: Cloudflare.ZeroTrustGatewaySchedule? = nil,
        traffic: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4 {
        try await self.contract.accounts.gateway.rules.replace(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts20.Accounts.Gateway.Rules.Request.Replace(
                action: action,
                name: name,
                description: description,
                devicePosture: devicePosture,
                enabled: enabled,
                expiration: expiration,
                filters: filters,
                identity: identity,
                precedence: precedence,
                ruleSettings: ruleSettings,
                schedule: schedule,
                traffic: traffic
            )
        )
    }

    public func update(description: String? = nil, enabled: Bool? = nil, name: String? = nil, precedence: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4 {
        try await self.contract.accounts.gateway.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts20.Accounts.Gateway.Rules.Request.UpdateAccountIdRuleId(description: description, enabled: enabled, name: name, precedence: precedence)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse {
        try await self.contract.accounts.gateway.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func resetExpiration() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4 {
        try await self.contract.accounts.gateway.rules.resetExpiration(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account {
    public struct Hyperdrive: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var hyperdrive: Cloudflare.Path.Account.Hyperdrive { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public struct Configs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public var configs: Cloudflare.Path.Account.Hyperdrive.Configs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive.Configs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List {
        try await self.contract.accounts.hyperdrive.configs.list(accountId: self.accountId, CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(_ request: Cloudflare.HyperdriveHyperdriveConfigCreate) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create {
        try await self.contract.accounts.hyperdrive.configs.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public struct IntegrationsOperations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public var integrationsOperations: Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations {
    public struct PlanetScale: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations {
    public var planetScale: Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations.PlanetScale { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations.PlanetScale {
    public struct CreateDatabaseSignature: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations.PlanetScale {
    public var createDatabaseSignature: Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature {
    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create {
        try await self.contract.accounts.hyperdrive.integrationsOperations.planetScale.createDatabaseSignature.create(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public struct Mtls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public var mtls: Cloudflare.Path.Account.Hyperdrive.Mtls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive.Mtls {
    public struct Bind: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive.Mtls {
    public var bind: Cloudflare.Path.Account.Hyperdrive.Mtls.Bind { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Hyperdrive.Mtls.Bind {
    public func create(enabled: Bool, mtlsCertificateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create {
        try await self.contract.accounts.hyperdrive.mtls.bind.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Request.Create(enabled: enabled, mtlsCertificateId: mtlsCertificateId)
        )
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public struct Hyperdrive: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let hyperdriveId: String
    }
}

extension Cloudflare.Path.Account.Hyperdrive {
    public func hyperdrive(_ hyperdriveId: String) -> Cloudflare.Path.Account.Hyperdrive.Hyperdrive { .init(contract: contract, accountId: accountId, hyperdriveId: hyperdriveId) }
}

extension Cloudflare.Path.Account.Hyperdrive.Hyperdrive {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get {
        try await self.contract.accounts.hyperdrive.configs.get(accountId: self.accountId, hyperdriveId: self.hyperdriveId)
    }

    public func replace(
        id: String,
        name: String,
        origin: Cloudflare.HyperdriveHyperdriveOriginFull,
        caching: Cloudflare.HyperdriveHyperdriveCaching? = nil,
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
        originConnectionLimit: Int64? = nil,
        restartedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startupOptions: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace {
        try await self.contract.accounts.hyperdrive.configs.replace(
            accountId: self.accountId,
            hyperdriveId: self.hyperdriveId,
            CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Replace(
                id: id,
                name: name,
                origin: origin,
                caching: caching,
                createdOn: createdOn,
                modifiedOn: modifiedOn,
                mtls: mtls,
                originConnectionLimit: originConnectionLimit,
                restartedOn: restartedOn,
                startupOptions: startupOptions
            )
        )
    }

    public func update(
        caching: Cloudflare.HyperdriveHyperdriveCaching? = nil,
        mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
        name: String? = nil,
        origin: CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin? = nil,
        originConnectionLimit: Int64? = nil,
        startupOptions: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update {
        try await self.contract.accounts.hyperdrive.configs.update(
            accountId: self.accountId,
            hyperdriveId: self.hyperdriveId,
            CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update(
                caching: caching,
                mtls: mtls,
                name: name,
                origin: origin,
                originConnectionLimit: originConnectionLimit,
                startupOptions: startupOptions
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete {
        try await self.contract.accounts.hyperdrive.configs.delete(accountId: self.accountId, hyperdriveId: self.hyperdriveId)
    }

    public func restart() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart {
        try await self.contract.accounts.hyperdrive.configs.restart(accountId: self.accountId, hyperdriveId: self.hyperdriveId)
    }
}

extension Cloudflare.Path.Account {
    public struct Iam: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var iam: Cloudflare.Path.Account.Iam { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Iam {
    public struct PermissionGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Iam {
    public var permissionGroups: Cloudflare.Path.Account.Iam.PermissionGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Iam.PermissionGroups {
    public func list(
        id: String? = nil,
        name: String? = nil,
        label: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionPermissionGroupsResponse {
        try await self.contract.accounts.iam.permissionGroups.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Iam.PermissionGroups.Request.ListQuery(id: id, name: name, label: label, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Iam {
    public struct ResourceGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Iam {
    public var resourceGroups: Cloudflare.Path.Account.Iam.ResourceGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Iam.ResourceGroups {
    public func list(id: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List {
        try await self.contract.accounts.iam.resourceGroups.list(accountId: self.accountId, CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.ListQuery(id: id, name: name))
    }

    public func create(name: String, scope: Cloudflare.IamCreateScope) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create {
        try await self.contract.accounts.iam.resourceGroups.create(accountId: self.accountId, CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.Create(name: name, scope: scope))
    }
}

extension Cloudflare.Path.Account.Iam {
    public struct UserGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Iam {
    public var userGroups: Cloudflare.Path.Account.Iam.UserGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Iam.UserGroups {
    public func list(
        id: String? = nil,
        name: String? = nil,
        fuzzyName: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List {
        try await self.contract.accounts.iam.userGroups.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery(id: id, name: name, fuzzyName: fuzzyName, page: page, perPage: perPage, direction: direction)
        )
    }

    public func create(name: String, policies: [Cloudflare.IamUserGroupPolicyWriteBody]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create {
        try await self.contract.accounts.iam.userGroups.create(accountId: self.accountId, CloudflareContracts20.Accounts.Iam.UserGroups.Request.Create(name: name, policies: policies))
    }
}

extension Cloudflare.Path.Account.Iam {
    public struct PermissionGroup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let permissionGroupId: String
    }
}

extension Cloudflare.Path.Account.Iam {
    public func permissionGroup(_ permissionGroupId: String) -> Cloudflare.Path.Account.Iam.PermissionGroup { .init(contract: contract, accountId: accountId, permissionGroupId: permissionGroupId) }
}

extension Cloudflare.Path.Account.Iam.PermissionGroup {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSinglePermissionGroupsResponse {
        try await self.contract.accounts.iam.permissionGroups.get(accountId: self.accountId, permissionGroupId: self.permissionGroupId)
    }
}
