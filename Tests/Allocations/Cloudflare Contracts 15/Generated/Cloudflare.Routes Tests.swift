#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_15
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.AccessibilityTree.Create.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Batch.Records.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Batch.Records.Get.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Batch.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Batch.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Batch.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Batch.Get.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Batch.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Batch.Delete.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Content.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Content.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Crawl.Records.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Crawl.Records.Get.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Crawl.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Crawl.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Crawl.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Crawl.Get.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Crawl.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Crawl.Delete.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.Activate.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.Activate.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.Close.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.Close.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.List.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.List.List.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.List.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.List.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.New.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.New.Replace.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.ProtocolValue.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.ProtocolValue.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.Version.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.Version.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.ListSessionId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Json.ListSessionId.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Create.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.Delete.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.LiveView.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Browser.LiveView.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Session.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Session.List.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Devtools.Session.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Devtools.Session.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Json.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Json.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Links.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Links.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Markdown.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Markdown.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Pdf.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Pdf.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Recording.Network.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Recording.Network.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Recording.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Recording.Get.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Scrape.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Scrape.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Screenshot.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Screenshot.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Script.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Script.Create.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Script.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Script.Update.route) }
            Self.record("CloudflareContracts15.Accounts.BrowserRun.Snapshot.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.BrowserRun.Snapshot.Create.route) }
            Self.record("CloudflareContracts15.Accounts.Browser.Watermarks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Browser.Watermarks.List.route) }
            Self.record("CloudflareContracts15.Accounts.Browser.Watermarks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Browser.Watermarks.Create.route) }
            Self.record("CloudflareContracts15.Accounts.Browser.Watermarks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Browser.Watermarks.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Browser.Watermarks.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Browser.Watermarks.Replace.route) }
            Self.record("CloudflareContracts15.Accounts.Browser.Watermarks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Browser.Watermarks.Delete.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Account.Limits.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Account.Limits.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Builds.Latest.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Builds.Latest.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Builds.Cancel.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Builds.Cancel.Replace.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Builds.Logs.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Builds.Logs.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Builds.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Builds.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Builds.GetAccountIdBuildUuid.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Builds.GetAccountIdBuildUuid.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Repos.Connections.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Repos.Connections.Replace.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Repos.Connections.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Repos.Connections.Delete.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Tokens.List.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Tokens.List.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Tokens.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Tokens.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts15.Accounts.Builds.Tokens.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Tokens.Delete.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Get.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Update.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Delete.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.Create.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.Update.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.Delete.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.Builds.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.Builds.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Triggers.PurgeBuildCache.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Triggers.PurgeBuildCache.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Builds.List.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Builds.List.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Builds.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Builds.Create.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Builds.Retry.route", expected: 5) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Builds.Retry.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Triggers.List.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Triggers.List.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.List.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Create.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Replace.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Delete.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.List.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Create.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Previews.List.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Previews.List.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Previews.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Previews.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Previews.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Previews.Update.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Create.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Get.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Update.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.Delete.route) }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.MigrateToPreviews.route", expected: 4) {
                Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.MigrateToPreviews.route)
            }
            Self.record("CloudflareContracts15.Accounts.Builds.Workers.PurgeBuildCache.route", expected: 4) { Benchmark.consume(CloudflareContracts15.Accounts.Builds.Workers.PurgeBuildCache.route) }
            Self.record("CloudflareContracts15.Accounts.Bulk.Subscriptions.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts15.Accounts.Bulk.Subscriptions.Create.route) }
        }
    }
#endif
