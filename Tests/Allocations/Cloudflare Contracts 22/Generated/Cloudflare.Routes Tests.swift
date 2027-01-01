#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_22
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.References.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.References.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Get.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Replace.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Update.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Delete.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.References.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.References.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.List.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Create.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Replace.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Update.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Monitors.Preview.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Preview.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.Health.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.Health.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.References.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.References.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.List.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.Create.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.UpdateAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.UpdateAccountIdQuery.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.Replace.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.UpdateAccountIdPoolId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.UpdateAccountIdPoolId.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Pools.Preview.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Pools.Preview.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Preview.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Preview.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Regions.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Regions.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Regions.GetAccountIdRegionId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Regions.GetAccountIdRegionId.route)
            }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Search.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Search.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Usage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Usage.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.List.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Create.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Get.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Replace.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Update.route) }
            Self.record("CloudflareContracts22.Accounts.LoadBalancers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.LoadBalancers.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Datasets.Fields.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Datasets.Fields.Get.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Datasets.Jobs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Datasets.Jobs.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Jobs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Jobs.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Jobs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Jobs.Create.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Jobs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Jobs.Get.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Jobs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Jobs.Replace.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Jobs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Jobs.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logpush.Ownership.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Ownership.Create.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Content.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Content.Get.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Versions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Versions.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Get.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Replace.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Transformers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Transformers.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logpush.Validate.Destination.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Validate.Destination.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logpush.Validate.Origin.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logpush.Validate.Origin.Create.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Audit.ProductCategories.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logs.Audit.ProductCategories.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logs.Audit.History.List.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Audit.History.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Audit.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Audit.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Get.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Create.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Available.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Available.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Datasets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Create.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Get.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Replace.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Delete.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.List.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.List.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Create.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.List.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.List.Get.route) }
            Self.record("CloudflareContracts22.Accounts.Logs.Retrieve.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts22.Accounts.Logs.Retrieve.Get.route) }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans.Report.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans.Report.Get.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Get.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Token.route", expected: 5) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Token.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Report.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Report.Get.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.List.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Create.route)
            }
            Self.record("CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Get.route)
            }
        }
    }
#endif
