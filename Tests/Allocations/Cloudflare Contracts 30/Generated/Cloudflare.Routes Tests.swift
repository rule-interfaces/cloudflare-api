#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_30
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts30.Accounts.WaitingRooms.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.WaitingRooms.List.route) }
            Self.record("CloudflareContracts30.Accounts.Wallets.Activation.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Wallets.Activation.Create.route) }
            Self.record("CloudflareContracts30.Accounts.Warp.Hostnames.List.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Warp.Hostnames.List.route) }
            Self.record("CloudflareContracts30.Accounts.Warp.Hostnames.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Warp.Hostnames.Create.route) }
            Self.record("CloudflareContracts30.Accounts.Warp.Hostnames.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Warp.Hostnames.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Warp.Hostnames.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Warp.Hostnames.Update.route) }
            Self.record("CloudflareContracts30.Accounts.Warp.Hostnames.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Warp.Hostnames.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Configurations.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Configurations.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Configurations.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Configurations.Replace.route)
            }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Connections.List.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Connections.List.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Connectors.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Connectors.Get.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Failover.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Failover.Replace.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Hostnames.List.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Hostnames.List.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Hostnames.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Create.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Hostnames.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Get.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Hostnames.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Update.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Hostnames.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Token.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Token.Get.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.List.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Create.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Get.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Update.route) }
            Self.record("CloudflareContracts30.Accounts.WarpConnector.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.WarpConnector.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Concurrency.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Concurrency.List.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Concurrency.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Concurrency.Create.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Concurrency.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Concurrency.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Concurrency.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Concurrency.Update.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Concurrency.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Concurrency.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Settings.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Settings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Settings.Update.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Create.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Create.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Batch.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Batch.Create.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Events.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Events.Update.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Status.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Status.Update.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Step.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Step.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.List.route", expected: 5) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.List.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Create.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Instances.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Instances.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Versions.Dag.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Versions.Dag.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Versions.Graph.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Versions.Graph.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Versions.List.route", expected: 5) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Versions.List.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Versions.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Versions.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.List.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Replace.route) }
            Self.record("CloudflareContracts30.Accounts.Workflows.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Workflows.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Update.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Region.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Region.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Region.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Region.Replace.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Region.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Region.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Regions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Regions.List.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Resolve.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Resolve.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.List.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Create.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Update.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Delete.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Update.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Replace.route)
            }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Create.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Get.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Update.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Delete.route) }
            Self.record("CloudflareContracts30.Accounts.Zerotrust.Subnets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.Zerotrust.Subnets.List.route) }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Replace.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.GetAccountId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.GetAccountId.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.ReplaceAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.ReplaceAccountIdRequest.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.GetAccountIdBehaviorId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.GetAccountIdBehaviorId.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.ReplaceAccountIdBehaviorId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.ReplaceAccountIdBehaviorId.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.List.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Create.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Get.route) }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Replace.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Delete.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Get.route) }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Get.route)
            }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Get.route) }
            Self.record("CloudflareContracts30.Accounts.ZtRiskScoring.Reset.route", expected: 4) { Benchmark.consume(CloudflareContracts30.Accounts.ZtRiskScoring.Reset.route) }
            Self.record("CloudflareContracts30.Radar.AgentReadiness.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts30.Radar.AgentReadiness.Summary.Get.route) }
        }
    }
#endif
