public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_14
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.BrandProtection {
    public struct UrlInfo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var urlInfo: Cloudflare.Path.Account.BrandProtection.UrlInfo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.UrlInfo {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiURLInfo { try await self.contract.accounts.brandProtection.urlInfo.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Verify: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var verify: Cloudflare.Path.Account.BrandProtection.Verify { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Verify {
    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.verify.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Logo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let logoId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public func logo(_ logoId: String) -> Cloudflare.Path.Account.BrandProtection.Logo { .init(contract: contract, accountId: accountId, logoId: logoId) }
}

extension Cloudflare.Path.Account.BrandProtection.Logo {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.logos.get(accountId: self.accountId, logoId: self.logoId) }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.logos.delete(accountId: self.accountId, logoId: self.logoId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public func query(_ queryId: Int64) -> Cloudflare.Path.Account.BrandProtection.Query { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.BrandProtection.Query {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
    }
}

extension Cloudflare.Path.Account.BrandProtection.Query {
    public var matches: Cloudflare.Path.Account.BrandProtection.Query.Matches { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.BrandProtection.Query {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
        package let domainId: Int64
    }
}

extension Cloudflare.Path.Account.BrandProtection.Query {
    public func domain(_ domainId: Int64) -> Cloudflare.Path.Account.BrandProtection.Query.Domain { .init(contract: contract, accountId: accountId, queryId: queryId, domainId: domainId) }
}

extension Cloudflare.Path.Account.BrandProtection.Query.Domain {
    public func dismiss() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.brandProtection.queries.matches.dismiss(accountId: self.accountId, queryId: self.queryId, domainId: self.domainId)
    }

    public func undismiss() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.brandProtection.queries.matches.undismiss(accountId: self.accountId, queryId: self.queryId, domainId: self.domainId)
    }
}

extension Cloudflare.Path.Account {
    public struct BrowserExtension: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var browserExtension: Cloudflare.Path.Account.BrowserExtension { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension {
    public var config: Cloudflare.Path.Account.BrowserExtension.Config { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrexConfigResponse { try await self.contract.accounts.browserExtension.config.get(accountId: self.accountId) }

    public func create(config: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create.Config) async throws(Cloudflare.Failure) -> Cloudflare.BrexConfigResponse {
        try await self.contract.accounts.browserExtension.config.create(accountId: self.accountId, CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create(config: config))
    }

    public func replace(config: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace.Config) async throws(Cloudflare.Failure) -> Cloudflare.BrexConfigResponse {
        try await self.contract.accounts.browserExtension.config.replace(accountId: self.accountId, CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace(config: config))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BrexDeleteResponse { try await self.contract.accounts.browserExtension.config.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public struct Inventories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public var inventories: Cloudflare.Path.Account.BrowserExtension.Config.Inventories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Inventories {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BrexInventoriesResponse {
        try await self.contract.accounts.browserExtension.config.inventories.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Request.ListQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public var logs: Cloudflare.Path.Account.BrowserExtension.Config.Logs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs {
    public struct ExtensionEvents: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs {
    public var extensionEvents: Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents {
    public var search: Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents.Search {
    public func create(
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: [CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create.Fields]? = nil,
        filters: [Cloudflare.BrexExtensionEventFilter]? = nil,
        includeTotal: Bool? = nil,
        limit: Int64? = nil,
        page: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrexExtensionEventsSearchResponse {
        try await self.contract.accounts.browserExtension.config.logs.extensionEvents.search.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create(
                from: from,
                to: to,
                fields: fields,
                filters: filters,
                includeTotal: includeTotal,
                limit: limit,
                page: page
            )
        )
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents {
    public var timeseries: Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries {
    public func create(
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        filters: [Cloudflare.BrexExtensionEventFilter]? = nil,
        groupBy: [CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create.GroupBy]? = nil,
        resolution: String? = nil,
        stats: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrexExtensionEventsTimeseriesResponse {
        try await self.contract.accounts.browserExtension.config.logs.extensionEvents.timeseries.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create(
                from: from,
                to: to,
                filters: filters,
                groupBy: groupBy,
                resolution: resolution,
                stats: stats
            )
        )
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public struct Registration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let registrationId: String
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config {
    public func registration(_ registrationId: String) -> Cloudflare.Path.Account.BrowserExtension.Config.Registration {
        .init(contract: contract, accountId: accountId, registrationId: registrationId)
    }
}

extension Cloudflare.Path.Account.BrowserExtension.Config.Registration {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrexInventoryResponse {
        try await self.contract.accounts.browserExtension.config.inventories.get(accountId: self.accountId, registrationId: self.registrationId)
    }
}

extension Cloudflare.Path.Account {
    public struct BrowserIsolation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var browserIsolation: Cloudflare.Path.Account.BrowserIsolation { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserIsolation {
    public struct Watermarks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserIsolation {
    public var watermarks: Cloudflare.Path.Account.BrowserIsolation.Watermarks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserIsolation.Watermarks {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        includeLogo: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery.IncludeLogo? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ListWatermarksDeprecatedReply {
        try await self.contract.accounts.browserIsolation.watermarks.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery(includeLogo: includeLogo)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.Values.Metadata>,
        logo: HTTP.Body.Multipart.File? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply {
        try await self.contract.accounts.browserIsolation.watermarks.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create(metadata: metadata, logo: logo)
        )
    }
}

extension Cloudflare.Path.Account.BrowserIsolation {
    public struct Watermark: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserIsolation {
    public func watermark(_ watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.BrowserIsolation.Watermark {
        .init(contract: contract, accountId: accountId, watermarkId: watermarkId)
    }
}

extension Cloudflare.Path.Account.BrowserIsolation.Watermark {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        includeLogo: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery.IncludeLogo? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply {
        try await self.contract.accounts.browserIsolation.watermarks.get(
            accountId: self.accountId,
            watermarkId: self.watermarkId,
            CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery(includeLogo: includeLogo)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.Values.Metadata>,
        logo: HTTP.Body.Multipart.File? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply {
        try await self.contract.accounts.browserIsolation.watermarks.replace(
            accountId: self.accountId,
            watermarkId: self.watermarkId,
            CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace(metadata: metadata, logo: logo)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteWatermarkDeprecatedReply {
        try await self.contract.accounts.browserIsolation.watermarks.delete(accountId: self.accountId, watermarkId: self.watermarkId)
    }
}

extension Cloudflare.Path.Account {
    public struct BrowserRendering: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var browserRendering: Cloudflare.Path.Account.BrowserRendering { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct AccessibilityTree: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var accessibilityTree: Cloudflare.Path.Account.BrowserRendering.AccessibilityTree { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.AccessibilityTree {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        interestingOnly: Bool? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.RejectResourceTypes]? = nil,
        root: String? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.accessibilityTree.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create(
                actionTimeout: actionTimeout,
                addScriptTag: addScriptTag,
                addStyleTag: addStyleTag,
                allowRequestPattern: allowRequestPattern,
                allowResourceTypes: allowResourceTypes,
                authenticate: authenticate,
                bestAttempt: bestAttempt,
                cookies: cookies,
                emulateMediaType: emulateMediaType,
                gotoOptions: gotoOptions,
                html: html,
                interestingOnly: interestingOnly,
                rejectRequestPattern: rejectRequestPattern,
                rejectResourceTypes: rejectResourceTypes,
                root: root,
                setExtraHttpHeaders: setExtraHttpHeaders,
                setJavaScriptEnabled: setJavaScriptEnabled,
                url: url,
                userAgent: userAgent,
                viewport: viewport,
                waitForSelector: waitForSelector,
                waitForTimeout: waitForTimeout
            )
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var batch: Cloudflare.Path.Account.BrowserRendering.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        formats: [CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.Formats],
        urls: [Cloudflare.Urls],
        browser: String? = nil,
        contentUse: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.ContentUse? = nil,
        crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.CrawlPurposes]? = nil,
        maxAge: Int64? = nil,
        options: Cloudflare.Options? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.batch.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create(
                formats: formats,
                urls: urls,
                browser: browser,
                contentUse: contentUse,
                crawlPurposes: crawlPurposes,
                maxAge: maxAge,
                options: options
            )
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch {
    public func callAsFunction(_ jobId: String) -> Cloudflare.Path.Account.BrowserRendering.Batch.Item { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        status: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery.Status? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.batch.get(
            accountId: self.accountId,
            jobId: self.jobId,
            CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery(status: status, cursor: cursor, limit: limit)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.batch.delete(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch.Item {
    public struct Records: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch.Item {
    public var records: Cloudflare.Path.Account.BrowserRendering.Batch.Item.Records { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch.Item {
    public struct Format: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
        package let recordId: Int64
        package let format: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch.Item {
    public func format(_ recordId: Int64, _ format: String) -> Cloudflare.Path.Account.BrowserRendering.Batch.Item.Format {
        .init(contract: contract, accountId: accountId, jobId: jobId, recordId: recordId, format: format)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Batch.Item.Format {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.browserRendering.batch.records.get(accountId: self.accountId, jobId: self.jobId, recordId: self.recordId, format: self.format)
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var content: Cloudflare.Path.Account.BrowserRendering.Content { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Content {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostContentBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.content.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Content.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create(
                actionTimeout: actionTimeout,
                addScriptTag: addScriptTag,
                addStyleTag: addStyleTag,
                allowRequestPattern: allowRequestPattern,
                allowResourceTypes: allowResourceTypes,
                authenticate: authenticate,
                bestAttempt: bestAttempt,
                cookies: cookies,
                emulateMediaType: emulateMediaType,
                gotoOptions: gotoOptions,
                html: html,
                rejectRequestPattern: rejectRequestPattern,
                rejectResourceTypes: rejectResourceTypes,
                setExtraHttpHeaders: setExtraHttpHeaders,
                setJavaScriptEnabled: setJavaScriptEnabled,
                url: url,
                userAgent: userAgent,
                viewport: viewport,
                waitForSelector: waitForSelector,
                waitForTimeout: waitForTimeout
            )
        )
    }
}
