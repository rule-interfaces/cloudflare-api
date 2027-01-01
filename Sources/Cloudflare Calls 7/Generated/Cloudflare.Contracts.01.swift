public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_6
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_8
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Realtime.Kit.Item.Webhooks {
    public struct All: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Webhooks {
    public var all: Cloudflare.Path.Account.Realtime.Kit.Item.Webhooks.All { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Webhooks.All {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookEventsSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.all.get(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Livestream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let livestreamId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public func livestream(_ livestreamId: String) -> Cloudflare.Path.Account.Realtime.Kit.Item.Livestream {
        .init(contract: contract, accountId: accountId, appId: appId, livestreamId: livestreamId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestream {
    public func get(pageNo: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.Get {
        try await self.contract.accounts.realtime.kit.livestreams.get(
            accountId: self.accountId,
            appId: self.appId,
            livestreamId: self.livestreamId,
            CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.GetQuery(pageNo: pageNo, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestream {
    public struct ActiveLivestreamSession: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let livestreamId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestream {
    public var activeLivestreamSession: Cloudflare.Path.Account.Realtime.Kit.Item.Livestream.ActiveLivestreamSession {
        .init(contract: contract, accountId: accountId, appId: appId, livestreamId: livestreamId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestream.ActiveLivestreamSession {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.ActiveLivestreamSession.Reply.Get {
        try await self.contract.accounts.realtime.kit.livestreams.activeLivestreamSession.get(accountId: self.accountId, appId: self.appId, livestreamId: self.livestreamId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Meeting: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public func meeting(_ meetingId: String) -> Cloudflare.Path.Account.Realtime.Kit.Item.Meeting { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public func get(name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Get {
        try await self.contract.accounts.realtime.kit.meetings.get(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.GetQuery(name: name)
        )
    }

    public func replace(
        aiConfig: Cloudflare.RealtimekitAIConfig? = nil,
        enableSip: Bool? = nil,
        liveStreamOnStart: Bool? = nil,
        persistChat: Bool? = nil,
        recordOnStart: Bool? = nil,
        recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
        sessionKeepAliveTimeInSecs: Int64? = nil,
        summarizeOnEnd: Bool? = nil,
        title: String? = nil,
        transcribeOnEnd: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Replace {
        try await self.contract.accounts.realtime.kit.meetings.replace(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Replace(
                aiConfig: aiConfig,
                enableSip: enableSip,
                liveStreamOnStart: liveStreamOnStart,
                persistChat: persistChat,
                recordOnStart: recordOnStart,
                recordingConfig: recordingConfig,
                sessionKeepAliveTimeInSecs: sessionKeepAliveTimeInSecs,
                summarizeOnEnd: summarizeOnEnd,
                title: title,
                transcribeOnEnd: transcribeOnEnd
            )
        )
    }

    public func update(
        aiConfig: Cloudflare.RealtimekitAIConfig? = nil,
        enableSip: Bool? = nil,
        liveStreamOnStart: Bool? = nil,
        persistChat: Bool? = nil,
        recordOnStart: Bool? = nil,
        recordingConfig: Cloudflare.RealtimekitRecordingConfig? = nil,
        sessionKeepAliveTimeInSecs: Int64? = nil,
        status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update.Status? = nil,
        summarizeOnEnd: Bool? = nil,
        title: String? = nil,
        transcribeOnEnd: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Update {
        try await self.contract.accounts.realtime.kit.meetings.update(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Update(
                aiConfig: aiConfig,
                enableSip: enableSip,
                liveStreamOnStart: liveStreamOnStart,
                persistChat: persistChat,
                recordOnStart: recordOnStart,
                recordingConfig: recordingConfig,
                sessionKeepAliveTimeInSecs: sessionKeepAliveTimeInSecs,
                status: status,
                summarizeOnEnd: summarizeOnEnd,
                title: title,
                transcribeOnEnd: transcribeOnEnd
            )
        )
    }

    public func livestreams(
        name: String? = nil,
        videoConfig: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams.VideoConfig? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Livestreams {
        try await self.contract.accounts.realtime.kit.meetings.livestreams(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Livestreams(name: name, videoConfig: videoConfig)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public struct ActiveLivestream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public var activeLivestream: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveLivestream { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveLivestream {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Reply.Get {
        try await self.contract.accounts.realtime.kit.meetings.activeLivestream.get(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveLivestream {
    public struct Stop: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveLivestream {
    public var stop: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveLivestream.Stop { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveLivestream.Stop {
    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveLivestream.Stop.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.activeLivestream.stop.create(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public struct ActiveSession: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public var activeSession: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Reply.Get {
        try await self.contract.accounts.realtime.kit.meetings.activeSession.get(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public struct Kick: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public var kick: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.Kick { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.Kick {
    public func create(
        participantIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.activeSession.kick.create(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Kick.Request.Create(participantIds: participantIds)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public struct KickAll: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public var kickAll: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.KickAll { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.KickAll {
    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.KickAll.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.activeSession.kickAll.create(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public struct Mute: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public var mute: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.Mute { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.Mute {
    public func create(participantIds: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.activeSession.mute.create(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Mute.Request.Create(participantIds: participantIds)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public struct MuteAll: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public var muteAll: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.MuteAll { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.MuteAll {
    public func create(allowUnmute: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.activeSession.muteAll.create(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.MuteAll.Request.Create(allowUnmute: allowUnmute)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public struct Poll: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession {
    public var poll: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.Poll { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.ActiveSession.Poll {
    public func create(
        options: [String],
        question: String,
        anonymous: Bool? = nil,
        hideVotes: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.activeSession.poll.create(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.ActiveSession.Poll.Request.Create(options: options, question: question, anonymous: anonymous, hideVotes: hideVotes)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public struct Livestream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public var livestream: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Livestream { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Livestream {
    public func get(pageNo: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Reply.Get {
        try await self.contract.accounts.realtime.kit.meetings.livestream.get(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Livestream.Request.GetQuery(pageNo: pageNo, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public struct Participants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public var participants: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participants { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participants {
    public func list(pageNo: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.List {
        try await self.contract.accounts.realtime.kit.meetings.participants.list(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.ListQuery(pageNo: pageNo, perPage: perPage)
        )
    }

    public func create(
        customParticipantId: String,
        presetName: String,
        name: String? = nil,
        picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        token: Cloudflare.RealtimekitParticipantTokenValidity? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.participants.create(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Create(
                customParticipantId: customParticipantId,
                presetName: presetName,
                name: name,
                picture: picture,
                token: token
            )
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public struct Participant: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
        package let participantId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting {
    public func participant(_ participantId: String) -> Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participant {
        .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId, participantId: participantId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participant {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Get {
        try await self.contract.accounts.realtime.kit.meetings.participants.get(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId, participantId: self.participantId)
    }

    public func replace(
        customParticipantId: String,
        presetName: String,
        name: String? = nil,
        picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace {
        try await self.contract.accounts.realtime.kit.meetings.participants.replace(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            participantId: self.participantId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Replace(customParticipantId: customParticipantId, presetName: presetName, name: name, picture: picture)
        )
    }

    public func update(
        name: String? = nil,
        picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        presetName: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update {
        try await self.contract.accounts.realtime.kit.meetings.participants.update(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            participantId: self.participantId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Update(name: name, picture: picture, presetName: presetName)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete {
        try await self.contract.accounts.realtime.kit.meetings.participants.delete(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId, participantId: self.participantId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participant {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
        package let participantId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participant {
    public var token: Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participant.Token {
        .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId, participantId: participantId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meeting.Participant.Token {
    public func create(
        expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.participants.token.create(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            participantId: self.participantId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Create(expiresOn: expiresOn, notBefore: notBefore)
        )
    }

    public func delete(token: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Reply.Delete {
        try await self.contract.accounts.realtime.kit.meetings.participants.token.delete(
            accountId: self.accountId,
            appId: self.appId,
            meetingId: self.meetingId,
            participantId: self.participantId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token.Request.Delete(token: token)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Preset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public func preset(_ presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Realtime.Kit.Item.Preset {
        .init(contract: contract, accountId: accountId, appId: appId, presetId: presetId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Preset {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get {
        try await self.contract.accounts.realtime.kit.presets.get(accountId: self.accountId, appId: self.appId, presetId: self.presetId)
    }

    public func replace(
        config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config,
        name: String,
        permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions,
        ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace {
        try await self.contract.accounts.realtime.kit.presets.replace(
            accountId: self.accountId,
            appId: self.appId,
            presetId: self.presetId,
            CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace(config: config, name: name, permissions: permissions, ui: ui)
        )
    }

    public func update(
        config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config? = nil,
        name: String? = nil,
        permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions? = nil,
        ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update {
        try await self.contract.accounts.realtime.kit.presets.update(
            accountId: self.accountId,
            appId: self.appId,
            presetId: self.presetId,
            CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update(config: config, name: name, permissions: permissions, ui: ui)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete {
        try await self.contract.accounts.realtime.kit.presets.delete(accountId: self.accountId, appId: self.appId, presetId: self.presetId)
    }
}
