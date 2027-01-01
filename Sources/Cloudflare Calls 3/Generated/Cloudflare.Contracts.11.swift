public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_14
public import Cloudflare_Contracts_15
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Markdown: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var markdown: Cloudflare.Path.Account.BrowserRendering.Markdown { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Markdown {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Markdown.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Markdown.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostContentBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.markdown.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Markdown.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Markdown.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Pdf: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var pdf: Cloudflare.Path.Account.BrowserRendering.Pdf { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Pdf {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Pdf.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        pdfOptions: Cloudflare.PdfOptions2? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Pdf.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.browserRendering.pdf.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Pdf.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Pdf.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Recording: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var recording: Cloudflare.Path.Account.BrowserRendering.Recording { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Recording {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Recording {
    public func callAsFunction(_ sessionId: String) -> Cloudflare.Path.Account.BrowserRendering.Recording.Item { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Recording.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetRecordingBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.recording.get(accountId: self.accountId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Recording.Item {
    public struct Network: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Recording.Item {
    public var network: Cloudflare.Path.Account.BrowserRendering.Recording.Item.Network { .init(contract: contract, accountId: accountId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Recording.Item.Network {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(target: String, format: String? = nil) async throws(Cloudflare.Failure) -> [String: JSON] {
        try await self.contract.accounts.browserRendering.recording.network.get(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Recording.Network.Request.GetQuery(target: target, format: format)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Scrape: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var scrape: Cloudflare.Path.Account.BrowserRendering.Scrape { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Scrape {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        elements: [Cloudflare.Elements4],
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Scrape.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Scrape.Request.Create.RejectResourceTypes]? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.scrape.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Scrape.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Scrape.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Screenshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var screenshot: Cloudflare.Path.Account.BrowserRendering.Screenshot { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Screenshot {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Screenshot.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Screenshot.Request.Create.RejectResourceTypes]? = nil,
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
        try await self.contract.accounts.browserRendering.screenshot.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Screenshot.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Screenshot.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var script: Cloudflare.Path.Account.BrowserRendering.Script { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Script {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        code: String,
        keepAlive: Int64? = nil,
        lab: Bool? = nil,
        recording: Bool? = nil,
        browser: String? = nil,
        library: CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Create.Library? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.script.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Script.Request.CreateQuery(keepAlive: keepAlive, lab: lab, recording: recording, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Create(code: code, library: library, timeout: timeout)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        code: String,
        keepAlive: Int64? = nil,
        lab: Bool? = nil,
        recording: Bool? = nil,
        browser: String? = nil,
        library: CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Create.Library? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.BrowserRendering.Script.Reply.CreateHeaders, Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply> {
        try await self.contract.accounts.browserRendering.script.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Script.Request.CreateQuery(keepAlive: keepAlive, lab: lab, recording: recording, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Create(code: code, library: library, timeout: timeout)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Script {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Script {
    public func callAsFunction(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.BrowserRendering.Script.Item {
        .init(contract: contract, accountId: accountId, sessionId: sessionId)
    }
}

extension Cloudflare.Path.Account.BrowserRendering.Script.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        code: String,
        library: CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Update.Library? = nil,
        targetId: String? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRendering.script.update(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Update(code: code, library: library, targetId: targetId, timeout: timeout)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        code: String,
        library: CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Update.Library? = nil,
        targetId: String? = nil,
        timeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts14.Accounts.BrowserRendering.Script.Reply.UpdateHeaders, Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply> {
        try await self.contract.accounts.browserRendering.script.update(
            accountId: self.accountId,
            sessionId: self.sessionId,
            CloudflareContracts14.Accounts.BrowserRendering.Script.Request.Update(code: code, library: library, targetId: targetId, timeout: timeout)
        )
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public struct Snapshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRendering {
    public var snapshot: Cloudflare.Path.Account.BrowserRendering.Snapshot { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRendering.Snapshot {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        customAi: [Cloudflare.CustomAi]? = nil,
        elements: [Cloudflare.Elements4]? = nil,
        emulateMediaType: String? = nil,
        excludeExternalLinks: Bool? = nil,
        formats: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.Formats]? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        interestingOnly: Bool? = nil,
        pdfOptions: Cloudflare.PdfOptions2? = nil,
        prompt: String? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.RejectResourceTypes]? = nil,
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
        try await self.contract.accounts.browserRendering.snapshot.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create(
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
    public struct BrowserRun: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var browserRun: Cloudflare.Path.Account.BrowserRun { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun {
    public struct AccessibilityTree: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var accessibilityTree: Cloudflare.Path.Account.BrowserRun.AccessibilityTree { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.AccessibilityTree {
    public func create(
        cacheTtl: Int64? = nil,
        browser: String? = nil,
        actionTimeout: Int64? = nil,
        addScriptTag: [Cloudflare.AddScriptTag]? = nil,
        addStyleTag: [Cloudflare.AddStyleTag]? = nil,
        allowRequestPattern: [String]? = nil,
        allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree.Request.Create.AllowResourceTypes]? = nil,
        authenticate: Cloudflare.Authenticate? = nil,
        bestAttempt: Bool? = nil,
        cookies: [Cloudflare.Cookies]? = nil,
        emulateMediaType: String? = nil,
        gotoOptions: Cloudflare.GotoOptions? = nil,
        html: String? = nil,
        interestingOnly: Bool? = nil,
        rejectRequestPattern: [String]? = nil,
        rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree.Request.Create.RejectResourceTypes]? = nil,
        root: String? = nil,
        setExtraHttpHeaders: [String: String]? = nil,
        setJavaScriptEnabled: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userAgent: String? = nil,
        viewport: Cloudflare.Viewport? = nil,
        waitForSelector: Cloudflare.WaitForSelector? = nil,
        waitForTimeout: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.accessibilityTree.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree.Request.CreateQuery(cacheTtl: cacheTtl, browser: browser),
            CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree.Request.Create(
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

extension Cloudflare.Path.Account.BrowserRun {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrowserRun {
    public var batch: Cloudflare.Path.Account.BrowserRun.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrowserRun.Batch {
    public func create(
        formats: [CloudflareContracts15.Accounts.BrowserRun.Batch.Request.Create.Formats],
        urls: [Cloudflare.Urls],
        browser: String? = nil,
        contentUse: CloudflareContracts15.Accounts.BrowserRun.Batch.Request.Create.ContentUse? = nil,
        crawlPurposes: [CloudflareContracts15.Accounts.BrowserRun.Batch.Request.Create.CrawlPurposes]? = nil,
        maxAge: Int64? = nil,
        options: Cloudflare.Options? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply {
        try await self.contract.accounts.browserRun.batch.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.BrowserRun.Batch.Request.Create(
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
