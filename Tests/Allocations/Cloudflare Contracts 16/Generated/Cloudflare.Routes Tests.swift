#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_16
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Create.route)
            }
            Self.record("CloudflareContracts16.Accounts.Calls.Apps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.Apps.List.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.Apps.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.Apps.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.Apps.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.Apps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.Apps.Replace.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.Apps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.Apps.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.TurnKeys.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.TurnKeys.List.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.TurnKeys.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.TurnKeys.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.TurnKeys.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.TurnKeys.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.TurnKeys.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.TurnKeys.Replace.route) }
            Self.record("CloudflareContracts16.Accounts.Calls.TurnKeys.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Calls.TurnKeys.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Configurations.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Configurations.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Configurations.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Configurations.Replace.route)
            }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Configurations.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Configurations.Delete.route)
            }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Connections.List.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Connections.List.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Connections.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Connections.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Connectors.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Connectors.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Token.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Token.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.List.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Create.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Update.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.CfdTunnel.Management.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CfdTunnel.Management.route) }
            Self.record("CloudflareContracts16.Accounts.Challenges.Widgets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Challenges.Widgets.List.route) }
            Self.record("CloudflareContracts16.Accounts.Challenges.Widgets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Challenges.Widgets.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Challenges.Widgets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Challenges.Widgets.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Challenges.Widgets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Challenges.Widgets.Replace.route) }
            Self.record("CloudflareContracts16.Accounts.Challenges.Widgets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Challenges.Widgets.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Challenges.Widgets.RotateSecret.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Challenges.Widgets.RotateSecret.route)
            }
            Self.record("CloudflareContracts16.Accounts.Cni.Cnis.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Cnis.List.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Cnis.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Cnis.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Cnis.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Cnis.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Cnis.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Cnis.Replace.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Cnis.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Cnis.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Default.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Default.Get.route)
            }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.Status.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.Status.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.List.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Interconnects.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Interconnects.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Settings.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Settings.Replace.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Slots.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Slots.List.route) }
            Self.record("CloudflareContracts16.Accounts.Cni.Slots.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Cni.Slots.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Connectivity.Directory.Services.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts16.Accounts.Connectivity.Directory.Services.List.route)
            }
            Self.record("CloudflareContracts16.Accounts.Connectivity.Directory.Services.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Create.route)
            }
            Self.record("CloudflareContracts16.Accounts.Connectivity.Directory.Services.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Get.route)
            }
            Self.record("CloudflareContracts16.Accounts.Connectivity.Directory.Services.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Replace.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts16.Accounts.Connectivity.Directory.Services.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Delete.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Instances.GetAccountIdApplicationIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Instances.GetAccountIdApplicationIdQuery.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Instances.GetAccountIdApplicationIdInstanceId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Instances.GetAccountIdApplicationIdInstanceId.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.List.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Versions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Versions.List.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.List.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Update.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Applications.Rollouts.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.Applications.Rollouts.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.ImagePreparations.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.ImagePreparations.Create.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Registries.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Registries.List.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Registries.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Registries.Create.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Registries.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Registries.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Registries.Credentials.route", expected: 4) {
                Benchmark.consume(CloudflareContracts16.Accounts.Containers.Registries.Credentials.route)
            }
            Self.record("CloudflareContracts16.Accounts.Containers.Snapshots.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Snapshots.List.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Snapshots.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Snapshots.Get.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Snapshots.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Snapshots.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.Containers.Usage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.Containers.Usage.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CustomCsrs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomCsrs.List.route) }
            Self.record("CloudflareContracts16.Accounts.CustomCsrs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomCsrs.Create.route) }
            Self.record("CloudflareContracts16.Accounts.CustomCsrs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomCsrs.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CustomCsrs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomCsrs.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.CustomNs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomNs.List.route) }
            Self.record("CloudflareContracts16.Accounts.CustomNs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomNs.Create.route) }
            Self.record("CloudflareContracts16.Accounts.CustomNs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomNs.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Assets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Assets.List.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Assets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Assets.Create.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Assets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Assets.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Assets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Assets.Replace.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Assets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Assets.Delete.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Create.route)
            }
            Self.record("CloudflareContracts16.Accounts.CustomPages.List.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.List.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Get.route) }
            Self.record("CloudflareContracts16.Accounts.CustomPages.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts16.Accounts.CustomPages.Replace.route) }
        }
    }
#endif
