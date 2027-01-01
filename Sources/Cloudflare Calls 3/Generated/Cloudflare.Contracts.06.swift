public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_13
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import Email
public import HTTP
public import HTTP_Router_Reply

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Refs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var refs: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Refs { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Refs {
    public func get(prefix: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Reply.Get {
        try await self.contract.accounts.artifacts.namespaces.repos.refs.get(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Request.GetQuery(prefix: prefix, limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var tokens: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tokens { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tokens {
    public func list(
        state: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery.State? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Reply.List {
        try await self.contract.accounts.artifacts.namespaces.repos.tokens.list(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.Request.ListQuery(state: state, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Tree: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var tree: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tree { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tree {
    public func get(
        ref: String? = nil,
        path: String? = nil,
        recursive: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery.Recursive? = nil,
        limit: Int64? = nil,
        maxDepth: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get {
        try await self.contract.accounts.artifacts.namespaces.repos.tree.get(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery(ref: ref, path: path, recursive: recursive, limit: limit, maxDepth: maxDepth, cursor: cursor)
        ).body
    }

    public func getReply(
        ref: String? = nil,
        path: String? = nil,
        recursive: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery.Recursive? = nil,
        limit: Int64? = nil,
        maxDepth: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.GetHeaders, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.Get>
    {
        try await self.contract.accounts.artifacts.namespaces.repos.tree.get(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Request.GetQuery(ref: ref, path: path, recursive: recursive, limit: limit, maxDepth: maxDepth, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tree {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
        package let hash: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tree {
    public func callAsFunction(_ hash: String) -> Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tree.Item {
        .init(contract: contract, accountId: accountId, namespace: namespace, name: name, hash: hash)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Tree.Item {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List {
        try await self.contract.accounts.artifacts.namespaces.repos.tree.list(accountId: self.accountId, namespace: self.namespace, name: self.name, hash: self.hash).body
    }

    public func listReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.ListHeaders, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Reply.List>
    {
        try await self.contract.accounts.artifacts.namespaces.repos.tree.list(accountId: self.accountId, namespace: self.namespace, name: self.name, hash: self.hash)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct RawStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
        package let ref: String
        package let path: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public func raw(_ ref: String, _ path: String) -> Cloudflare.Path.Account.Artifacts.Namespace.Repo.RawStep {
        .init(contract: contract, accountId: accountId, namespace: namespace, name: name, ref: ref, path: path)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.RawStep {
    public func get() async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.artifacts.namespaces.repos.raw.get(accountId: self.accountId, namespace: self.namespace, name: self.name, ref: self.ref, path: self.path).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Reply.GetHeaders, String> {
        try await self.contract.accounts.artifacts.namespaces.repos.raw.get(accountId: self.accountId, namespace: self.namespace, name: self.name, ref: self.ref, path: self.path)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public func token(_ id: String) -> Cloudflare.Path.Account.Artifacts.Namespace.Token { .init(contract: contract, accountId: accountId, namespace: namespace, id: id) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Token {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposDeleteReply {
        try await self.contract.accounts.artifacts.namespaces.tokens.delete(accountId: self.accountId, namespace: self.namespace, id: self.id)
    }
}

extension Cloudflare.Path.Account {
    public struct AuditLogs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var auditLogs: Cloudflare.Path.Account.AuditLogs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AuditLogs {
    public func get(
        id: String? = nil,
        export: Bool? = nil,
        actionType: String? = nil,
        actorIp: String? = nil,
        actorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        since: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Since? = nil,
        before: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Before? = nil,
        zoneName: String? = nil,
        direction: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        hideUserLogs: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsResponseCollection {
        try await self.contract.accounts.auditLogs.get(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery(
                id: id,
                export: export,
                actionType: actionType,
                actorIp: actorIp,
                actorEmail: actorEmail,
                since: since,
                before: before,
                zoneName: zoneName,
                direction: direction,
                perPage: perPage,
                page: page,
                hideUserLogs: hideUserLogs
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Autorag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var autorag: Cloudflare.Path.Account.Autorag { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Autorag {
    public struct Rags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Autorag {
    public var rags: Cloudflare.Path.Account.Autorag.Rags { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Autorag {
    public struct Rag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Autorag {
    public func rag(_ id: String) -> Cloudflare.Path.Account.Autorag.Rag { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public func aiSearch(
        query: String,
        filters: Cloudflare.Filters2? = nil,
        maxNumResults: Int64? = nil,
        model: CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch.Model? = nil,
        rankingOptions: Cloudflare.RankingOptions? = nil,
        reranking: Cloudflare.Reranking2? = nil,
        rewriteQuery: Bool? = nil,
        stream: Bool? = nil,
        systemPrompt: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Reply.AiSearch {
        try await self.contract.accounts.autorag.rags.aiSearch(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts13.Accounts.Autorag.Rags.Request.AiSearch(
                query: query,
                filters: filters,
                maxNumResults: maxNumResults,
                model: model,
                rankingOptions: rankingOptions,
                reranking: reranking,
                rewriteQuery: rewriteQuery,
                stream: stream,
                systemPrompt: systemPrompt
            )
        )
    }

    public func search(
        query: String,
        filters: Cloudflare.Filters2? = nil,
        maxNumResults: Int64? = nil,
        rankingOptions: Cloudflare.RankingOptions? = nil,
        reranking: Cloudflare.Reranking2? = nil,
        rewriteQuery: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Reply.Search {
        try await self.contract.accounts.autorag.rags.search(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts13.Accounts.Autorag.Rags.Request.Search(
                query: query,
                filters: filters,
                maxNumResults: maxNumResults,
                rankingOptions: rankingOptions,
                reranking: reranking,
                rewriteQuery: rewriteQuery
            )
        )
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public struct Files: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public var files: Cloudflare.Path.Account.Autorag.Rag.Files { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Autorag.Rag.Files {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        status: CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List {
        try await self.contract.accounts.autorag.rags.files.list(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery(page: page, perPage: perPage, search: search, status: status)
        )
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public var jobs: Cloudflare.Path.Account.Autorag.Rag.Jobs { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Autorag.Rag.Jobs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.List {
        try await self.contract.accounts.autorag.rags.jobs.list(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public struct Sync: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public var sync: Cloudflare.Path.Account.Autorag.Rag.Sync { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Autorag.Rag.Sync {
    public func update() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Sync.Reply.Update {
        try await self.contract.accounts.autorag.rags.sync.update(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Autorag.Rag {
    public func job(_ jobId: String) -> Cloudflare.Path.Account.Autorag.Rag.Job { .init(contract: contract, accountId: accountId, id: id, jobId: jobId) }
}

extension Cloudflare.Path.Account.Autorag.Rag.Job {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.Get {
        try await self.contract.accounts.autorag.rags.jobs.get(accountId: self.accountId, id: self.id, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.Autorag.Rag.Job {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Autorag.Rag.Job {
    public var logs: Cloudflare.Path.Account.Autorag.Rag.Job.Logs { .init(contract: contract, accountId: accountId, id: id, jobId: jobId) }
}

extension Cloudflare.Path.Account.Autorag.Rag.Job.Logs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobLogsReply {
        try await self.contract.accounts.autorag.rags.jobs.logs.list(
            accountId: self.accountId,
            id: self.id,
            jobId: self.jobId,
            CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct BasinCatalog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var basinCatalog: Cloudflare.Path.Account.BasinCatalog { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BasinCatalog {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountId {
        try await self.contract.accounts.basinCatalog.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.BasinCatalog {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog {
    public func callAsFunction(_ bucketName: String) -> Cloudflare.Path.Account.BasinCatalog.Item { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Reply.GetAccountIdBucketName {
        try await self.contract.accounts.basinCatalog.get(accountId: self.accountId, bucketName: self.bucketName)
    }

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.basinCatalog.delete(accountId: self.accountId, bucketName: self.bucketName, CloudflareContracts13.Accounts.BasinCatalog.Request.DeleteQuery(force: force))
    }

    public func disable() async throws(Cloudflare.Failure) { try await self.contract.accounts.basinCatalog.disable(accountId: self.accountId, bucketName: self.bucketName) }

    public func enable(
        credential: Cloudflare.R2DataCatalogCatalogCredentialRequest? = nil,
        jurisdiction: CloudflareContracts13.Accounts.BasinCatalog.Request.Enable.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Reply.Enable {
        try await self.contract.accounts.basinCatalog.enable(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts13.Accounts.BasinCatalog.Request.Enable(credential: credential, jurisdiction: jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public struct Credential: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public var credential: Cloudflare.Path.Account.BasinCatalog.Item.Credential { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Credential {
    public func callAsFunction(token: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Credential.Reply.CallAsFunction {
        try await self.contract.accounts.basinCatalog.credential(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts13.Accounts.BasinCatalog.Credential.RequestValues.CallAsFunction(token: token)
        )
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Credential {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Credential {
    public var status: Cloudflare.Path.Account.BasinCatalog.Item.Credential.Status { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Credential.Status {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Credential.Status.Reply.Get {
        try await self.contract.accounts.basinCatalog.credential.status.get(accountId: self.accountId, bucketName: self.bucketName)
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public struct MaintenanceConfigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public var maintenanceConfigs: Cloudflare.Path.Account.BasinCatalog.Item.MaintenanceConfigs { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.MaintenanceConfigs {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Reply.Get {
        try await self.contract.accounts.basinCatalog.maintenanceConfigs.get(accountId: self.accountId, bucketName: self.bucketName)
    }

    public func create(
        compaction: Cloudflare.R2DataCatalogCompactionUpdateParams? = nil,
        snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Reply.Create {
        try await self.contract.accounts.basinCatalog.maintenanceConfigs.create(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Request.Create(compaction: compaction, snapshotExpiration: snapshotExpiration)
        )
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public var namespaces: Cloudflare.Path.Account.BasinCatalog.Item.Namespaces { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespaces {
    public func get(
        pageToken: String? = nil,
        pageSize: Int64? = nil,
        parent: String? = nil,
        returnUuids: Bool? = nil,
        returnDetails: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Reply.Get {
        try await self.contract.accounts.basinCatalog.namespaces.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Request.GetQuery(pageToken: pageToken, pageSize: pageSize, parent: parent, returnUuids: returnUuids, returnDetails: returnDetails)
        )
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item {
    public func namespace(_ namespace: String) -> Cloudflare.Path.Account.BasinCatalog.Item.Namespace { .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace {
    public struct Tables: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace {
    public var tables: Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Tables { .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace) }
}

extension Cloudflare.Path.Account.BasinCatalog.Item.Namespace.Tables {
    public func get(
        pageToken: String? = nil,
        pageSize: Int64? = nil,
        returnUuids: Bool? = nil,
        returnDetails: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery {
        try await self.contract.accounts.basinCatalog.namespaces.tables.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.Request.GetAccountIdBucketNameNamespaceQuery(
                pageToken: pageToken,
                pageSize: pageSize,
                returnUuids: returnUuids,
                returnDetails: returnDetails
            )
        )
    }
}
