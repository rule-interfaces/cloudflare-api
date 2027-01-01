public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_29
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Urlscanner {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner {
    public var v2: Cloudflare.Path.Account.Urlscanner.V2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var bulk: Cloudflare.Path.Account.Urlscanner.V2.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Bulk {
    public func create(
        _ request: [CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Request.CreateBody]
    ) async throws(Cloudflare.Failure) -> [CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Reply.Create] {
        try await self.contract.accounts.urlscanner.v2.bulk.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Dom: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var dom: Cloudflare.Path.Account.Urlscanner.V2.Dom { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Dom {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Dom {
    public func callAsFunction(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Urlscanner.V2.Dom.Item { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Dom.Item {
    public func get() async throws(Cloudflare.Failure) -> String { try await self.contract.accounts.urlscanner.v2.dom.get(accountId: self.accountId, scanId: self.scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Har: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var har: Cloudflare.Path.Account.Urlscanner.V2.Har { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Har {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Har {
    public func callAsFunction(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Urlscanner.V2.Har.Item { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Har.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Har { try await self.contract.accounts.urlscanner.v2.har.get(accountId: self.accountId, scanId: self.scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Responses: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var responses: Cloudflare.Path.Account.Urlscanner.V2.Responses { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Result: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var result: Cloudflare.Path.Account.Urlscanner.V2.Result { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Result {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Result {
    public func callAsFunction(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Urlscanner.V2.Result.Item {
        .init(contract: contract, accountId: accountId, scanId: scanId)
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Result.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
        try await self.contract.accounts.urlscanner.v2.result.get(accountId: self.accountId, scanId: self.scanId)
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Scan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var scan: Cloudflare.Path.Account.Urlscanner.V2.Scan { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Scan {
    public func create(
        url: String,
        agentReadiness: Bool? = nil,
        country: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Country? = nil,
        customHeaders: [String: String]? = nil,
        customagent: String? = nil,
        referer: String? = nil,
        screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.ScreenshotsResolutions]? = nil,
        visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Visibility? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply.Create {
        try await self.contract.accounts.urlscanner.v2.scan.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create(
                url: url,
                agentReadiness: agentReadiness,
                country: country,
                customHeaders: customHeaders,
                customagent: customagent,
                referer: referer,
                screenshotsResolutions: screenshotsResolutions,
                visibility: visibility
            )
        )
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var search: Cloudflare.Path.Account.Urlscanner.V2.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Search {
    public func get(size: Int64? = nil, q: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get {
        try await self.contract.accounts.urlscanner.v2.search.get(accountId: self.accountId, CloudflareContracts29.Accounts.Urlscanner.V2.Search.Request.GetQuery(size: size, q: q))
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Screenshots: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public var screenshots: Cloudflare.Path.Account.Urlscanner.V2.Screenshots { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct Response: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let responseId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public func response(_ responseId: String) -> Cloudflare.Path.Account.Urlscanner.V2.Response { .init(contract: contract, accountId: accountId, responseId: responseId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.Response {
    public func get() async throws(Cloudflare.Failure) -> String { try await self.contract.accounts.urlscanner.v2.responses.get(accountId: self.accountId, responseId: self.responseId) }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public struct File: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let file: String
    }
}

extension Cloudflare.Path.Account.Urlscanner.V2 {
    public func file(_ file: String) -> Cloudflare.Path.Account.Urlscanner.V2.File { .init(contract: contract, accountId: accountId, file: file) }
}

extension Cloudflare.Path.Account.Urlscanner.V2.File {
    public func get(resolution: CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery.Resolution? = nil) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.urlscanner.v2.screenshots.get(
            accountId: self.accountId,
            file: self.file,
            CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Request.GetQuery(resolution: resolution)
        )
    }
}

extension Cloudflare.Path.Account.Urlscanner {
    public struct ResponseStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let responseId: String
    }
}

extension Cloudflare.Path.Account.Urlscanner {
    public func response(_ responseId: String) -> Cloudflare.Path.Account.Urlscanner.ResponseStep { .init(contract: contract, accountId: accountId, responseId: responseId) }
}

extension Cloudflare.Path.Account.Urlscanner.ResponseStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> String { try await self.contract.accounts.urlscanner.response.get(accountId: self.accountId, responseId: self.responseId) }
}

extension Cloudflare.Path.Account.Urlscanner {
    public struct ScanStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Urlscanner {
    public func scan(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Urlscanner.ScanStep { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(full: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply {
        try await self.contract.accounts.urlscanner.scan.get(
            accountId: self.accountId,
            scanId: self.scanId,
            CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdScanIdQuery(full: full)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply(full: Bool? = nil) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply> {
        try await self.contract.accounts.urlscanner.scan.get(accountId: self.accountId, scanId: self.scanId, CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdScanIdQuery(full: full))
    }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep {
    public struct Har: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep {
    public var har: Cloudflare.Path.Account.Urlscanner.ScanStep.Har { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep.Har {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply {
        try await self.contract.accounts.urlscanner.scan.har.get(accountId: self.accountId, scanId: self.scanId).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Reply.GetReply> {
        try await self.contract.accounts.urlscanner.scan.har.get(accountId: self.accountId, scanId: self.scanId)
    }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep {
    public struct Screenshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep {
    public var screenshot: Cloudflare.Path.Account.Urlscanner.ScanStep.Screenshot { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.Urlscanner.ScanStep.Screenshot {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        resolution: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery.Resolution? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply {
        try await self.contract.accounts.urlscanner.scan.screenshot.get(
            accountId: self.accountId,
            scanId: self.scanId,
            CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery(resolution: resolution)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply(
        resolution: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery.Resolution? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Reply.GetReply> {
        try await self.contract.accounts.urlscanner.scan.screenshot.get(
            accountId: self.accountId,
            scanId: self.scanId,
            CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Request.GetQuery(resolution: resolution)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Vectorize: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var vectorize: Cloudflare.Path.Account.Vectorize { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Vectorize {
    public struct Indexes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Vectorize {
    public var indexes: Cloudflare.Path.Account.Vectorize.Indexes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Vectorize.Indexes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List {
        try await self.contract.accounts.vectorize.indexes.list(accountId: self.accountId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        config: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create.Config,
        name: String,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create {
        try await self.contract.accounts.vectorize.indexes.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create(config: config, name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Vectorize {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Vectorize {
    public var v2: Cloudflare.Path.Account.Vectorize.V2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Vectorize.V2 {
    public struct Indexes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2 {
    public var indexes: Cloudflare.Path.Account.Vectorize.V2.Indexes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Indexes {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId {
        try await self.contract.accounts.vectorize.v2.indexes.listAccountId(accountId: self.accountId)
    }

    public func create(
        config: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create.Config,
        name: String,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create {
        try await self.contract.accounts.vectorize.v2.indexes.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create(config: config, name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Vectorize.V2 {
    public struct Index: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2 {
    public func index(_ indexName: String) -> Cloudflare.Path.Account.Vectorize.V2.Index { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get {
        try await self.contract.accounts.vectorize.v2.indexes.get(accountId: self.accountId, indexName: self.indexName)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete {
        try await self.contract.accounts.vectorize.v2.indexes.delete(accountId: self.accountId, indexName: self.indexName)
    }

    public func deleteByIds(ids: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds {
        try await self.contract.accounts.vectorize.v2.indexes.deleteByIds(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.DeleteByIds(ids: ids)
        )
    }

    public func getByIds(ids: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds {
        try await self.contract.accounts.vectorize.v2.indexes.getByIds(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.GetByIds(ids: ids)
        )
    }

    public func insert(
        _ query: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert {
        try await self.contract.accounts.vectorize.v2.indexes.insert(accountId: self.accountId, indexName: self.indexName, query, request)
    }

    public func query(
        vector: [Double],
        filter: JSON? = nil,
        returnMetadata: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query.ReturnMetadata? = nil,
        returnValues: Bool? = nil,
        topK: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query {
        try await self.contract.accounts.vectorize.v2.indexes.query(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query(vector: vector, filter: filter, returnMetadata: returnMetadata, returnValues: returnValues, topK: topK)
        )
    }

    public func upsert(
        _ query: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert {
        try await self.contract.accounts.vectorize.v2.indexes.upsert(accountId: self.accountId, indexName: self.indexName, query, request)
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public struct Info: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public var info: Cloudflare.Path.Account.Vectorize.V2.Index.Info { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.Info {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get {
        try await self.contract.accounts.vectorize.v2.indexes.info.get(accountId: self.accountId, indexName: self.indexName)
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public var list: Cloudflare.Path.Account.Vectorize.V2.Index.List { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.List {
    public func get(count: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get {
        try await self.contract.accounts.vectorize.v2.indexes.list.get(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Request.GetQuery(count: count, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public struct MetadataIndex: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index {
    public var metadataIndex: Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex {
    public var create: Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex.Create { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex.Create {
    public func create(
        indexType: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create.IndexType,
        propertyName: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create {
        try await self.contract.accounts.vectorize.v2.indexes.metadataIndex.create.create(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create(indexType: indexType, propertyName: propertyName)
        )
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex {
    public struct Delete: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex {
    public var delete: Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex.Delete { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex.Delete {
    public func create(propertyName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create {
        try await self.contract.accounts.vectorize.v2.indexes.metadataIndex.delete.create(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Request.Create(propertyName: propertyName)
        )
    }
}
