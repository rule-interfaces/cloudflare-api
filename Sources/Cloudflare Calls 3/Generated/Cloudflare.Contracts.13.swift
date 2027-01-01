public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_15
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.BrowserRun {
    public struct Links: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var links: Cloudflare.Path.Account.BrowserRun.Links { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Links {
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Links.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        excludeExternalLinks: Bool? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Links.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        visibleLinksOnly: Bool? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostLinksBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.links.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Links.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Links.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRun {
    public struct Markdown: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var markdown: Cloudflare.Path.Account.BrowserRun.Markdown { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Markdown {
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Markdown.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Markdown.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostContentBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.markdown.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Markdown.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Markdown.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRun {
    public struct Pdf: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var pdf: Cloudflare.Path.Account.BrowserRun.Pdf { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Pdf {
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Pdf.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        pdfOptions: Cloudflare.PdfOptions2? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Pdf.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.browserRun.pdf.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Pdf.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Pdf.Request.Create(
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
                pdfOptions: pdfOptions,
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

extension Cloudflare.Path.Account.BrowserRun {
    public struct Recording: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var recording: Cloudflare.Path.Account.BrowserRun.Recording { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Recording {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun.Recording {
    public func callAsFunction(_ sessionId: String) -> Cloudflare.Path.Account.BrowserRun.Recording.Item { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRun.Recording.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetRecordingBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.recording.get(accountId: self.accountId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRun.Recording.Item {
    public struct Network: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun.Recording.Item {
    public var network: Cloudflare.Path.Account.BrowserRun.Recording.Item.Network { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRun.Recording.Item.Network {
    public func get(target: String, format: String? = nil) async throws(Cloudflare.Failure) -> [String: JSON] {
        try await self.contract.accounts.browserRun.recording.network.get(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts15.Accounts.BrowserRun.Recording.Network.Request.GetQuery(target: target, format: format)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public struct Scrape: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var scrape: Cloudflare.Path.Account.BrowserRun.Scrape { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Scrape {
    public func create(
        elements: [Cloudflare.Elements4],
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.scrape.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create(
                elements: elements,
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

extension Cloudflare.Path.Account.BrowserRun {
    public struct Screenshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var screenshot: Cloudflare.Path.Account.BrowserRun.Screenshot { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Screenshot {
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.RejectResourceTypes]? = nil,
        screenshotOptions: Cloudflare.ScreenshotOptions2? = nil,
        scrollPage: Bool? = nil,
        selector: String? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply2 {
        try await self.contract.accounts.browserRun.screenshot.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create(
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
                screenshotOptions: screenshotOptions,
                scrollPage: scrollPage,
                selector: selector,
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

extension Cloudflare.Path.Account.BrowserRun {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var script: Cloudflare.Path.Account.BrowserRun.Script { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Script {
    public func create(
        code: String,
        keepAlive: Int64? = nil,
        lab: Bool? = nil,
        recording: Bool? = nil,
        browser: String? = nil,
        library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create.Library? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.script.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Script.Request.CreateQuery(keepAlive: keepAlive, lab: lab, recording: recording, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create(code: code, library: library, timeout: timeout)
        ).body
    }

    public func createReply(
        code: String,
        keepAlive: Int64? = nil,
        lab: Bool? = nil,
        recording: Bool? = nil,
        browser: String? = nil,
        library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create.Library? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts15.Accounts.BrowserRun.Script.Reply.CreateHeaders, Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply> {
        try await self.contract.accounts.browserRun.script.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Script.Request.CreateQuery(keepAlive: keepAlive, lab: lab, recording: recording, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create(code: code, library: library, timeout: timeout)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRun.Script {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRun.Script {
    public func callAsFunction(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.BrowserRun.Script.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRun.Script.Item {
    public func update(
        code: String,
        library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update.Library? = nil,
        targetId: String? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.script.update(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update(code: code, library: library, targetId: targetId, timeout: timeout)
        ).body
    }

    public func updateReply(
        code: String,
        library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update.Library? = nil,
        targetId: String? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts15.Accounts.BrowserRun.Script.Reply.UpdateHeaders, Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply> {
        try await self.contract.accounts.browserRun.script.update(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update(code: code, library: library, targetId: targetId, timeout: timeout)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public struct Snapshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var snapshot: Cloudflare.Path.Account.BrowserRun.Snapshot { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Snapshot {
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        customAi: [Cloudflare.CustomAi]? = nil,
        elements: [Cloudflare.Elements4]? = nil,
        emulateMediaType: String? = nil,
        excludeExternalLinks: Bool? = nil,
        formats: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.Formats]? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        interestingOnly: Bool? = nil,
        pdfOptions: Cloudflare.PdfOptions2? = nil,
        prompt: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.RejectResourceTypes]? = nil,
        responseFormat: Cloudflare.ResponseFormat2? = nil,
        root: String? = nil,
        screenshotOptions: Cloudflare.ScreenshotOptions3? = nil,
        scrollPage: Bool? = nil,
        selector: String? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        visibleLinksOnly: Bool? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.snapshot.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create(
                actionTimeout: actionTimeout,
                addScriptTag: addScriptTag,
                addStyleTag: addStyleTag,
                allowRequestPattern: allowRequestPattern,
                allowResourceTypes: allowResourceTypes,
                authenticate: authenticate,
                bestAttempt: bestAttempt,
                cookies: cookies,
                customAi: customAi,
                elements: elements,
                emulateMediaType: emulateMediaType,
                excludeExternalLinks: excludeExternalLinks,
                formats: formats,
                gotoOptions: gotoOptions,
                html: html,
                interestingOnly: interestingOnly,
                pdfOptions: pdfOptions,
                prompt: prompt,
                rejectRequestPattern: rejectRequestPattern,
                rejectResourceTypes: rejectResourceTypes,
                responseFormat: responseFormat,
                root: root,
                screenshotOptions: screenshotOptions,
                scrollPage: scrollPage,
                selector: selector,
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

extension Cloudflare.Path.Account {
    public struct Browser: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var browser: Cloudflare.Path.Account.Browser { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Browser {
    public struct Watermarks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Browser {
    public var watermarks: Cloudflare.Path.Account.Browser.Watermarks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Browser.Watermarks {
    public func list(includeLogo: CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery.IncludeLogo? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ListWatermarksDeprecatedReply {
        try await self.contract.accounts.browser.watermarks.list(accountId: self.accountId, CloudflareContracts15.Accounts.Browser.Watermarks.Request.ListQuery(includeLogo: includeLogo))
    }

    public func create(
        metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create.Values.Metadata>,
        logo: HTTP.Body.Multipart.File? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply {
        try await self.contract.accounts.browser.watermarks.create(accountId: self.accountId, CloudflareContracts15.Accounts.Browser.Watermarks.Request.Create(metadata: metadata, logo: logo))
    }
}

extension Cloudflare.Path.Account.Browser {
    public struct Watermark: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Browser {
    public func watermark(_ watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Browser.Watermark {
        .init(contract: contract, accountId: accountId, watermarkId: watermarkId)
    }
}

extension Cloudflare.Path.Account.Browser.Watermark {
    public func get(includeLogo: CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery.IncludeLogo? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply {
        try await self.contract.accounts.browser.watermarks.get(
            accountId: self.accountId,
            watermarkId: self.watermarkId,
            CloudflareContracts15.Accounts.Browser.Watermarks.Request.GetQuery(includeLogo: includeLogo)
        )
    }

    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace.Values.Metadata>,
        logo: HTTP.Body.Multipart.File? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply {
        try await self.contract.accounts.browser.watermarks.replace(
            accountId: self.accountId,
            watermarkId: self.watermarkId,
            CloudflareContracts15.Accounts.Browser.Watermarks.Request.Replace(metadata: metadata, logo: logo)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteWatermarkDeprecatedReply {
        try await self.contract.accounts.browser.watermarks.delete(accountId: self.accountId, watermarkId: self.watermarkId)
    }
}
