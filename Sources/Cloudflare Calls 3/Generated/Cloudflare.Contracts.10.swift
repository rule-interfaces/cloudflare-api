public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_14
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Crawl: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var crawl: Cloudflare.Path.Account.BrowserRendering.Crawl { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateQuery,
        _ request: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.crawl.create(accountId: self.accountId, query, request)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl {
    public func callAsFunction(_ jobId: String) -> Cloudflare.Path.Account.BrowserRendering.Crawl.Item { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        cacheTtl: Int64? = nil,
        status: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery.Status? = nil,
        cursor: Double? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.crawl.get(
            accountId: self.accountId,
            jobId: self.jobId,
            CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery(cacheTtl: cacheTtl, status: status, cursor: cursor, limit: limit)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.crawl.delete(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl.Item {
    public struct Records: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl.Item {
    public var records: Cloudflare.Path.Account.BrowserRendering.Crawl.Item.Records { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl.Item {
    public struct Format: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
        package let recordId: Int64
        package let format: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl.Item {
    public func format(_ recordId: Int64, _ format: String) -> Cloudflare.Path.Account.BrowserRendering.Crawl.Item.Format {
        .init(contract: contract, accountId: accountId, jobId: jobId, recordId: recordId, format: format)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Crawl.Item.Format {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.browserRendering.crawl.records.get(accountId: self.accountId, jobId: self.jobId, recordId: self.recordId, format: self.format)
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Devtools: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var devtools: Cloudflare.Path.Account.BrowserRendering.Devtools { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools {
    public struct Browser: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools {
    public var browser: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        keepAlive: Int64? = nil,
        lab: Bool? = nil,
        targets: Bool? = nil,
        liveViewUrlExpiresInMs: Int64? = nil,
        recording: Bool? = nil,
        guardrails: Cloudflare.Guardrails2? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostDevtoolsAcquireBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.CreateQuery(
                keepAlive: keepAlive,
                lab: lab,
                targets: targets,
                liveViewUrlExpiresInMs: liveViewUrlExpiresInMs,
                recording: recording
            ),
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.Create(guardrails: guardrails)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser {
    public func callAsFunction(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.delete(accountId: self.accountId, sessionId: self.sessionId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func liveView(
        expiresInMs: Int64? = nil,
        guardrails: Cloudflare.Guardrails3? = nil,
        mode: CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView.Mode? = nil,
        targetId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostDevtoolsLiveViewBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.liveView(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Request.LiveView(expiresInMs: expiresInMs, guardrails: guardrails, mode: mode, targetId: targetId)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item {
    public struct Json: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item {
    public var json: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(liveViewUrlExpiresInMs: Int64? = nil) async throws(Cloudflare.Failure) -> [Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply] {
        try await self.contract.accounts.browserRendering.devtools.browser.json.listSessionId(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Request.ListSessionIdQuery(liveViewUrlExpiresInMs: liveViewUrlExpiresInMs)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public struct Activate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public var activate: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Activate { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Activate {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let targetId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Activate {
    public func callAsFunction(_ targetId: String) -> Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Activate.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId, targetId: targetId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Activate.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Errors5 {
        try await self.contract.accounts.browserRendering.devtools.browser.json.activate.get(accountId: self.accountId, sessionId: self.sessionId, targetId: self.targetId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public struct Close: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public var close: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Close { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Close {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let targetId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Close {
    public func callAsFunction(_ targetId: String) -> Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Close.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId, targetId: targetId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Close.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Errors5 {
        try await self.contract.accounts.browserRendering.devtools.browser.json.close.get(accountId: self.accountId, sessionId: self.sessionId, targetId: self.targetId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public var list: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.List { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.List {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(liveViewUrlExpiresInMs: Int64? = nil) async throws(Cloudflare.Failure) -> [Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply] {
        try await self.contract.accounts.browserRendering.devtools.browser.json.list.list(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Request.ListQuery(liveViewUrlExpiresInMs: liveViewUrlExpiresInMs)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.List {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let targetId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.List {
    public func callAsFunction(_ targetId: String) -> Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.List.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId, targetId: targetId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.List.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.json.list.get(accountId: self.accountId, sessionId: self.sessionId, targetId: self.targetId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public struct New: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public var new: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.New { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.New {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        liveViewUrlExpiresInMs: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.json.new.replace(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Request.ReplaceQuery(url: url, liveViewUrlExpiresInMs: liveViewUrlExpiresInMs)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public var `protocol`: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.ProtocolStep { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.json.protocolValue.get(accountId: self.accountId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public struct Version: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json {
    public var version: Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Version { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Browser.Item.Json.Version {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsJsonVersionBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.devtools.browser.json.version.get(accountId: self.accountId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools {
    public struct Session: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools {
    public var session: Cloudflare.Path.Account.BrowserRendering.Devtools.Session { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Session {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> [Cloudflare.BrapiGetDevtoolsSessionListBrowserRenderingDeprecatedReply] {
        try await self.contract.accounts.browserRendering.devtools.session.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Request.ListQuery(limit: limit, offset: offset)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Session {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Session {
    public func callAsFunction(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.BrowserRendering.Devtools.Session.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Devtools.Session.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetDevtoolsSessionDetailsBrowserRenderingDeprecatedReply? {
        try await self.contract.accounts.browserRendering.devtools.session.get(accountId: self.accountId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Json: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var json: Cloudflare.Path.Account.BrowserRendering.Json { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Json {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Json.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        customAi: [Cloudflare.CustomAi]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        prompt: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Json.Request.Create.RejectResourceTypes]? = nil,
        responseFormat: Cloudflare.ResponseFormat2? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostJsonBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.json.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Json.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Json.Request.Create(
                actionTimeout: actionTimeout,
                addScriptTag: addScriptTag,
                addStyleTag: addStyleTag,
                allowRequestPattern: allowRequestPattern,
                allowResourceTypes: allowResourceTypes,
                authenticate: authenticate,
                bestAttempt: bestAttempt,
                cookies: cookies,
                customAi: customAi,
                emulateMediaType: emulateMediaType,
                gotoOptions: gotoOptions,
                html: html,
                prompt: prompt,
                rejectRequestPattern: rejectRequestPattern,
                rejectResourceTypes: rejectResourceTypes,
                responseFormat: responseFormat,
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
    public struct Links: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var links: Cloudflare.Path.Account.BrowserRendering.Links { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Links {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Links.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        excludeExternalLinks: Bool? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Links.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        visibleLinksOnly: Bool? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostLinksBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.links.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Links.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Links.Request.Create(
                actionTimeout: actionTimeout,
                addScriptTag: addScriptTag,
                addStyleTag: addStyleTag,
                allowRequestPattern: allowRequestPattern,
                allowResourceTypes: allowResourceTypes,
                authenticate: authenticate,
                bestAttempt: bestAttempt,
                cookies: cookies,
                emulateMediaType: emulateMediaType,
                excludeExternalLinks: excludeExternalLinks,
                gotoOptions: gotoOptions,
                html: html,
                rejectRequestPattern: rejectRequestPattern,
                rejectResourceTypes: rejectResourceTypes,
                setExtraHttpHeaders: setExtraHttpHeaders,
                setJavaScriptEnabled: setJavaScriptEnabled,
                url: url,
                userAgent: userAgent,
                viewport: viewport,
                visibleLinksOnly: visibleLinksOnly,
                waitForSelector: waitForSelector,
                waitForTimeout: waitForTimeout
            )
        )
    }
}
