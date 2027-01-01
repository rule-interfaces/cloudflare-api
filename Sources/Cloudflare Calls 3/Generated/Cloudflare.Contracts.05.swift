public import Async_Sequence
public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_13
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Cloudflare.Path.Account.Analytics {
    public struct Sql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics {
    public var sql: Cloudflare.Path.Account.Analytics.Sql { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Sql {
    public func get(query: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Analytics.Sql.Reply.Get {
        try await self.contract.accounts.analytics.sql.get(accountId: self.accountId, CloudflareContracts13.Accounts.Analytics.Sql.Request.GetQuery(query: query))
    }

    public func getStream(query: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.analytics.sql.getStream(accountId: self.accountId, CloudflareContracts13.Accounts.Analytics.Sql.Request.GetQuery(query: query))
    }

    public func create(
        query: String,
        params: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params? = nil,
        scope: Cloudflare.AnalyticsSqlSqlQueryScope? = nil,
        timeRange: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.TimeRange? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Analytics.Sql.Reply.Create {
        try await self.contract.accounts.analytics.sql.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Analytics.Sql.Request.Create(query: query, params: params, scope: scope, timeRange: timeRange)
        )
    }

    public func createStream(
        query: String,
        params: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.Params? = nil,
        scope: Cloudflare.AnalyticsSqlSqlQueryScope? = nil,
        timeRange: CloudflareContracts13.Accounts.Analytics.Sql.Request.Create.TimeRange? = nil
    ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.analytics.sql.createStream(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Analytics.Sql.Request.Create(query: query, params: params, scope: scope, timeRange: timeRange)
        )
    }

    public func createText(_ request: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Analytics.Sql.Reply.CreateText {
        try await self.contract.accounts.analytics.sql.createText(accountId: self.accountId, request)
    }

    public func createTextStream(_ request: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.analytics.sql.createTextStream(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Analytics.Sql {
    public struct Introspection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Sql {
    public var introspection: Cloudflare.Path.Account.Analytics.Sql.Introspection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Sql.Introspection {
    public func get(
        includeColumns: Bool? = nil,
        includeCustomAttributes: Bool? = nil,
        includeAttributes: Bool? = nil,
        includeWae: Bool? = nil,
        includeLex: Bool? = nil,
        datasetName: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AnalyticsSqlIntrospectionResponse {
        try await self.contract.accounts.analytics.sql.introspection.get(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Request.GetQuery(
                includeColumns: includeColumns,
                includeCustomAttributes: includeCustomAttributes,
                includeAttributes: includeAttributes,
                includeWae: includeWae,
                includeLex: includeLex,
                datasetName: datasetName
            )
        )
    }
}

extension Cloudflare.Path.Account.Analytics {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dataset: String
    }
}

extension Cloudflare.Path.Account.Analytics {
    public func dataset(_ dataset: String) -> Cloudflare.Path.Account.Analytics.Dataset { .init(contract: contract, accountId: accountId, dataset: dataset) }
}

extension Cloudflare.Path.Account.Analytics.Dataset {
    public func summary(
        filters: [Cloudflare.ArtFilter],
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        groupBy: [String],
        stats: [String],
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtSummaryResponse {
        try await self.contract.accounts.analytics.query.summary(
            accountId: self.accountId,
            dataset: self.dataset,
            CloudflareContracts13.Accounts.Analytics.Query.Request.Summary(filters: filters, from: from, groupBy: groupBy, stats: stats, to: to)
        )
    }

    public func timeseries(
        filters: [Cloudflare.ArtFilter],
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        groupBy: [String],
        stats: [String],
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        resolution: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtTimeseriesResponse {
        try await self.contract.accounts.analytics.query.timeseries(
            accountId: self.accountId,
            dataset: self.dataset,
            CloudflareContracts13.Accounts.Analytics.Query.Request.Timeseries(filters: filters, from: from, groupBy: groupBy, stats: stats, to: to, resolution: resolution)
        )
    }

    public func topN(
        filters: [Cloudflare.ArtFilter],
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        groupBy: [String],
        stats: [String],
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        n: Int64,
        orderBy: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtTopNResponse {
        try await self.contract.accounts.analytics.query.topN(
            accountId: self.accountId,
            dataset: self.dataset,
            CloudflareContracts13.Accounts.Analytics.Query.Request.TopN(filters: filters, from: from, groupBy: groupBy, stats: stats, to: to, n: n, orderBy: orderBy)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct AnalyticsEngine: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var analyticsEngine: Cloudflare.Path.Account.AnalyticsEngine { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AnalyticsEngine {
    public struct Sql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AnalyticsEngine {
    public var sql: Cloudflare.Path.Account.AnalyticsEngine.Sql { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AnalyticsEngine.Sql {
    public func get(query: String) async throws(Cloudflare.Failure) -> Cloudflare.AnalyticsEngineJsonFormatResponse {
        try await self.contract.accounts.analyticsEngine.sql.get(accountId: self.accountId, CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery(query: query)).body
    }

    public func getStream(query: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.analyticsEngine.sql.getStream(accountId: self.accountId, CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery(query: query))
    }

    public func create(_ request: String) async throws(Cloudflare.Failure) -> Cloudflare.AnalyticsEngineJsonFormatResponse {
        try await self.contract.accounts.analyticsEngine.sql.create(accountId: self.accountId, request).body
    }

    public func createStream(_ request: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.analyticsEngine.sql.createStream(accountId: self.accountId, request)
    }

    public func getReply(
        query: String
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.GetHeaders, Cloudflare.AnalyticsEngineJsonFormatResponse> {
        try await self.contract.accounts.analyticsEngine.sql.get(accountId: self.accountId, CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Request.GetQuery(query: query))
    }

    public func createReply(
        _ request: String
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Reply.CreateHeaders, Cloudflare.AnalyticsEngineJsonFormatResponse> {
        try await self.contract.accounts.analyticsEngine.sql.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account {
    public struct Argo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var argo: Cloudflare.Path.Account.Argo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Argo {
    public struct CountZonesEnabled: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Argo {
    public var countZonesEnabled: Cloudflare.Path.Account.Argo.CountZonesEnabled { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Argo.CountZonesEnabled {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigCountZonesResponse { try await self.contract.accounts.argo.countZonesEnabled.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account {
    public struct Artifacts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var artifacts: Cloudflare.Path.Account.Artifacts { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Artifacts {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Artifacts {
    public var namespaces: Cloudflare.Path.Account.Artifacts.Namespaces { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Artifacts.Namespaces {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Reply.List {
        try await self.contract.accounts.artifacts.namespaces.list(accountId: self.accountId, CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.ListQuery(limit: limit, cursor: cursor))
    }

    public func create(
        namespace: String,
        jurisdiction: CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsNamespacesCreateReply {
        try await self.contract.accounts.artifacts.namespaces.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Request.Create(namespace: namespace, jurisdiction: jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.Artifacts {
    public func namespace(_ namespace: String) -> Cloudflare.Path.Account.Artifacts.Namespace { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsNamespacesCreateReply {
        try await self.contract.accounts.artifacts.namespaces.get(accountId: self.accountId, namespace: self.namespace)
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.artifacts.namespaces.delete(accountId: self.accountId, namespace: self.namespace) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public struct Repos: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public var repos: Cloudflare.Path.Account.Artifacts.Namespace.Repos { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repos {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        sort: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Sort? = nil,
        direction: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.List {
        try await self.contract.accounts.artifacts.namespaces.repos.list(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ListQuery(limit: limit, cursor: cursor, search: search, sort: sort, direction: direction)
        )
    }

    public func create(name: String, defaultBranch: String? = nil, description: String? = nil, readOnly: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposCreateReply {
        try await self.contract.accounts.artifacts.namespaces.repos.create(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Create(name: name, defaultBranch: defaultBranch, description: description, readOnly: readOnly)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public var tokens: Cloudflare.Path.Account.Artifacts.Namespace.Tokens { .init(contract: contract, accountId: accountId, namespace: namespace) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Tokens {
    public func create(
        repo: String,
        scope: CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create.Scope? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Reply.Create {
        try await self.contract.accounts.artifacts.namespaces.tokens.create(
            accountId: self.accountId,
            namespace: self.namespace,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Request.Create(repo: repo, scope: scope, ttl: ttl)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public struct Repo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace {
    public func repo(_ name: String) -> Cloudflare.Path.Account.Artifacts.Namespace.Repo { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Get {
        try await self.contract.accounts.artifacts.namespaces.repos.get(accountId: self.accountId, namespace: self.namespace, name: self.name)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposDeleteReply {
        try await self.contract.accounts.artifacts.namespaces.repos.delete(accountId: self.accountId, namespace: self.namespace, name: self.name)
    }

    public func fork(
        name: String,
        defaultBranchOnly: Bool? = nil,
        description: String? = nil,
        readOnly: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Reply.Fork {
        try await self.contract.accounts.artifacts.namespaces.repos.fork(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Fork(name: name, defaultBranchOnly: defaultBranchOnly, description: description, readOnly: readOnly)
        )
    }

    public func `import`(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        branch: String? = nil,
        depth: Int64? = nil,
        readOnly: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposCreateReply {
        try await self.contract.accounts.artifacts.namespaces.repos.`import`(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.Import(url: url, branch: branch, depth: depth, readOnly: readOnly)
        )
    }

    public func shallowFork(
        commit: String,
        source: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork.Source,
        message: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtifactsReposShallowForkReply {
        try await self.contract.accounts.artifacts.namespaces.repos.shallowFork(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork(commit: commit, source: source, message: message)
        ).body
    }

    public func shallowForkReply(
        commit: String,
        source: CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork.Source,
        message: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.ArtifactsReposShallowForkReply> {
        try await self.contract.accounts.artifacts.namespaces.repos.shallowFork(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Request.ShallowFork(commit: commit, source: source, message: message)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Blob: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var blob: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Blob { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Blob {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
        package let hash: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Blob {
    public func callAsFunction(_ hash: String) -> Cloudflare.Path.Account.Artifacts.Namespace.Repo.Blob.Item {
        .init(contract: contract, accountId: accountId, namespace: namespace, name: name, hash: hash)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Blob.Item {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.artifacts.namespaces.repos.blob.get(accountId: self.accountId, namespace: self.namespace, name: self.name, hash: self.hash).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Reply.GetHeaders, [Byte]> {
        try await self.contract.accounts.artifacts.namespaces.repos.blob.get(accountId: self.accountId, namespace: self.namespace, name: self.name, hash: self.hash)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Commit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var commit: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Commit { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Commit {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
        package let hash: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Commit {
    public func callAsFunction(_ hash: String) -> Cloudflare.Path.Account.Artifacts.Namespace.Repo.Commit.Item {
        .init(contract: contract, accountId: accountId, namespace: namespace, name: name, hash: hash)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Commit.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get {
        try await self.contract.accounts.artifacts.namespaces.repos.commit.get(accountId: self.accountId, namespace: self.namespace, name: self.name, hash: self.hash).body
    }

    public func getReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.GetHeaders, CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Reply.Get>
    {
        try await self.contract.accounts.artifacts.namespaces.repos.commit.get(accountId: self.accountId, namespace: self.namespace, name: self.name, hash: self.hash)
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct File: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var file: Cloudflare.Path.Account.Artifacts.Namespace.Repo.File { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.File {
    public func get(ref: String, path: String) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.artifacts.namespaces.repos.file.get(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Request.GetQuery(ref: ref, path: path)
        ).body
    }

    public func getReply(ref: String, path: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Reply.GetHeaders, [Byte]> {
        try await self.contract.accounts.artifacts.namespaces.repos.file.get(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Request.GetQuery(ref: ref, path: path)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Log: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var log: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Log { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo.Log {
    public func list(ref: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Reply.List {
        try await self.contract.accounts.artifacts.namespaces.repos.log.list(
            accountId: self.accountId,
            namespace: self.namespace,
            name: self.name,
            CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.Request.ListQuery(ref: ref, limit: limit, offset: offset)
        )
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public struct Raw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespace: String
        package let name: String
    }
}

extension Cloudflare.Path.Account.Artifacts.Namespace.Repo {
    public var raw: Cloudflare.Path.Account.Artifacts.Namespace.Repo.Raw { .init(contract: contract, accountId: accountId, namespace: namespace, name: name) }
}
