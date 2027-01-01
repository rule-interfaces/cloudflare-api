public import Async_Sequence
public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_12
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public struct Chunks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
        package let itemId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public var chunks: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item.Chunks { .init(contract: contract, accountId: accountId, namespace: namespace, id: id, itemId: itemId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item.Chunks {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Reply.List {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.chunks.list(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            itemId: self.itemId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.Request.ListQuery(limit: limit, offset: offset)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
        package let itemId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public var download: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item.Download { .init(contract: contract, accountId: accountId, namespace: namespace, id: id, itemId: itemId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item.Download {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.download.get(accountId: self.accountId, namespace: self.namespace, id: self.id, itemId: self.itemId)
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
        package let itemId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item {
    public var logs: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item.Logs { .init(contract: contract, accountId: accountId, namespace: namespace, id: id, itemId: itemId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Item.Logs {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Reply.List {
        try await self.contract.accounts.aiSearch.namespaces.instances.items.logs.list(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            itemId: self.itemId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.Request.ListQuery(limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance {
    public func job(_ jobId: String) -> Cloudflare.Path.Account.AiSearch.Namespace.Instance.Job { .init(contract: contract, accountId: accountId, namespace: namespace, id: id, jobId: jobId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Job {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.jobs.get(accountId: self.accountId, namespace: self.namespace, id: self.id, jobId: self.jobId)
    }

    public func update() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.jobs.update(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            jobId: self.jobId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update()
        )
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Job {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Job {
    public var logs: Cloudflare.Path.Account.AiSearch.Namespace.Instance.Job.Logs { .init(contract: contract, accountId: accountId, namespace: namespace, id: id, jobId: jobId) }
}

extension Cloudflare.Path.Account.AiSearch.Namespace.Instance.Job.Logs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobLogsReply {
        try await self.contract.accounts.aiSearch.namespaces.instances.jobs.logs.list(
            accountId: self.accountId,
            namespace: self.namespace,
            id: self.id,
            jobId: self.jobId,
            CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.AiSearch {
    public func token(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.AiSearch.Token { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiSearch.Token {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateTokensReply { try await self.contract.accounts.aiSearch.tokens.get(accountId: self.accountId, id: self.id) }

    public func replace(cfApiId: String, cfApiKey: String, name: String, legacy: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateTokensReply {
        try await self.contract.accounts.aiSearch.tokens.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts12.Accounts.AiSearch.Tokens.Request.Replace(cfApiId: cfApiId, cfApiKey: cfApiKey, name: name, legacy: legacy)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AiSearchMoveInstanceReply { try await self.contract.accounts.aiSearch.tokens.delete(accountId: self.accountId, id: self.id) }
}

extension Cloudflare.Path.Account {
    public struct Ai: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var ai: Cloudflare.Path.Account.Ai { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai {
    public struct Authors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var authors: Cloudflare.Path.Account.Ai.Authors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Authors {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Authors {
    public var search: Cloudflare.Path.Account.Ai.Authors.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Authors.Search {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Authors.Search.Reply.List {
        try await self.contract.accounts.ai.authors.search.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Finetunes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var finetunes: Cloudflare.Path.Account.Ai.Finetunes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Finetunes {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get { try await self.contract.accounts.ai.finetunes.get(accountId: self.accountId) }

    public func create(model: String, name: String, description: String? = nil, public: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Create {
        try await self.contract.accounts.ai.finetunes.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.Finetunes.Request.Create(model: model, name: name, description: description, public: `public`)
        )
    }
}

extension Cloudflare.Path.Account.Ai.Finetunes {
    public struct Public: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Finetunes {
    public var `public`: Cloudflare.Path.Account.Ai.Finetunes.Public { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Finetunes.Public {
    public func list(limit: Int64? = nil, offset: Int64? = nil, orderBy: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Public.Reply.List {
        try await self.contract.accounts.ai.finetunes.`public`.list(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.Finetunes.Public.Request.ListQuery(limit: limit, offset: offset, orderBy: orderBy)
        )
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Models: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var models: Cloudflare.Path.Account.Ai.Models { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Models {
    public func list(
        search: String? = nil,
        author: String? = nil,
        modality: String? = nil,
        task: String? = nil,
        providerId: String? = nil,
        tags: String? = nil,
        orderBy: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderBy? = nil,
        orderByDirection: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderByDirection? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        examples: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Reply.List {
        try await self.contract.accounts.ai.models.list(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery(
                search: search,
                author: author,
                modality: modality,
                task: task,
                providerId: providerId,
                tags: tags,
                orderBy: orderBy,
                orderByDirection: orderByDirection,
                page: page,
                perPage: perPage,
                examples: examples
            )
        )
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public struct Cf: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public var cf: Cloudflare.Path.Account.Ai.Models.Cf { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Models.Cf {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Ai.Models.Cf {
    public func callAsFunction(_ author: String, _ name: String) -> Cloudflare.Path.Account.Ai.Models.Cf.Item { .init(contract: contract, accountId: accountId, author: author, name: name) }
}

extension Cloudflare.Path.Account.Ai.Models.Cf.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get {
        try await self.contract.accounts.ai.models.cf.get(accountId: self.accountId, author: self.author, name: self.name)
    }
}

extension Cloudflare.Path.Account.Ai.Models.Cf.Item {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Ai.Models.Cf.Item {
    public var schema: Cloudflare.Path.Account.Ai.Models.Cf.Item.Schema { .init(contract: contract, accountId: accountId, author: author, name: name) }
}

extension Cloudflare.Path.Account.Ai.Models.Cf.Item.Schema {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get {
        try await self.contract.accounts.ai.models.cf.schema.get(accountId: self.accountId, author: self.author, name: self.name)
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public var schema: Cloudflare.Path.Account.Ai.Models.Schema { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Models.Schema {
    public func get(model: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery {
        try await self.contract.accounts.ai.models.schema.get(accountId: self.accountId, CloudflareContracts12.Accounts.Ai.Models.Schema.Request.GetAccountIdQuery(model: model))
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public var search: Cloudflare.Path.Account.Ai.Models.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Models.Search {
    public func get(
        perPage: Int64? = nil,
        page: Int64? = nil,
        task: String? = nil,
        author: String? = nil,
        source: Double? = nil,
        hideExperimental: Bool? = nil,
        search: String? = nil,
        includeDeprecated: Bool? = nil,
        format: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get {
        try await self.contract.accounts.ai.models.search.get(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.Models.Search.Request.GetQuery(
                perPage: perPage,
                page: page,
                task: task,
                author: author,
                source: source,
                hideExperimental: hideExperimental,
                search: search,
                includeDeprecated: includeDeprecated,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Ai.Models {
    public func callAsFunction(_ author: String, _ name: String) -> Cloudflare.Path.Account.Ai.Models.Item { .init(contract: contract, accountId: accountId, author: author, name: name) }
}

extension Cloudflare.Path.Account.Ai.Models.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Reply.Get {
        try await self.contract.accounts.ai.models.get(accountId: self.accountId, author: self.author, name: self.name)
    }
}

extension Cloudflare.Path.Account.Ai.Models.Item {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Ai.Models.Item {
    public var schema: Cloudflare.Path.Account.Ai.Models.Item.Schema { .init(contract: contract, accountId: accountId, author: author, name: name) }
}

extension Cloudflare.Path.Account.Ai.Models.Item.Schema {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor {
        try await self.contract.accounts.ai.models.schema.get(accountId: self.accountId, author: self.author, name: self.name)
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Run: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var run: Cloudflare.Path.Account.Ai.Run { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Run {
    public func create(
        input: JSON,
        model: String,
        options: CloudflareContracts12.Accounts.Ai.Run.Request.Create.Options? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Run.Reply.Create {
        try await self.contract.accounts.ai.run.create(accountId: self.accountId, CloudflareContracts12.Accounts.Ai.Run.Request.Create(input: input, model: model, options: options))
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Tasks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var tasks: Cloudflare.Path.Account.Ai.Tasks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Tasks {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Tasks {
    public var search: Cloudflare.Path.Account.Ai.Tasks.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Tasks.Search {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Tasks.Search.Reply.List {
        try await self.contract.accounts.ai.tasks.search.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Tomarkdown: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var tomarkdown: Cloudflare.Path.Account.Ai.Tomarkdown { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Tomarkdown {
    public func create(filesValue: [HTTP.Body.Multipart.File] = []) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Tomarkdown.Reply.Create {
        try await self.contract.accounts.ai.tomarkdown.create(accountId: self.accountId, CloudflareContracts12.Accounts.Ai.Tomarkdown.Request.Create(filesValue: filesValue))
    }
}

extension Cloudflare.Path.Account.Ai.Tomarkdown {
    public struct Supported: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.Tomarkdown {
    public var supported: Cloudflare.Path.Account.Ai.Tomarkdown.Supported { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Tomarkdown.Supported {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.Reply.List {
        try await self.contract.accounts.ai.tomarkdown.supported.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct V1: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var v1: Cloudflare.Path.Account.Ai.V1 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public struct Chat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public var chat: Cloudflare.Path.Account.Ai.V1.Chat { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.V1.Chat {
    public struct Completions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.V1.Chat {
    public var completions: Cloudflare.Path.Account.Ai.V1.Chat.Completions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.V1.Chat.Completions {
    public func create(
        messages: [CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages],
        model: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create {
        try await self.contract.accounts.ai.v1.chat.completions.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create(messages: messages, model: model)
        )
    }

    public func createStream(
        messages: [CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages],
        model: String
    ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.ai.v1.chat.completions.createStream(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create(messages: messages, model: model)
        )
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public struct Embeddings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public var embeddings: Cloudflare.Path.Account.Ai.V1.Embeddings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.V1.Embeddings {
    public func create(
        input: CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create.Input,
        model: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Embeddings.Reply.Create {
        try await self.contract.accounts.ai.v1.embeddings.create(accountId: self.accountId, CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create(input: input, model: model))
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public struct Messages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public var messages: Cloudflare.Path.Account.Ai.V1.Messages { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.V1.Messages {
    public func create(maxTokens: Int64, messages: [JSON], model: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Messages.Reply.Create {
        try await self.contract.accounts.ai.v1.messages.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.V1.Messages.Request.Create(maxTokens: maxTokens, messages: messages, model: model)
        )
    }

    public func createStream(maxTokens: Int64, messages: [JSON], model: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.ai.v1.messages.createStream(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.V1.Messages.Request.Create(maxTokens: maxTokens, messages: messages, model: model)
        )
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public struct Responses: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai.V1 {
    public var responses: Cloudflare.Path.Account.Ai.V1.Responses { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.V1.Responses {
    public func create(
        input: CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.Input? = nil,
        model: String? = nil,
        previousResponseId: String? = nil,
        store: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Responses.Reply.Create {
        try await self.contract.accounts.ai.v1.responses.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create(input: input, model: model, previousResponseId: previousResponseId, store: store)
        )
    }

    public func createStream(
        input: CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.Input? = nil,
        model: String? = nil,
        previousResponseId: String? = nil,
        store: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.ai.v1.responses.createStream(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create(input: input, model: model, previousResponseId: previousResponseId, store: store)
        )
    }
}
