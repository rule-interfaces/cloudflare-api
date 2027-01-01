#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.UpdateQueryId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.UpdateQueryId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.GetAccountIdDatasetId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.GetAccountIdDatasetId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.GetAccountIdEventId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.GetAccountIdEventId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Update.route", expected: 5) { Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Update.route) }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.UpdateRawId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.UpdateRawId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.GetAccountIdCategoryUuid.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.GetAccountIdCategoryUuid.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.List.route", expected: 3) { Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.List.route) }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Get.route) }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Catalog.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Catalog.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Delete.route", expected: 7) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.GetAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.GetAccountId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.GetAccountIdTemplateId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.GetAccountIdTemplateId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Replace.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches.Dismiss.route", expected: 6) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches.Dismiss.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches.Undismiss.route", expected: 6) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches.Undismiss.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Pdf.Get.route", expected: 7) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Pdf.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.GetAccountIdNoticeId.route", expected: 6) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.GetAccountIdNoticeId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Create.route", expected: 6) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.GetAccountIdNoticeIdLetterId.route", expected: 6) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.GetAccountIdNoticeIdLetterId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Delete.route", expected: 6) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.GetAccountId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.GetAccountId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.GetAccountIdNoticeId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.GetAccountIdNoticeId.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Replace.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.GetStream.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.GetStream.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.List.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Create.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Get.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Update.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Delete.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Search.route", expected: 4) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Search.route)
            }
            Self.record("CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.CreateMultipart.route", expected: 3) {
                Benchmark.consume(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.CreateMultipart.route)
            }
        }
    }
#endif
