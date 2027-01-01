#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_41
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts41.Zones.Settings.Aegis.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Aegis.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Aegis.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Aegis.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Aegis.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Aegis.Delete.route) }
            Self.record("CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.BinaryAst.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.BinaryAst.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.BinaryAst.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.BinaryAst.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.Fonts.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Fonts.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Fonts.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Fonts.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Replace.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.H2Prioritization.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.H2Prioritization.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.H2Prioritization.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.H2Prioritization.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.ImageResizing.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.ImageResizing.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.ImageResizing.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.ImageResizing.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Nel.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Nel.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Nel.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Nel.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.OhttpGateway.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.OhttpGateway.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.OhttpGateway.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.OhttpGateway.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Settings.OhttpGateway.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.OhttpGateway.Delete.route) }
            Self.record("CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Replace.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Delete.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.Rum.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Rum.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Rum.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Rum.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.SpeedBrain.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.SpeedBrain.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.SpeedBrain.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.SpeedBrain.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.SslAutomaticMode.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.SslAutomaticMode.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.SslAutomaticMode.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.SslAutomaticMode.Update.route) }
            Self.record("CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.TransformationsC2pa.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.TransformationsC2pa.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.TransformationsC2pa.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.TransformationsC2pa.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.TransformationsConfig.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.TransformationsConfig.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.TransformationsConfig.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.TransformationsConfig.Update.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Config.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Config.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Config.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Config.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Default.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Default.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Export.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Export.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.History.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.History.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.History.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.History.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Publish.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Publish.Create.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Workflow.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Workflow.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Zaraz.Workflow.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Zaraz.Workflow.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Settings.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.List.route) }
            Self.record("CloudflareContracts41.Zones.Settings.UpdateZoneIdRequest.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Settings.UpdateZoneIdRequest.route) }
            Self.record("CloudflareContracts41.Zones.Settings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.Get.route) }
            Self.record("CloudflareContracts41.Zones.Settings.UpdateZoneIdSettingId.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Settings.UpdateZoneIdSettingId.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Get.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Create.route)
            }
            Self.record("CloudflareContracts41.Zones.SmartShield.Healthchecks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Healthchecks.List.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Healthchecks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Healthchecks.Create.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Healthchecks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Healthchecks.Get.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Healthchecks.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Healthchecks.Replace.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Healthchecks.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Healthchecks.Update.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Healthchecks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Healthchecks.Delete.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Get.route) }
            Self.record("CloudflareContracts41.Zones.SmartShield.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SmartShield.Update.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.SnippetRules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.SnippetRules.List.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.SnippetRules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.SnippetRules.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.SnippetRules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.SnippetRules.Delete.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.Content.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.Content.Get.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.List.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.Get.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Snippets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.Snippets.Delete.route) }
            Self.record("CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.List.route)
            }
            Self.record("CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Get.route)
            }
            Self.record("CloudflareContracts41.Zones.Spectrum.Apps.GetZoneIdQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Apps.GetZoneIdQuery.route) }
            Self.record("CloudflareContracts41.Zones.Spectrum.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Apps.Create.route) }
            Self.record("CloudflareContracts41.Zones.Spectrum.Apps.GetZoneIdAppId.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Apps.GetZoneIdAppId.route) }
            Self.record("CloudflareContracts41.Zones.Spectrum.Apps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Apps.Replace.route) }
            Self.record("CloudflareContracts41.Zones.Spectrum.Apps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Apps.Delete.route) }
            Self.record("CloudflareContracts41.Zones.Spectrum.Protocols.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.Spectrum.Protocols.List.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Availabilities.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Availabilities.Get.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Pages.Tests.List.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.List.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Create.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Delete.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Pages.Tests.Get.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Pages.Trend.Get.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Pages.List.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Pages.List.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Schedule.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Schedule.Get.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Schedule.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Schedule.Update.route) }
            Self.record("CloudflareContracts41.Zones.SpeedApi.Schedule.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts41.Zones.SpeedApi.Schedule.Delete.route) }
        }
    }
#endif
