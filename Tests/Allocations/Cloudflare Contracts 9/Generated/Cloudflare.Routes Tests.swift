#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_9
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Realtime.SfuApps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.SfuApps.List.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.SfuApps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.SfuApps.Create.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.SfuApps.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.SfuApps.Get.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.SfuApps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.SfuApps.Replace.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.SfuApps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.SfuApps.Delete.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.TurnKeys.List.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.TurnKeys.List.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.TurnKeys.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.TurnKeys.Create.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.TurnKeys.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.TurnKeys.Get.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.TurnKeys.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.TurnKeys.Replace.route) }
            Self.record("CloudflareContracts9.Accounts.Realtime.TurnKeys.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Realtime.TurnKeys.Delete.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.AccountSettings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.AccountSettings.Get.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.AccountSettings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.AccountSettings.Replace.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Assets.Upload.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Assets.Upload.Create.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Replace.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Replace.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.ReplaceAccountIdDispatchNamespaceScriptNameRequest.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.ReplaceAccountIdDispatchNamespaceScriptNameRequest.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.ReplaceAccountIdDispatchNamespaceScriptNameTag.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.ReplaceAccountIdDispatchNamespaceScriptNameTag.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.DeleteAccountIdDispatchNamespaceQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.DeleteAccountIdDispatchNamespaceQuery.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Replace.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.DeleteAccountIdDispatchNamespaceScriptName.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.DeleteAccountIdDispatchNamespaceScriptName.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.AssetsUploadSession.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.AssetsUploadSession.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.ReplaceJavascript.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.ReplaceJavascript.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.ReplaceJavascriptScriptName.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.ReplaceJavascriptScriptName.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Get.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Replace.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Domains.List.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Domains.List.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Domains.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Domains.Replace.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Domains.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Domains.Get.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Domains.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Domains.Delete.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Destinations.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Destinations.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Destinations.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Destinations.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Destinations.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Destinations.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Destinations.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.GetAccountIdAutomationId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.GetAccountIdAutomationId.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Replace.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Issues.NotificationRuns.route", expected: 4) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Issues.NotificationRuns.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Queries.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Queries.List.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Queries.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Queries.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Queries.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Queries.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Queries.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Queries.Update.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Queries.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Queries.Delete.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Get.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Create.route)
            }
            Self.record("CloudflareContracts9.Accounts.Workers.Observability.Usage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Observability.Usage.Get.route) }
            Self.record("CloudflareContracts9.Accounts.Workers.Placement.Regions.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts9.Accounts.Workers.Placement.Regions.Get.route) }
        }
    }
#endif
