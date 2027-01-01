#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_23
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts23.Accounts.Media.Clip.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Clip.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Copy.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Copy.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.DirectUpload.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.DirectUpload.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Keys.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Keys.List.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Keys.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Keys.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Keys.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Keys.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.List.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Create.route)
            }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Replace.route)
            }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Delete.route)
            }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.GetAccountIdLiveInputIdentifier.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.GetAccountIdLiveInputIdentifier.route)
            }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Disable.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Disable.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.Enable.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.Enable.route) }
            Self.record("CloudflareContracts23.Accounts.Media.LiveInputs.RotateKeys.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.LiveInputs.RotateKeys.route) }
            Self.record("CloudflareContracts23.Accounts.Media.StorageUsage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.StorageUsage.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Usage.List.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Watermarks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Watermarks.List.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Watermarks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Watermarks.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Watermarks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Watermarks.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Watermarks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Watermarks.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Webhook.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Webhook.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Webhook.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Webhook.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Webhook.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Webhook.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Audio.Copy.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Audio.Copy.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Audio.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Audio.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Audio.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Audio.Update.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Audio.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Audio.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Captions.Vtt.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Captions.Vtt.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Captions.List.route", expected: 5) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Captions.List.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Captions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Captions.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Captions.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Captions.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Captions.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Captions.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Captions.Generate.route", expected: 5) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Captions.Generate.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Downloads.Update.route", expected: 5) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Downloads.Update.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Downloads.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Downloads.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.List.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Update.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Media.Token.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Media.Token.route) }
            Self.record("CloudflareContracts23.Accounts.Members.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Members.List.route) }
            Self.record("CloudflareContracts23.Accounts.Members.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Members.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Members.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Members.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Members.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Members.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Members.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Members.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts23.Accounts.Mnm.Config.Full.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Config.Full.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Config.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Config.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Config.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Config.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Config.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Config.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Config.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Config.Update.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Config.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Config.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Bulk.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Bulk.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Bulk.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Bulk.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Advertisement.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Advertisement.Update.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.List.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Update.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.Rules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.Rules.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Mnm.VpcFlows.Token.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Mnm.VpcFlows.Token.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Monetization.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Monetization.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Monetization.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Monetization.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Tokens.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Tokens.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Tokens.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Tokens.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Tokens.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Tokens.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.List.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Create.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Replace.route) }
            Self.record("CloudflareContracts23.Accounts.Moq.Relays.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Moq.Relays.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.MtlsCertificates.Associations.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.MtlsCertificates.Associations.List.route)
            }
            Self.record("CloudflareContracts23.Accounts.MtlsCertificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.MtlsCertificates.List.route) }
            Self.record("CloudflareContracts23.Accounts.MtlsCertificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.MtlsCertificates.Create.route) }
            Self.record("CloudflareContracts23.Accounts.MtlsCertificates.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.MtlsCertificates.Get.route) }
            Self.record("CloudflareContracts23.Accounts.MtlsCertificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.MtlsCertificates.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Networkquality.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Networkquality.Settings.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Networkquality.Settings.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Networkquality.Settings.Replace.route)
            }
            Self.record("CloudflareContracts23.Accounts.Networkquality.Token.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Networkquality.Token.Create.route) }
            Self.record("CloudflareContracts23.Accounts.OauthClients.RotateSecret.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.RotateSecret.Create.route)
            }
            Self.record("CloudflareContracts23.Accounts.OauthClients.RotateSecret.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.RotateSecret.Delete.route)
            }
            Self.record("CloudflareContracts23.Accounts.OauthClients.List.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.List.route) }
            Self.record("CloudflareContracts23.Accounts.OauthClients.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.Create.route) }
            Self.record("CloudflareContracts23.Accounts.OauthClients.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.Get.route) }
            Self.record("CloudflareContracts23.Accounts.OauthClients.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.Update.route) }
            Self.record("CloudflareContracts23.Accounts.OauthClients.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.OauthClients.Delete.route) }
            Self.record("CloudflareContracts23.Accounts.Observability.Agents.Sessions.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Agents.Sessions.List.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.List.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Agents.Traces.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Agents.Traces.List.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Agents.Traces.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Agents.Traces.Get.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Config.Datasets.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Config.Datasets.Get.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Config.Datasets.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Config.Datasets.Replace.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Config.Datasets.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Config.Datasets.Delete.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Config.Effective.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts23.Accounts.Observability.Config.Effective.Get.route)
            }
            Self.record("CloudflareContracts23.Accounts.Observability.Config.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Observability.Config.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts23.Accounts.Observability.Datasets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Observability.Datasets.Get.route) }
            Self.record("CloudflareContracts23.Accounts.Observability.Usage.Limit.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts23.Accounts.Observability.Usage.Limit.Get.route) }
        }
    }
#endif
