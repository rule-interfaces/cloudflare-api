#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_14
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts14.Accounts.Billing.BadDebt.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.BadDebt.Get.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Credits.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Credits.Get.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.History.List.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.History.List.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Profile.PaymentMethod.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts14.Accounts.Billing.Profile.PaymentMethod.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.Billing.Profile.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Profile.Get.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Profile.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Profile.Create.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Profile.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Profile.Replace.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Profile.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Profile.Update.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Profile.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Profile.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.Activity.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.List.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.Create.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.Get.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.Replace.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.SpendPolicies.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.SpendPolicies.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.UnpaidInvoice.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.UnpaidInvoice.Get.route) }
            Self.record("CloudflareContracts14.Accounts.Billing.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.Billing.Usage.List.route) }
            Self.record("CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Alerts.Clear.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Alerts.Clear.Update.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Alerts.Refute.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Alerts.Refute.Update.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Alerts.Verify.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Alerts.Verify.Update.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Alerts.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Alerts.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Alerts.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Alerts.Update.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Brands.Patterns.Delete.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Brands.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Brands.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Brands.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Brands.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Brands.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Brands.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Clear.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Clear.Update.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.DomainInfo.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.DomainInfo.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.LogoMatches.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.LogoMatches.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Logos.GetAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Logos.GetAccountId.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Logos.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Logos.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Logos.GetAccountIdLogoId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Logos.GetAccountIdLogoId.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Logos.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Logos.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Matches.List.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Matches.List.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Matches.Dismiss.route", expected: 6) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Matches.Dismiss.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Matches.Undismiss.route", expected: 6) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Matches.Undismiss.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Update.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Queries.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Queries.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts14.Accounts.BrandProtection.RecentSubmissions.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.RecentSubmissions.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Refute.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Refute.Update.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.ScanLogo.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.ScanLogo.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.ScanPage.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.ScanPage.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Search.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Search.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.SubmissionInfo.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.SubmissionInfo.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Submit.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Submit.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.TotalQueries.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.TotalQueries.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.TrackedDomains.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.TrackedDomains.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.UrlInfo.List.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.UrlInfo.List.route) }
            Self.record("CloudflareContracts14.Accounts.BrandProtection.Verify.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrandProtection.Verify.Update.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Replace.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserExtension.Config.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserExtension.Config.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Replace.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Delete.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Batch.Records.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Batch.Records.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Batch.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Batch.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Batch.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Batch.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Batch.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Batch.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Content.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Content.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Crawl.Records.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Records.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Crawl.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Crawl.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Crawl.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Delete.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Activate.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Activate.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Close.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Close.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.List.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.New.Replace.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ProtocolValue.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ProtocolValue.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Version.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.Version.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ListSessionId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Json.ListSessionId.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.Delete.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.LiveView.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Browser.LiveView.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.List.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Devtools.Session.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Json.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Json.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Links.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Links.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Markdown.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Markdown.Create.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Pdf.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Pdf.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Recording.Network.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Recording.Network.Get.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Recording.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Recording.Get.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Scrape.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Scrape.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Screenshot.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Screenshot.Create.route)
            }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Script.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Script.Create.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Script.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Script.Update.route) }
            Self.record("CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Create.route)
            }
        }
    }
#endif
