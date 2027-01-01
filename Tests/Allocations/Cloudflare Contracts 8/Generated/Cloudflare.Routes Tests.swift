#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.GetAccountId.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.GetAccountId.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.ReplaceAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.ReplaceAccountIdRequest.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.DeleteAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.DeleteAccountIdRequest.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.GetAccountIdRouteId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.GetAccountIdRouteId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.ReplaceAccountIdRouteId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.ReplaceAccountIdRouteId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Routes.DeleteAccountIdRouteId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Routes.DeleteAccountIdRouteId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Acls.List.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Acls.List.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Acls.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Acls.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Acls.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Acls.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Acls.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Acls.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Acls.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Acls.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Acls.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Acls.Delete.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.List.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Delete.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Lans.List.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Lans.List.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Lans.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Lans.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Lans.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Lans.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Lans.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Lans.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Lans.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Lans.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Lans.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Lans.Delete.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Replace.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Update.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Delete.route)
            }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Wans.List.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Wans.List.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Wans.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Wans.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Wans.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Wans.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Wans.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Wans.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Wans.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Wans.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Wans.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Wans.Delete.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.List.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.List.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Magic.Sites.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Magic.Sites.Delete.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Apps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Apps.List.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Apps.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Apps.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Apps.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.List.route", expected: 5) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.List.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Create.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Create.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Delete.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Delete.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.List.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Replace.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Update.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Delete.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.List.route", expected: 5) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.List.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestreams.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestreams.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Presets.List.route", expected: 5) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Presets.List.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Presets.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Presets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Presets.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Presets.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Presets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Delete.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Recordings.List.route", expected: 5) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.List.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Create.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Get.route", expected: 6) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.GetAccountIdAppIdSessionIdQuery.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.GetAccountIdAppIdSessionIdQuery.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.GetAccountIdAppIdSessionIdParticipantId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.GetAccountIdAppIdSessionIdParticipantId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Create.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Get.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.GetAccountIdAppIdQuery.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.GetAccountIdAppIdQuery.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Sessions.GetAccountIdAppIdSessionId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Sessions.GetAccountIdAppIdSessionId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.All.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.All.Get.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.GetAccountIdAppId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.GetAccountIdAppId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.GetAccountIdAppIdWebhookId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.GetAccountIdAppIdWebhookId.route)
            }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Replace.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Update.route) }
            Self.record("CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Delete.route) }
        }
    }
#endif
