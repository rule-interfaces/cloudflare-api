#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_28
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Logs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Logs.List.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.List.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Jobs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Jobs.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Replace.route)
            }
            Self.record("CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Replace.route)
            }
            Self.record("CloudflareContracts28.Accounts.SsoConnectors.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.SsoConnectors.List.route) }
            Self.record("CloudflareContracts28.Accounts.SsoConnectors.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.SsoConnectors.Create.route) }
            Self.record("CloudflareContracts28.Accounts.SsoConnectors.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.SsoConnectors.Get.route) }
            Self.record("CloudflareContracts28.Accounts.SsoConnectors.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.SsoConnectors.Update.route) }
            Self.record("CloudflareContracts28.Accounts.SsoConnectors.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.SsoConnectors.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.SsoConnectors.BeginVerification.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.SsoConnectors.BeginVerification.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Create.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Create.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Replace.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.DeleteNamespaceId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.DeleteNamespaceId.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.List.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Get.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Get.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Replace.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Delete.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.ReplaceBytes.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.ReplaceBytes.route)
            }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.List.route) }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Clip.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Clip.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Copy.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Copy.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.DirectUpload.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.DirectUpload.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Keys.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Keys.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Keys.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Keys.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Keys.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Keys.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Create.route)
            }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Replace.route)
            }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Delete.route)
            }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Disable.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Disable.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.Enable.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.Enable.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts28.Accounts.Stream.LiveInputs.RotateKeys.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.LiveInputs.RotateKeys.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.StorageUsage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.StorageUsage.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Usage.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Watermarks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Watermarks.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Watermarks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Watermarks.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Watermarks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Watermarks.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Watermarks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Watermarks.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Webhook.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Webhook.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Webhook.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Webhook.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Webhook.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Webhook.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Audio.Copy.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Audio.Copy.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Audio.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Audio.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Audio.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Audio.Update.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Audio.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Audio.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Captions.Vtt.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Captions.Vtt.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Captions.List.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Captions.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Captions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Captions.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Captions.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Captions.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Captions.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Captions.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Captions.Generate.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Captions.Generate.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Downloads.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Downloads.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Downloads.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Downloads.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Downloads.DeleteAccountIdIdentifier.route", expected: 5) {
                Benchmark.consume(CloudflareContracts28.Accounts.Stream.Downloads.DeleteAccountIdIdentifier.route)
            }
            Self.record("CloudflareContracts28.Accounts.Stream.Downloads.Update.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Downloads.Update.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Downloads.DeleteAccountIdIdentifierDownloadType.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Stream.Downloads.DeleteAccountIdIdentifierDownloadType.route)
            }
            Self.record("CloudflareContracts28.Accounts.Stream.EmbedValue.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.EmbedValue.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.List.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Update.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Stream.Token.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Stream.Token.route) }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Create.route)
            }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.Action.Append.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.Action.Append.Create.route)
            }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.CancelReason.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.CancelReason.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.CancelReason.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.CancelReason.Create.route)
            }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.List.route) }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.Create.route) }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Subscriptions.Delete.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Keys.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Keys.List.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Resources.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Resources.List.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Suggestions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Suggestions.List.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Summary.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Summary.List.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Values.List.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Values.List.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Get.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Replace.route) }
            Self.record("CloudflareContracts28.Accounts.Tags.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts28.Accounts.Tags.Delete.route) }
        }
    }
#endif
