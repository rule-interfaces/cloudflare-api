#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_24
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts24.Accounts.One.Applications.AuthMethods.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.One.Applications.AuthMethods.List.route)
            }
            Self.record("CloudflareContracts24.Accounts.One.Applications.SetupFlows.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.One.Applications.SetupFlows.List.route)
            }
            Self.record("CloudflareContracts24.Accounts.One.Applications.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Applications.List.route) }
            Self.record("CloudflareContracts24.Accounts.One.Applications.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Applications.Get.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.OauthApps.GlobalGrants.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.OauthApps.GlobalGrants.List.route)
            }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users.List.route)
            }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.OauthApps.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.OauthApps.Get.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.List.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.Create.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.Get.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.Update.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.Pause.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.Pause.route) }
            Self.record("CloudflareContracts24.Accounts.One.Integrations.Resume.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.One.Integrations.Resume.route) }
            Self.record("CloudflareContracts24.Accounts.One.OauthApps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.One.OauthApps.List.route) }
            Self.record("CloudflareContracts24.Accounts.Organizations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Organizations.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Delete.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.List.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Delete.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Retry.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Retry.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Deployments.Rollback.route", expected: 5) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Rollback.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Domains.List.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Domains.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Domains.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Domains.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Domains.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Domains.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Domains.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Domains.Update.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Domains.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Domains.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Source.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Source.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Source.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Source.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Update.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pages.Projects.PurgeBuildCache.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pages.Projects.PurgeBuildCache.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Get.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Delete.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Crawlers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Crawlers.Get.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Delete.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.SignatureLink.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.SignatureLink.Get.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.Terms.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.Terms.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Update.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Replace.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Update.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Get.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Deals.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Deals.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Deals.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Deals.Create.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Deals.GetAccountIdDealId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Deals.GetAccountIdDealId.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Deals.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Deals.Update.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Publisher.Configuration.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Publisher.Configuration.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Replace.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Get.route)
            }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.Publishers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.Publishers.Get.route) }
            Self.record("CloudflareContracts24.Accounts.PayPerUse.UsageReports.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PayPerUse.UsageReports.Create.route) }
            Self.record("CloudflareContracts24.Accounts.PaymentMethods.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PaymentMethods.List.route) }
            Self.record("CloudflareContracts24.Accounts.PaymentMethods.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PaymentMethods.Create.route) }
            Self.record("CloudflareContracts24.Accounts.PaymentMethods.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PaymentMethods.Get.route) }
            Self.record("CloudflareContracts24.Accounts.PaymentMethods.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PaymentMethods.Replace.route) }
            Self.record("CloudflareContracts24.Accounts.PaymentMethods.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.PaymentMethods.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.PaymentMethods.SetAsDefault.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.PaymentMethods.SetAsDefault.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Create.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Ownership.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Ownership.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Ownership.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Ownership.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Ownership.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Ownership.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Download.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Download.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Stop.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Stop.Replace.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.UpdateTables.route", expected: 4) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.UpdateTables.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pcaps.Download.Get.reply", expected: 1) { Benchmark.consume(CloudflareContracts24.Accounts.Pcaps.Download.Get.reply) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Sinks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Update.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Streams.List.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Streams.List.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Streams.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Streams.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Get.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Streams.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Update.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.Streams.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.Streams.Delete.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Create.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts24.Accounts.Pipelines.GetAccountIdQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.GetAccountIdQuery.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.Create.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.GetAccountIdPipelineName.route", expected: 3) {
                Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.GetAccountIdPipelineName.route)
            }
            Self.record("CloudflareContracts24.Accounts.Pipelines.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.Replace.route) }
            Self.record("CloudflareContracts24.Accounts.Pipelines.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts24.Accounts.Pipelines.Delete.route) }
        }
    }
#endif
