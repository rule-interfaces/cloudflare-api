#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.List.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Delete.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.List.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Events.Graphql.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Events.Graphql.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Constants.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Constants.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Update.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Delete.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.GetAccountIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.GetAccountIdPriorityId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.GetAccountIdPriorityId.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.List.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Update.route", expected: 6) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Update.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Delete.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Quota.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Quota.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.GetAccountIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.GetAccountIdPriorityId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.GetAccountIdPriorityId.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Delete.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Download.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Download.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.GetAccountIdProjectTypeRequestIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.GetAccountIdProjectTypeRequestIdQuery.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.GetAccountIdProjectTypeRequestIdMessageId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.GetAccountIdProjectTypeRequestIdMessageId.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.List.route", expected: 3) { Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.List.route) }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Get.route) }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Create.route) }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Run.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Run.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tags.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tags.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tags.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tags.Delete.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.GetAccountIdQuery.route", expected: 9) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.UpdateAccountIdRequest.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.GetAccountIdArticleId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.GetAccountIdArticleId.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.UpdateAccountIdArticleId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.UpdateAccountIdArticleId.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reprocess.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reprocess.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tag.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tag.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Update.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Delete.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Get.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Replace.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Create.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.GetAccountIdSkillId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.GetAccountIdSkillId.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Update.route)
            }
            Self.record("CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Delete.route)
            }
        }
    }
#endif
