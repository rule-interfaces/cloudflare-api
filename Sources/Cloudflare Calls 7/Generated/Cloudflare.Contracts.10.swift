public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_28
public import Cloudflare_Contracts_29
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var tags: Cloudflare.Path.Account.Tags { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tags {
    public func get(
        resourceId: String,
        resourceType: CloudflareContracts28.Accounts.Tags.Request.GetQuery.ResourceType,
        workerId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
        try await self.contract.accounts.tags.get(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Tags.Request.GetQuery(resourceId: resourceId, resourceType: resourceType, workerId: workerId)
        ).body
    }

    public func replace(
        _ headers: CloudflareContracts28.Accounts.Tags.Request.ReplaceHeaders,
        _ request: Cloudflare.ResourceTaggingSetTagsRequestAccountLevel
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
        try await self.contract.accounts.tags.replace(accountId: self.accountId, headers, request).body
    }

    public func delete(
        resourceId: String,
        resourceType: CloudflareContracts28.Accounts.Tags.Request.DeleteQuery.ResourceType,
        workerId: String? = nil,
        ifMatch: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.tags.delete(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Tags.Request.DeleteQuery(resourceId: resourceId, resourceType: resourceType, workerId: workerId),
            CloudflareContracts28.Accounts.Tags.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply(
        resourceId: String,
        resourceType: CloudflareContracts28.Accounts.Tags.Request.GetQuery.ResourceType,
        workerId: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts28.Accounts.Tags.Reply.GetHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle> {
        try await self.contract.accounts.tags.get(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Tags.Request.GetQuery(resourceId: resourceId, resourceType: resourceType, workerId: workerId)
        )
    }

    public func replaceReply(
        _ headers: CloudflareContracts28.Accounts.Tags.Request.ReplaceHeaders,
        _ request: Cloudflare.ResourceTaggingSetTagsRequestAccountLevel
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts28.Accounts.Tags.Reply.ReplaceHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle> {
        try await self.contract.accounts.tags.replace(accountId: self.accountId, headers, request)
    }
}

extension Cloudflare.Path.Account.Tags {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tags {
    public var keys: Cloudflare.Path.Account.Tags.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tags.Keys {
    public func list(cursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagKeysResponseCollection {
        try await self.contract.accounts.tags.keys.list(accountId: self.accountId, CloudflareContracts28.Accounts.Tags.Keys.Request.ListQuery(cursor: cursor))
    }
}

extension Cloudflare.Path.Account.Tags {
    public struct Resources: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tags {
    public var resources: Cloudflare.Path.Account.Tags.Resources { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tags.Resources {
    public func list(
        includeNavigation: Bool? = nil,
        type: [CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery.TypeValue]? = nil,
        name: String? = nil,
        id: [String]? = nil,
        caseInsensitive: Bool? = nil,
        tag: [String]? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseCollection {
        try await self.contract.accounts.tags.resources.list(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Tags.Resources.Request.ListQuery(
                includeNavigation: includeNavigation,
                type: type,
                name: name,
                id: id,
                caseInsensitive: caseInsensitive,
                tag: tag,
                cursor: cursor
            )
        )
    }
}

extension Cloudflare.Path.Account.Tags {
    public struct Suggestions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tags {
    public var suggestions: Cloudflare.Path.Account.Tags.Suggestions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tags.Suggestions {
    public func list(
        kind: CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery.Kind,
        q: String,
        key: String? = nil,
        perPage: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagSuggestionsResponseCollection {
        try await self.contract.accounts.tags.suggestions.list(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Tags.Suggestions.Request.ListQuery(kind: kind, q: q, key: key, perPage: perPage, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Tags {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tags {
    public var summary: Cloudflare.Path.Account.Tags.Summary { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tags.Summary {
    public func list(cursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagKeySummaryResponseCollection {
        try await self.contract.accounts.tags.summary.list(accountId: self.accountId, CloudflareContracts28.Accounts.Tags.Summary.Request.ListQuery(cursor: cursor))
    }
}

extension Cloudflare.Path.Account.Tags {
    public struct Values: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tags {
    public var values: Cloudflare.Path.Account.Tags.Values { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tags {
    public struct TagKey: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tagKey: String
    }
}

extension Cloudflare.Path.Account.Tags {
    public func tagKey(_ tagKey: String) -> Cloudflare.Path.Account.Tags.TagKey { .init(contract: contract, accountId: accountId, tagKey: tagKey) }
}

extension Cloudflare.Path.Account.Tags.TagKey {
    public func list(
        type: CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery.TypeValue? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTagValuesResponseCollection {
        try await self.contract.accounts.tags.values.list(accountId: self.accountId, tagKey: self.tagKey, CloudflareContracts28.Accounts.Tags.Values.Request.ListQuery(type: type, cursor: cursor))
    }
}

extension Cloudflare.Path.Account {
    public struct Teamnet: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var teamnet: Cloudflare.Path.Account.Teamnet { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Teamnet {
    public struct Routes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public var routes: Cloudflare.Path.Account.Teamnet.Routes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public func list(
        comment: String? = nil,
        isDeleted: Bool? = nil,
        networkSubset: String? = nil,
        networkSuperset: String? = nil,
        existedAt: String? = nil,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        routeId: String? = nil,
        tunTypes: [CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery.TunTypes]? = nil,
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTeamnetResponseCollection {
        try await self.contract.accounts.teamnet.routes.list(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery(
                comment: comment,
                isDeleted: isDeleted,
                networkSubset: networkSubset,
                networkSuperset: networkSuperset,
                existedAt: existedAt,
                tunnelId: tunnelId,
                routeId: routeId,
                tunTypes: tunTypes,
                virtualNetworkId: virtualNetworkId,
                perPage: perPage,
                page: page
            )
        )
    }

    public func create(
        network: String,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        comment: String? = nil,
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Teamnet.Routes.Request.Create(network: network, tunnelId: tunnelId, comment: comment, virtualNetworkId: virtualNetworkId)
        )
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public struct Ip: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public var ip: Cloudflare.Path.Account.Teamnet.Routes.Ip { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public struct Network: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public var network: Cloudflare.Path.Account.Teamnet.Routes.Network { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public struct IpStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ip: String
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public func ip(_ ip: String) -> Cloudflare.Path.Account.Teamnet.Routes.IpStep { .init(contract: contract, accountId: accountId, ip: ip) }
}

extension Cloudflare.Path.Account.Teamnet.Routes.IpStep {
    public func get(
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        defaultVirtualNetworkFallback: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTeamnetResponseSingle {
        try await self.contract.accounts.teamnet.routes.ip.get(
            accountId: self.accountId,
            ip: self.ip,
            CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Request.GetQuery(virtualNetworkId: virtualNetworkId, defaultVirtualNetworkFallback: defaultVirtualNetworkFallback)
        )
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public struct IpNetworkEncoded: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ipNetworkEncoded: String
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes {
    public func ipNetworkEncoded(_ ipNetworkEncoded: String) -> Cloudflare.Path.Account.Teamnet.Routes.IpNetworkEncoded {
        .init(contract: contract, accountId: accountId, ipNetworkEncoded: ipNetworkEncoded)
    }
}

extension Cloudflare.Path.Account.Teamnet.Routes.IpNetworkEncoded {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        comment: String? = nil,
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.network.create(
            accountId: self.accountId,
            ipNetworkEncoded: self.ipNetworkEncoded,
            CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.Create(tunnelId: tunnelId, comment: comment, virtualNetworkId: virtualNetworkId)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.network.update(accountId: self.accountId, ipNetworkEncoded: self.ipNetworkEncoded)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        tunType: CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery.TunType? = nil,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.network.delete(
            accountId: self.accountId,
            ipNetworkEncoded: self.ipNetworkEncoded,
            CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery(virtualNetworkId: virtualNetworkId, tunType: tunType, tunnelId: tunnelId)
        )
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public struct VirtualNetworks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public var virtualNetworks: Cloudflare.Path.Account.Teamnet.VirtualNetworks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Teamnet.VirtualNetworks {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        isDefault: Bool? = nil,
        isDefaultNetwork: Bool? = nil,
        isDeleted: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseCollection {
        try await self.contract.accounts.teamnet.virtualNetworks.list(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.ListQuery(
                page: page,
                perPage: perPage,
                id: id,
                name: name,
                isDefault: isDefault,
                isDefaultNetwork: isDefaultNetwork,
                isDeleted: isDeleted
            )
        )
    }

    public func create(name: String, comment: String? = nil, isDefault: Bool? = nil, isDefaultNetwork: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle {
        try await self.contract.accounts.teamnet.virtualNetworks.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.Create(name: name, comment: comment, isDefault: isDefault, isDefaultNetwork: isDefaultNetwork)
        )
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public struct Route: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let routeId: String
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public func route(_ routeId: String) -> Cloudflare.Path.Account.Teamnet.Route { .init(contract: contract, accountId: accountId, routeId: routeId) }
}

extension Cloudflare.Path.Account.Teamnet.Route {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.get(accountId: self.accountId, routeId: self.routeId)
    }

    public func update(
        comment: String? = nil,
        network: String? = nil,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.update(
            accountId: self.accountId,
            routeId: self.routeId,
            CloudflareContracts29.Accounts.Teamnet.Routes.Request.Update(comment: comment, network: network, tunnelId: tunnelId, virtualNetworkId: virtualNetworkId)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle {
        try await self.contract.accounts.teamnet.routes.delete(accountId: self.accountId, routeId: self.routeId)
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public struct VirtualNetwork: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Teamnet {
    public func virtualNetwork(_ virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Teamnet.VirtualNetwork {
        .init(contract: contract, accountId: accountId, virtualNetworkId: virtualNetworkId)
    }
}

extension Cloudflare.Path.Account.Teamnet.VirtualNetwork {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle {
        try await self.contract.accounts.teamnet.virtualNetworks.get(accountId: self.accountId, virtualNetworkId: self.virtualNetworkId)
    }

    public func update(comment: String? = nil, isDefaultNetwork: Bool? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle {
        try await self.contract.accounts.teamnet.virtualNetworks.update(
            accountId: self.accountId,
            virtualNetworkId: self.virtualNetworkId,
            CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.Update(comment: comment, isDefaultNetwork: isDefaultNetwork, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle {
        try await self.contract.accounts.teamnet.virtualNetworks.delete(accountId: self.accountId, virtualNetworkId: self.virtualNetworkId)
    }
}

extension Cloudflare.Path.Account {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var tokens: Cloudflare.Path.Account.Tokens { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tokens {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts29.Accounts.Tokens.Request.ListQuery.Direction? = nil,
        includeExpired: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionTokensResponse {
        try await self.contract.accounts.tokens.list(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Tokens.Request.ListQuery(page: page, perPage: perPage, direction: direction, includeExpired: includeExpired)
        )
    }

    public func create(
        name: String,
        policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
        condition: Cloudflare.IamCondition? = nil,
        expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenCreateResponse {
        try await self.contract.accounts.tokens.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Tokens.Request.Create(name: name, policies: policies, condition: condition, expiresOn: expiresOn, notBefore: notBefore)
        )
    }
}

extension Cloudflare.Path.Account.Tokens {
    public struct PermissionGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tokens {
    public var permissionGroups: Cloudflare.Path.Account.Tokens.PermissionGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tokens.PermissionGroups {
    public func list(name: String? = nil, scope: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamPermissionsGroupResponseCollection {
        try await self.contract.accounts.tokens.permissionGroups.list(accountId: self.accountId, CloudflareContracts29.Accounts.Tokens.PermissionGroups.Request.ListQuery(name: name, scope: scope))
    }
}

extension Cloudflare.Path.Account.Tokens {
    public struct Verify: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Tokens {
    public var verify: Cloudflare.Path.Account.Tokens.Verify { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tokens.Verify {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamTokenVerifyResponseSingleSegment { try await self.contract.accounts.tokens.verify.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account {
    public struct Triggers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var triggers: Cloudflare.Path.Account.Triggers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account {
    public struct Tunnels: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var tunnels: Cloudflare.Path.Account.Tunnels { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Tunnels {
    public func list(
        name: String? = nil,
        isDeleted: Bool? = nil,
        existedAt: String? = nil,
        uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includePrefix: String? = nil,
        excludePrefix: String? = nil,
        tunTypes: [CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.TunTypes]? = nil,
        status: CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.Status? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseCollection {
        try await self.contract.accounts.tunnels.list(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Tunnels.Request.ListQuery(
                name: name,
                isDeleted: isDeleted,
                existedAt: existedAt,
                uuid: uuid,
                wasActiveAt: wasActiveAt,
                wasInactiveAt: wasInactiveAt,
                includePrefix: includePrefix,
                excludePrefix: excludePrefix,
                tunTypes: tunTypes,
                status: status,
                perPage: perPage,
                page: page
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Urlscanner: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var urlscanner: Cloudflare.Path.Account.Urlscanner { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner {
    public struct Response: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner {
    public var response: Cloudflare.Path.Account.Urlscanner.Response { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner {
    public struct Scan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner {
    public var scan: Cloudflare.Path.Account.Urlscanner.Scan { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.Scan {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        limit: Int64? = nil,
        nextCursor: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        url: String? = nil,
        hostname: String? = nil,
        path: String? = nil,
        ip: String? = nil,
        hash: String? = nil,
        pageUrl: String? = nil,
        pageHostname: String? = nil,
        pagePath: String? = nil,
        pageAsn: String? = nil,
        pageIp: String? = nil,
        accountScans: Bool? = nil,
        isMalicious: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery {
        try await self.contract.accounts.urlscanner.scan.get(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdQuery(
                scanId: scanId,
                limit: limit,
                nextCursor: nextCursor,
                dateStart: dateStart,
                dateEnd: dateEnd,
                url: url,
                hostname: hostname,
                path: path,
                ip: ip,
                hash: hash,
                pageUrl: pageUrl,
                pageHostname: pageHostname,
                pagePath: pagePath,
                pageAsn: pageAsn,
                pageIp: pageIp,
                accountScans: accountScans,
                isMalicious: isMalicious
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        url: String,
        country: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Country? = nil,
        customHeaders: [String: String]? = nil,
        screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.ScreenshotsResolutions]? = nil,
        visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Visibility? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create {
        try await self.contract.accounts.urlscanner.scan.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create(
                url: url,
                country: country,
                customHeaders: customHeaders,
                screenshotsResolutions: screenshotsResolutions,
                visibility: visibility
            )
        )
    }
}
