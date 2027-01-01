public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_11
public import Cloudflare_Contracts_12
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func policy(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Policy { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policies.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func update(
        action: Cloudflare.Action? = nil,
        actor: String? = nil,
        condition: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        resource: Cloudflare.Resource4? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policies.update(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.Update(action: action, actor: actor, condition: condition, enabled: enabled, name: name, resource: resource)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeletePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policies.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policy {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policy {
    public var usage: Cloudflare.Path.Account.AiGateway.Gateway.Policy.Usage { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policy.Usage {
    public func get(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get {
        try await self.contract.accounts.aiGateway.gateways.policies.usage.get(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Request.GetQuery(start: start, end: end)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct PolicyDraft: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func policyDraft(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.PolicyDraft { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.PolicyDraft {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func replace(
        action: Cloudflare.Action,
        actor: String,
        condition: String,
        enabled: Bool,
        name: String,
        resource: Cloudflare.Resource4
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.replace(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.Replace(action: action, actor: actor, condition: condition, enabled: enabled, name: name, resource: resource)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeletePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct ProviderConfig: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func providerConfig(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.ProviderConfig { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.ProviderConfig {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply {
        try await self.contract.accounts.aiGateway.gateways.providerConfigs.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func replace(
        awsRole: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole? = nil,
        secret: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply {
        try await self.contract.accounts.aiGateway.gateways.providerConfigs.replace(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace(awsRole: awsRole, secret: secret)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply {
        try await self.contract.accounts.aiGateway.gateways.providerConfigs.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func test() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test {
        try await self.contract.accounts.aiGateway.gateways.providerConfigs.test(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Test()
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Route: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func route(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Route { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPostGatewayDynamicRouteReply {
        try await self.contract.accounts.aiGateway.gateways.routes.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func update(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.Update {
        try await self.contract.accounts.aiGateway.gateways.routes.update(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.Update(name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayDynamicRouteReply {
        try await self.contract.accounts.aiGateway.gateways.routes.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public struct Deployments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public var deployments: Cloudflare.Path.Account.AiGateway.Gateway.Route.Deployments { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route.Deployments {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Reply.Get {
        try await self.contract.accounts.aiGateway.gateways.routes.deployments.get(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request.GetQuery(page: page, perPage: perPage)
        )
    }

    public func create(versionId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayDynamicRouteReply {
        try await self.contract.accounts.aiGateway.gateways.routes.deployments.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Request.Create(versionId: versionId)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public var versions: Cloudflare.Path.Account.AiGateway.Gateway.Route.Versions { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route.Versions {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdQuery {
        try await self.contract.accounts.aiGateway.gateways.routes.versions.get(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request.GetAccountIdGatewayIdIdQuery(page: page, perPage: perPage)
        )
    }

    public func create(elements: [Cloudflare.Elements2]) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayDynamicRouteReply {
        try await self.contract.accounts.aiGateway.gateways.routes.versions.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Request.Create(elements: elements)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public struct Version: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
        package let versionId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route {
    public func version(_ versionId: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Route.Version {
        .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id, versionId: versionId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Route.Version {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Reply.GetAccountIdGatewayIdIdVersionId {
        try await self.contract.accounts.aiGateway.gateways.routes.versions.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id, versionId: self.versionId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Provider: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let provider: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func provider(_ provider: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Provider { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, provider: provider) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Provider {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Reply.Get {
        try await self.contract.accounts.aiGateway.gateways.url.get(accountId: self.accountId, gatewayId: self.gatewayId, provider: self.provider)
    }
}

extension Cloudflare.Path.Account {
    public struct AiSearch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var aiSearch: Cloudflare.Path.Account.AiSearch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiSearch {
    public struct Instances: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public var instances: Cloudflare.Path.Account.AiSearch.Instances { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiSearch.Instances {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        hostname: String? = nil,
        namespace: String? = nil,
        orderByDirection: CloudflareContracts12.Accounts.AiSearch.Instances.Request.ListQuery.OrderByDirection? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchListInstancesReply {
        try await self.contract.accounts.aiSearch.instances.list(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.AiSearch.Instances.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                hostname: hostname,
                namespace: namespace,
                orderByDirection: orderByDirection
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        id: String,
        aiGatewayId: String? = nil,
        aiSearchModel: String? = nil,
        cache: Bool? = nil,
        cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Create.CacheThreshold? = nil,
        cacheTtl: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Create.CacheTtl? = nil,
        chunk: Bool? = nil,
        chunkOverlap: Int64? = nil,
        chunkSize: Int64? = nil,
        customMetadata: [Cloudflare.CustomMetadata]? = nil,
        embeddingModel: String? = nil,
        fusionMethod: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Create.FusionMethod? = nil,
        hybridSearchEnabled: Bool? = nil,
        indexMethod: Cloudflare.IndexMethod? = nil,
        indexingOptions: Cloudflare.IndexingOptions? = nil,
        maxNumResults: Int64? = nil,
        metadata: Cloudflare.Metadata3? = nil,
        publicEndpointParams: Cloudflare.PublicEndpointParams? = nil,
        reranking: Bool? = nil,
        rerankingModel: String? = nil,
        retrievalOptions: Cloudflare.RetrievalOptions? = nil,
        rewriteModel: String? = nil,
        rewriteQuery: Bool? = nil,
        scoreThreshold: Double? = nil,
        searchForAgents: Cloudflare.SearchForAgents? = nil,
        source: String? = nil,
        sourceParams: Cloudflare.SourceParams? = nil,
        syncInterval: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Create.SyncInterval? = nil,
        tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.instances.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.AiSearch.Instances.Request.Create(
                id: id,
                aiGatewayId: aiGatewayId,
                aiSearchModel: aiSearchModel,
                cache: cache,
                cacheThreshold: cacheThreshold,
                cacheTtl: cacheTtl,
                chunk: chunk,
                chunkOverlap: chunkOverlap,
                chunkSize: chunkSize,
                customMetadata: customMetadata,
                embeddingModel: embeddingModel,
                fusionMethod: fusionMethod,
                hybridSearchEnabled: hybridSearchEnabled,
                indexMethod: indexMethod,
                indexingOptions: indexingOptions,
                maxNumResults: maxNumResults,
                metadata: metadata,
                publicEndpointParams: publicEndpointParams,
                reranking: reranking,
                rerankingModel: rerankingModel,
                retrievalOptions: retrievalOptions,
                rewriteModel: rewriteModel,
                rewriteQuery: rewriteQuery,
                scoreThreshold: scoreThreshold,
                searchForAgents: searchForAgents,
                source: source,
                sourceParams: sourceParams,
                syncInterval: syncInterval,
                tokenId: tokenId,
                type: type
            )
        )
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public var namespaces: Cloudflare.Path.Account.AiSearch.Namespaces { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespaces {
    public func list(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List {
        try await self.contract.accounts.aiSearch.namespaces.list(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.ListQuery(page: page, perPage: perPage, search: search)
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        publicEndpointParams: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create.PublicEndpointParams? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateNamespaceReply {
        try await self.contract.accounts.aiSearch.namespaces.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create(name: name, description: description, publicEndpointParams: publicEndpointParams)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public var tokens: Cloudflare.Path.Account.AiSearch.Tokens { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiSearch.Tokens {
    public func list(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Tokens.Reply.List {
        try await self.contract.accounts.aiSearch.tokens.list(accountId: self.accountId, CloudflareContracts12.Accounts.AiSearch.Tokens.Request.ListQuery(page: page, perPage: perPage, search: search))
    }

    public func create(cfApiId: String, cfApiKey: String, name: String, legacy: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateTokensReply {
        try await self.contract.accounts.aiSearch.tokens.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Create(cfApiId: cfApiId, cfApiKey: cfApiKey, name: name, legacy: legacy)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public struct Instance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public func instance(_ id: String) -> Cloudflare.Path.Account.AiSearch.Instance { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply { try await self.contract.accounts.aiSearch.instances.get(accountId: self.accountId, id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        aiGatewayId: String? = nil,
        aiSearchModel: String? = nil,
        cache: Bool? = nil,
        cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Replace.CacheThreshold? = nil,
        cacheTtl: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Replace.CacheTtl? = nil,
        chunk: Bool? = nil,
        chunkOverlap: Int64? = nil,
        chunkSize: Int64? = nil,
        customMetadata: [Cloudflare.CustomMetadata]? = nil,
        embeddingModel: String? = nil,
        fusionMethod: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Replace.FusionMethod? = nil,
        indexMethod: Cloudflare.IndexMethod? = nil,
        indexingOptions: Cloudflare.IndexingOptions? = nil,
        maxNumResults: Int64? = nil,
        metadata: Cloudflare.Metadata3? = nil,
        paused: Bool? = nil,
        publicEndpointParams: Cloudflare.PublicEndpointParams? = nil,
        reranking: Bool? = nil,
        rerankingModel: String? = nil,
        retrievalOptions: Cloudflare.RetrievalOptions? = nil,
        rewriteModel: String? = nil,
        rewriteQuery: Bool? = nil,
        scoreThreshold: Double? = nil,
        searchForAgents: Cloudflare.SearchForAgents? = nil,
        source: String? = nil,
        sourceParams: Cloudflare.SourceParams2? = nil,
        summarization: Bool? = nil,
        summarizationModel: String? = nil,
        syncInterval: CloudflareContracts12.Accounts.AiSearch.Instances.Request.Replace.SyncInterval? = nil,
        systemPromptAiSearch: String? = nil,
        systemPromptIndexSummarization: String? = nil,
        systemPromptRewriteQuery: String? = nil,
        tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.instances.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Instances.Request.Replace(
                aiGatewayId: aiGatewayId,
                aiSearchModel: aiSearchModel,
                cache: cache,
                cacheThreshold: cacheThreshold,
                cacheTtl: cacheTtl,
                chunk: chunk,
                chunkOverlap: chunkOverlap,
                chunkSize: chunkSize,
                customMetadata: customMetadata,
                embeddingModel: embeddingModel,
                fusionMethod: fusionMethod,
                indexMethod: indexMethod,
                indexingOptions: indexingOptions,
                maxNumResults: maxNumResults,
                metadata: metadata,
                paused: paused,
                publicEndpointParams: publicEndpointParams,
                reranking: reranking,
                rerankingModel: rerankingModel,
                retrievalOptions: retrievalOptions,
                rewriteModel: rewriteModel,
                rewriteQuery: rewriteQuery,
                scoreThreshold: scoreThreshold,
                searchForAgents: searchForAgents,
                source: source,
                sourceParams: sourceParams,
                summarization: summarization,
                summarizationModel: summarizationModel,
                syncInterval: syncInterval,
                systemPromptAiSearch: systemPromptAiSearch,
                systemPromptIndexSummarization: systemPromptIndexSummarization,
                systemPromptRewriteQuery: systemPromptRewriteQuery,
                tokenId: tokenId
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.instances.delete(accountId: self.accountId, id: self.id)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func search(
        aiSearchOptions: Cloudflare.AiSearchOptions? = nil,
        messages: [Cloudflare.Messages]? = nil,
        query: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceSearchReply {
        try await self.contract.accounts.aiSearch.instances.search(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Instances.Request.Search(aiSearchOptions: aiSearchOptions, messages: messages, query: query)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public struct Chat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public var chat: Cloudflare.Path.Account.AiSearch.Instance.Chat { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Chat {
    public struct Completions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Chat {
    public var completions: Cloudflare.Path.Account.AiSearch.Instance.Chat.Completions { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Chat.Completions {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        messages: [Cloudflare.Messages],
        aiSearchOptions: Cloudflare.AiSearchOptions? = nil,
        model: String? = nil,
        stream: Bool? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceChatCompletionReply {
        try await self.contract.accounts.aiSearch.instances.chat.completions.create(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Instances.Chat.Completions.Request.Create(
                messages: messages,
                aiSearchOptions: aiSearchOptions,
                model: model,
                stream: stream,
                additional: additional
            )
        )
    }
}
