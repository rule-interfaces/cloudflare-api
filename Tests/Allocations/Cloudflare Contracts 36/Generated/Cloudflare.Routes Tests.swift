#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_36
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts36.Zones.Analytics.Colos.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Analytics.Colos.List.route) }
            Self.record("CloudflareContracts36.Zones.Analytics.Dashboard.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Analytics.Dashboard.Get.route) }
            Self.record("CloudflareContracts36.Zones.Analytics.Latency.Colos.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Analytics.Latency.Colos.Get.route) }
            Self.record("CloudflareContracts36.Zones.Analytics.Latency.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Analytics.Latency.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Configuration.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Configuration.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Configuration.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Configuration.Replace.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.ListZoneIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.ListZoneIdQuery.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.UpdateZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.UpdateZoneIdRequest.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.ListZoneIdDiscoveryId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.ListZoneIdDiscoveryId.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.UpdateZoneIdDiscoveryId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.UpdateZoneIdDiscoveryId.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Discovery.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Discovery.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Create.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Replace.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Replace.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.Create.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.DeleteZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.DeleteZoneIdRequest.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.Replace.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.Update.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.User.DeleteZoneIdName.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.User.DeleteZoneIdName.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Labels.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Labels.List.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Item.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Item.Create.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Labels.CreateZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.CreateZoneIdRequest.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Labels.ReplaceZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.ReplaceZoneIdRequest.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Labels.DeleteZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.DeleteZoneIdRequest.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Labels.CreateZoneIdOperationId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.CreateZoneIdOperationId.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Labels.ReplaceZoneIdOperationId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.ReplaceZoneIdOperationId.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Labels.DeleteZoneIdOperationId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.DeleteZoneIdOperationId.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Update.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Get.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Replace.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.List.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Create.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.DeleteZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.DeleteZoneIdRequest.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Operations.DeleteZoneIdOperationId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Operations.DeleteZoneIdOperationId.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Schemas.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Schemas.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Get.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Replace.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Update.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.List.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.List.route)
            }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.List.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Create.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Get.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Update.route) }
            Self.record("CloudflareContracts36.Zones.ApiGateway.UserSchemas.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Delete.route) }
            Self.record("CloudflareContracts36.Zones.Argo.SmartRouting.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Argo.SmartRouting.Get.route) }
            Self.record("CloudflareContracts36.Zones.Argo.SmartRouting.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Argo.SmartRouting.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts36.Zones.Argo.TieredCaching.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Argo.TieredCaching.Get.route) }
            Self.record("CloudflareContracts36.Zones.Argo.TieredCaching.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Argo.TieredCaching.Update.route) }
            Self.record("CloudflareContracts36.Zones.AvailablePlans.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.AvailablePlans.List.route) }
            Self.record("CloudflareContracts36.Zones.AvailablePlans.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.AvailablePlans.Get.route) }
            Self.record("CloudflareContracts36.Zones.AvailableRatePlans.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.AvailableRatePlans.List.route) }
            Self.record("CloudflareContracts36.Zones.BotManagement.Feedback.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.BotManagement.Feedback.List.route) }
            Self.record("CloudflareContracts36.Zones.BotManagement.Feedback.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.BotManagement.Feedback.Create.route) }
            Self.record("CloudflareContracts36.Zones.BotManagement.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.BotManagement.Get.route) }
            Self.record("CloudflareContracts36.Zones.BotManagement.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.BotManagement.Replace.route) }
            Self.record("CloudflareContracts36.Zones.Cache.CacheReserve.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Cache.CacheReserve.Get.route) }
            Self.record("CloudflareContracts36.Zones.Cache.CacheReserve.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Cache.CacheReserve.Update.route) }
            Self.record("CloudflareContracts36.Zones.Cache.CacheReserveClear.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.Cache.CacheReserveClear.Get.route) }
            Self.record("CloudflareContracts36.Zones.Cache.CacheReserveClear.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.Cache.CacheReserveClear.Create.route) }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Update.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Delete.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Get.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.GetZoneId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.GetZoneId.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Create.route) }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Update.route) }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.GetZoneIdOriginIp.route", expected: 5) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.GetZoneIdOriginIp.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.OriginCloudRegions.Delete.route", expected: 5) { Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginCloudRegions.Delete.route) }
            Self.record("CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Get.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Replace.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.RegionalTieredCache.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.Cache.RegionalTieredCache.Get.route) }
            Self.record("CloudflareContracts36.Zones.Cache.RegionalTieredCache.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts36.Zones.Cache.RegionalTieredCache.Update.route) }
            Self.record("CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Get.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Create.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Update.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Delete.route)
            }
            Self.record("CloudflareContracts36.Zones.Cache.Variants.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Cache.Variants.Get.route) }
            Self.record("CloudflareContracts36.Zones.Cache.Variants.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Cache.Variants.Update.route) }
            Self.record("CloudflareContracts36.Zones.Cache.Variants.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.Cache.Variants.Delete.route) }
            Self.record("CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Get.route)
            }
            Self.record("CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Replace.route)
            }
            Self.record("CloudflareContracts36.Zones.ClientCertificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ClientCertificates.List.route) }
            Self.record("CloudflareContracts36.Zones.ClientCertificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ClientCertificates.Create.route) }
            Self.record("CloudflareContracts36.Zones.ClientCertificates.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ClientCertificates.Get.route) }
            Self.record("CloudflareContracts36.Zones.ClientCertificates.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ClientCertificates.Update.route) }
            Self.record("CloudflareContracts36.Zones.ClientCertificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts36.Zones.ClientCertificates.Delete.route) }
        }
    }
#endif
