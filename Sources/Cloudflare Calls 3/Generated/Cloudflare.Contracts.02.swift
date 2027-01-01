public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_12
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.AiSearch.Instance {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public var jobs: Cloudflare.Path.Account.AiSearch.Instance.Jobs { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Jobs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobsReply {
        try await self.contract.accounts.aiSearch.instances.jobs.list(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply {
        try await self.contract.accounts.aiSearch.instances.jobs.create(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Request.Create(description: description)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public struct Stats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public var stats: Cloudflare.Path.Account.AiSearch.Instance.Stats { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Stats {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchStatsReply { try await self.contract.accounts.aiSearch.instances.stats.get(accountId: self.accountId, id: self.id) }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance {
    public func job(_ jobId: String) -> Cloudflare.Path.Account.AiSearch.Instance.Job { .init(contract: contract, accountId: accountId, id: id, jobId: jobId) }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Job {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply {
        try await self.contract.accounts.aiSearch.instances.jobs.get(accountId: self.accountId, id: self.id, jobId: self.jobId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply {
        try await self.contract.accounts.aiSearch.instances.jobs.update(
            accountId: self.accountId,
            id: self.id,
            jobId: self.jobId,
            CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Request.Update()
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Job {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Job {
    public var logs: Cloudflare.Path.Account.AiSearch.Instance.Job.Logs { .init(contract: contract, accountId: accountId, id: id, jobId: jobId) }
}

extension Cloudflare.Path.Account.AiSearch.Instance.Job.Logs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobLogsReply {
        try await self.contract.accounts.aiSearch.instances.jobs.logs.list(
            accountId: self.accountId,
            id: self.id,
            jobId: self.jobId,
            CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Logs.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public func namespace(_ namespace: String) -> Cloudflare.Path.Account.AiSearch.Namespace { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateNamespaceReply {
        try await self.contract.accounts.aiSearch.namespaces.get(accountId: self.accountId, namespace: self.namespace)
    }

    public func replace(
        description: String? = nil,
        publicEndpointParams: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace.PublicEndpointParams? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateNamespaceReply {
        try await self.contract.accounts.aiSearch.namespaces.replace(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace(description: description, publicEndpointParams: publicEndpointParams)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchMoveInstanceReply {
        try await self.contract.accounts.aiSearch.namespaces.delete(accountId: self.accountId, namespace: self.namespace)
    }

    public func search(
        aiSearchOptions: Cloudflare.AiSearchOptions2,
        messages: [Cloudflare.Messages]? = nil,
        query: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search {
        try await self.contract.accounts.aiSearch.namespaces.search(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Search(aiSearchOptions: aiSearchOptions, messages: messages, query: query)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public struct Instances: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public var instances: Cloudflare.Path.Account.AiSearch.Namespace.Instances { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instances {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        hostname: String? = nil,
        orderByDirection: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery.OrderByDirection? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchListInstancesReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.list(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.ListQuery(page: page, perPage: perPage, search: search, hostname: hostname, orderByDirection: orderByDirection)
        )
    }

    public func create(
        id: String,
        aiGatewayId: String? = nil,
        aiSearchModel: String? = nil,
        cache: Bool? = nil,
        cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheThreshold? = nil,
        cacheTtl: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.CacheTtl? = nil,
        chunk: Bool? = nil,
        chunkOverlap: Int64? = nil,
        chunkSize: Int64? = nil,
        customMetadata: [Cloudflare.CustomMetadata]? = nil,
        embeddingModel: String? = nil,
        fusionMethod: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.FusionMethod? = nil,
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
        syncInterval: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.SyncInterval? = nil,
        tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.create(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Create(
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

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public struct Chat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public var chat: Cloudflare.Path.Account.AiSearch.Namespace.Chat { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Chat {
    public struct Completions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Chat {
    public var completions: Cloudflare.Path.Account.AiSearch.Namespace.Chat.Completions { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Chat.Completions {
    public func create(
        aiSearchOptions: Cloudflare.AiSearchOptions2,
        messages: [Cloudflare.Messages],
        model: String? = nil,
        stream: Bool? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Reply.Create {
        try await self.contract.accounts.aiSearch.namespaces.chat.completions.create(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Request.Create(
                aiSearchOptions: aiSearchOptions,
                messages: messages,
                model: model,
                stream: stream,
                additional: additional
            )
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public struct Instance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace {
    public func instance(_ id: String) -> Cloudflare.Path.Account.AiSearch.Namespace.Instance { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.get(accountId: self.accountId, namespace: self.namespace, id: self.id)
    }

    public func replace(
        aiGatewayId: String? = nil,
        aiSearchModel: String? = nil,
        cache: Bool? = nil,
        cacheThreshold: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheThreshold? = nil,
        cacheTtl: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.CacheTtl? = nil,
        chunk: Bool? = nil,
        chunkOverlap: Int64? = nil,
        chunkSize: Int64? = nil,
        customMetadata: [Cloudflare.CustomMetadata]? = nil,
        embeddingModel: String? = nil,
        fusionMethod: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.FusionMethod? = nil,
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
        syncInterval: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace.SyncInterval? = nil,
        systemPromptAiSearch: String? = nil,
        systemPromptIndexSummarization: String? = nil,
        systemPromptRewriteQuery: String? = nil,
        tokenId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.replace(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Replace(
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

    public func update(newNamespace: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchMoveInstanceReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.update(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Update(newNamespace: newNamespace)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateInstanceReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.delete(accountId: self.accountId, namespace: self.namespace, id: self.id)
    }

    public func purgeCache() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayLogsReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.purgeCache(accountId: self.accountId, namespace: self.namespace, id: self.id)
    }

    public func search(
        aiSearchOptions: Cloudflare.AiSearchOptions? = nil,
        messages: [Cloudflare.Messages]? = nil,
        query: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceSearchReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.search(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Request.Search(aiSearchOptions: aiSearchOptions, messages: messages, query: query)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public struct Chat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public var chat: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Chat { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Chat {
    public struct Completions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Chat {
    public var completions: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Chat.Completions { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Chat.Completions {
    public func create(
        messages: [Cloudflare.Messages],
        aiSearchOptions: Cloudflare.AiSearchOptions? = nil,
        model: String? = nil,
        stream: Bool? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceChatCompletionReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.chat.completions.create(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Request.Create(
                messages: messages,
                aiSearchOptions: aiSearchOptions,
                model: model,
                stream: stream,
                additional: additional
            )
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public struct Items: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public var items: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Items { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Items {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        sortBy: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.SortBy? = nil,
        status: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery.Status? = nil,
        source: String? = nil,
        metadataFilter: String? = nil,
        itemId: String? = nil,
        key: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.List {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.list(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                sortBy: sortBy,
                status: status,
                source: source,
                metadataFilter: metadataFilter,
                itemId: itemId,
                key: key
            )
        )
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        metadata: String? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Create {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.create(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Create(file: file, metadata: metadata, waitForCompletion: waitForCompletion)
        )
    }

    public func replace(key: String, waitForCompletion: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.replace(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Replace(key: key, waitForCompletion: waitForCompletion)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public var jobs: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Jobs { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Jobs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobsReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.jobs.list(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.jobs.create(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Create(description: description)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public struct Stats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public var stats: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Stats { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Stats {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchStatsReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.stats.get(accountId: self.accountId, namespace: self.namespace, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
        package let itemId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public func item(_ itemId: String) -> Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item { .init(contract: contract, accountId: accountId, namespace: namespace, id: id, itemId: itemId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.get(accountId: self.accountId, namespace: self.namespace, id: self.id, itemId: self.itemId)
    }

    public func update(waitForCompletion: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchNamespaceInstanceCreateOrUpdateItemReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.update(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            itemId: self.itemId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Request.Update(waitForCompletion: waitForCompletion)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Reply.Delete {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.delete(accountId: self.accountId, namespace: self.namespace, id: self.id, itemId: self.itemId)
    }
}
