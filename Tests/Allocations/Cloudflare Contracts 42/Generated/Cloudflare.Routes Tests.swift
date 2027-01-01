#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_42
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Get.route) }
            Self.record("CloudflareContracts42.Ai.Catalog.Models.Cf.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Ai.Catalog.Models.Cf.Get.route) }
            Self.record("CloudflareContracts42.Ai.Catalog.Models.Schema.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Ai.Catalog.Models.Schema.Get.route) }
            Self.record("CloudflareContracts42.Ai.Catalog.Models.List.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Ai.Catalog.Models.List.route) }
            Self.record("CloudflareContracts42.Ai.Catalog.Models.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Ai.Catalog.Models.Get.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.Introspection.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.Introspection.Get.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.Get.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.GetStream.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.GetStream.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.Create.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.CreateStream.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.CreateStream.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.CreateText.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.CreateText.route) }
            Self.record("CloudflareContracts42.Analytics.Sql.CreateTextStream.route", expected: 2) { Benchmark.consume(CloudflareContracts42.Analytics.Sql.CreateTextStream.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.Analyze.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.Analyze.Create.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Create.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.CertificatePacks.Quota.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.CertificatePacks.Quota.Get.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.CertificatePacks.List.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.CertificatePacks.List.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.CertificatePacks.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.CertificatePacks.Get.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.CertificatePacks.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.CertificatePacks.Update.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.CertificatePacks.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.CertificatePacks.Delete.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.Recommendation.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.Recommendation.Get.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.Universal.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.Universal.Settings.Get.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.Universal.Settings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.Universal.Settings.Update.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.Verification.List.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.Verification.List.route) }
            Self.record("CloudflareContracts42.Zones.Ssl.Verification.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Ssl.Verification.Update.route) }
            Self.record("CloudflareContracts42.Zones.Stream.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Stream.Usage.List.route) }
            Self.record("CloudflareContracts42.Zones.Subscription.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscription.Get.route) }
            Self.record("CloudflareContracts42.Zones.Subscription.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscription.Create.route) }
            Self.record("CloudflareContracts42.Zones.Subscription.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscription.Replace.route) }
            Self.record("CloudflareContracts42.Zones.Subscription.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscription.Delete.route) }
            Self.record("CloudflareContracts42.Zones.Subscriptions.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscriptions.Create.route) }
            Self.record("CloudflareContracts42.Zones.Subscriptions.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscriptions.Replace.route) }
            Self.record("CloudflareContracts42.Zones.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Subscriptions.Delete.route) }
            Self.record("CloudflareContracts42.Zones.Tags.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Tags.Get.route) }
            Self.record("CloudflareContracts42.Zones.Tags.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Tags.Replace.route) }
            Self.record("CloudflareContracts42.Zones.Tags.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Tags.Delete.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Replace.route)
            }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Update.route)
            }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.List.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.List.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.Create.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.Get.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.Update.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Config.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Config.Delete.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Create.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Update.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Create.route)
            }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.List.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.List.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Create.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Get.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Update.route", expected: 5) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Update.route) }
            Self.record("CloudflareContracts42.Zones.TokenValidation.Rules.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.TokenValidation.Rules.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts42.Zones.UrlNormalization.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.UrlNormalization.Get.route) }
            Self.record("CloudflareContracts42.Zones.UrlNormalization.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.UrlNormalization.Replace.route) }
            Self.record("CloudflareContracts42.Zones.UrlNormalization.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.UrlNormalization.Delete.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Preview.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Preview.Create.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Settings.Get.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Settings.Replace.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Settings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Settings.Update.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.Details.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.Details.Get.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.List.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.List.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.Create.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.Get.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.Replace.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.Update.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Events.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Events.Delete.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Rules.List.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Rules.List.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Rules.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Rules.Create.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Rules.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Rules.Replace.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Rules.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Rules.Update.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Rules.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Rules.Delete.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Status.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Status.Get.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.List.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.List.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Create.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Get.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Replace.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Update.route) }
            Self.record("CloudflareContracts42.Zones.WaitingRooms.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.WaitingRooms.Delete.route) }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.GetZoneIdIdentifier.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.GetZoneIdIdentifier.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Create.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.GetZoneIdIdentifierContentListEntryIdentifier.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.GetZoneIdIdentifierContentListEntryIdentifier.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Replace.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Delete.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Get.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Replace.route)
            }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.List.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.List.route) }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.Create.route) }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.Get.route) }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.Update.route) }
            Self.record("CloudflareContracts42.Zones.Web3.Hostnames.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Web3.Hostnames.Delete.route) }
            Self.record("CloudflareContracts42.Zones.Workers.Routes.List.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Workers.Routes.List.route) }
            Self.record("CloudflareContracts42.Zones.Workers.Routes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Workers.Routes.Create.route) }
            Self.record("CloudflareContracts42.Zones.Workers.Routes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Workers.Routes.Get.route) }
            Self.record("CloudflareContracts42.Zones.Workers.Routes.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Workers.Routes.Replace.route) }
            Self.record("CloudflareContracts42.Zones.Workers.Routes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts42.Zones.Workers.Routes.Delete.route) }
        }
    }
#endif
