public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_8
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account {
    public struct Realtime: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var realtime: Cloudflare.Path.Account.Realtime { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Realtime {
    public struct Kit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Realtime {
    public var kit: Cloudflare.Path.Account.Realtime.Kit { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Realtime.Kit {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit {
    public var apps: Cloudflare.Path.Account.Realtime.Kit.Apps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Apps {
    public func list(
        pageNo: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery.SortOrder? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.List {
        try await self.contract.accounts.realtime.kit.apps.list(
            accountId: self.accountId,
            CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.ListQuery(pageNo: pageNo, perPage: perPage, search: search, sortOrder: sortOrder)
        )
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Create {
        try await self.contract.accounts.realtime.kit.apps.create(accountId: self.accountId, CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Realtime.Kit {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit {
    public func app(_ appId: String) -> Cloudflare.Path.Account.Realtime.Kit.App { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.App {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Get {
        try await self.contract.accounts.realtime.kit.apps.get(accountId: self.accountId, appId: self.appId)
    }

    public func update(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Apps.Reply.Update {
        try await self.contract.accounts.realtime.kit.apps.update(accountId: self.accountId, appId: self.appId, CloudflareContracts8.Accounts.Realtime.Kit.Apps.Request.Update(name: name))
    }
}

extension Cloudflare.Path.Account.Realtime.Kit {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit {
    public func callAsFunction(_ appId: String) -> Cloudflare.Path.Account.Realtime.Kit.Item { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var analytics: Cloudflare.Path.Account.Realtime.Kit.Item.Analytics { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics {
    public struct Daywise: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics {
    public var daywise: Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Daywise { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Daywise {
    public func get(startDate: String? = nil, endDate: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Reply.Get {
        try await self.contract.accounts.realtime.kit.analytics.daywise.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Daywise.Request.GetQuery(startDate: startDate, endDate: endDate)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics {
    public struct Livestreams: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics {
    public var livestreams: Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams {
    public struct Daywise: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams {
    public var daywise: Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams.Daywise { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams.Daywise {
    public func get(
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Reply.Get {
        try await self.contract.accounts.realtime.kit.analytics.livestreams.daywise.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Daywise.Request.GetQuery(startTime: startTime, endTime: endTime, filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams {
    public struct Overall: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams {
    public var overall: Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams.Overall { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Analytics.Livestreams.Overall {
    public func get(
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Reply.Get {
        try await self.contract.accounts.realtime.kit.analytics.livestreams.overall.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Analytics.Livestreams.Overall.Request.GetQuery(startTime: startTime, endTime: endTime, filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Livestreams: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var livestreams: Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams {
    public func list(
        excludeMeetings: Bool? = nil,
        perPage: Int64? = nil,
        pageNo: Int64? = nil,
        status: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.Status? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery.SortOrder? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Reply.List {
        try await self.contract.accounts.realtime.kit.livestreams.list(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Request.ListQuery(
                excludeMeetings: excludeMeetings,
                perPage: perPage,
                pageNo: pageNo,
                status: status,
                startTime: startTime,
                endTime: endTime,
                sortOrder: sortOrder
            )
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams {
    public struct Sessions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams {
    public var sessions: Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams.Sessions { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams {
    public struct LivestreamSessionId: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let livestreamSessionId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams {
    public func livestreamSessionId(_ livestreamSessionId: String) -> Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams.LivestreamSessionId {
        .init(contract: contract, accountId: accountId, appId: appId, livestreamSessionId: livestreamSessionId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Livestreams.LivestreamSessionId {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Livestreams.Sessions.Reply.Get {
        try await self.contract.accounts.realtime.kit.livestreams.sessions.get(accountId: self.accountId, appId: self.appId, livestreamSessionId: self.livestreamSessionId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Meetings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var meetings: Cloudflare.Path.Account.Realtime.Kit.Item.Meetings { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Meetings {
    public func list(
        pageNo: Int64? = nil,
        perPage: Int64? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        search: String? = nil,
        status: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.List {
        try await self.contract.accounts.realtime.kit.meetings.list(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.ListQuery(pageNo: pageNo, perPage: perPage, startTime: startTime, endTime: endTime, search: search, status: status)
        )
    }

    public func create(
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
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Reply.Create {
        try await self.contract.accounts.realtime.kit.meetings.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Request.Create(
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
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Presets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var presets: Cloudflare.Path.Account.Realtime.Kit.Item.Presets { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Presets {
    public func list(perPage: Int64? = nil, pageNo: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.List {
        try await self.contract.accounts.realtime.kit.presets.list(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.ListQuery(perPage: perPage, pageNo: pageNo, search: search)
        )
    }

    public func create(
        config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config,
        name: String,
        permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions,
        ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create {
        try await self.contract.accounts.realtime.kit.presets.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create(config: config, name: name, permissions: permissions, ui: ui)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Recordings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var recordings: Cloudflare.Path.Account.Realtime.Kit.Item.Recordings { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public func list(
        meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageNo: Int64? = nil,
        perPage: Int64? = nil,
        expired: Bool? = nil,
        search: String? = nil,
        sortBy: String? = nil,
        sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.SortOrder? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: Cloudflare.Joined<CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery.Status>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.List {
        try await self.contract.accounts.realtime.kit.recordings.list(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.ListQuery(
                meetingId: meetingId,
                pageNo: pageNo,
                perPage: perPage,
                expired: expired,
                search: search,
                sortBy: sortBy,
                sortOrder: sortOrder,
                startTime: startTime,
                endTime: endTime,
                status: status
            )
        )
    }

    public func create(
        meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        allowMultipleRecordings: Bool? = nil,
        audioConfig: Cloudflare.RealtimekitAudioConfig? = nil,
        fileNamePrefix: String? = nil,
        interactiveConfig: Cloudflare.RealtimekitInteractiveConfig? = nil,
        maxSeconds: Int64? = nil,
        realtimekitBucketConfig: Cloudflare.RealtimekitRealtimekitBucketConfig? = nil,
        rtmpOutConfig: Cloudflare.RealtimekitLivestreamingConfig? = nil,
        storageConfig: Cloudflare.RealtimekitStorageConfig? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        videoConfig: Cloudflare.RealtimekitVideoConfig? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Create {
        try await self.contract.accounts.realtime.kit.recordings.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Create(
                meetingId: meetingId,
                allowMultipleRecordings: allowMultipleRecordings,
                audioConfig: audioConfig,
                fileNamePrefix: fileNamePrefix,
                interactiveConfig: interactiveConfig,
                maxSeconds: maxSeconds,
                realtimekitBucketConfig: realtimekitBucketConfig,
                rtmpOutConfig: rtmpOutConfig,
                storageConfig: storageConfig,
                url: url,
                videoConfig: videoConfig
            )
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public struct ActiveRecording: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public var activeRecording: Cloudflare.Path.Account.Realtime.Kit.Item.Recordings.ActiveRecording { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public struct Track: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public var track: Cloudflare.Path.Account.Realtime.Kit.Item.Recordings.Track { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings.Track {
    public func create(
        meetingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        layers: [String: Cloudflare.RealtimekitTrackConfigLayer]? = nil,
        userIds: [String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Reply.Create {
        try await self.contract.accounts.realtime.kit.recordings.track.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Track.Request.Create(meetingId: meetingId, layers: layers, userIds: userIds)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public struct Meeting: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let meetingId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings {
    public func meeting(_ meetingId: String) -> Cloudflare.Path.Account.Realtime.Kit.Item.Recordings.Meeting { .init(contract: contract, accountId: accountId, appId: appId, meetingId: meetingId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recordings.Meeting {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.ActiveRecording.Reply.Get {
        try await self.contract.accounts.realtime.kit.recordings.activeRecording.get(accountId: self.accountId, appId: self.appId, meetingId: self.meetingId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Sessions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var sessions: Cloudflare.Path.Account.Realtime.Kit.Item.Sessions { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Sessions {
    public func get(
        pageNo: Int64? = nil,
        perPage: Int64? = nil,
        sortBy: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortBy? = nil,
        sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.SortOrder? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        participants: String? = nil,
        status: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery.Status? = nil,
        search: String? = nil,
        associatedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdQuery {
        try await self.contract.accounts.realtime.kit.sessions.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdQuery(
                pageNo: pageNo,
                perPage: perPage,
                sortBy: sortBy,
                sortOrder: sortOrder,
                startTime: startTime,
                endTime: endTime,
                participants: participants,
                status: status,
                search: search,
                associatedId: associatedId
            )
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Sessions {
    public struct PeerReport: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Sessions {
    public var peerReport: Cloudflare.Path.Account.Realtime.Kit.Item.Sessions.PeerReport { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Sessions {
    public struct Peer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let peerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Sessions {
    public func peer(_ peerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Realtime.Kit.Item.Sessions.Peer {
        .init(contract: contract, accountId: accountId, appId: appId, peerId: peerId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Sessions.Peer {
    public func get(
        filters: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery.Filters? = nil,
        includePeerEvents: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Reply.Get {
        try await self.contract.accounts.realtime.kit.sessions.peerReport.get(
            accountId: self.accountId,
            appId: self.appId,
            peerId: self.peerId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.PeerReport.Request.GetQuery(filters: filters, includePeerEvents: includePeerEvents)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Webhooks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public var webhooks: Cloudflare.Path.Account.Realtime.Kit.Item.Webhooks { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Webhooks {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhooksListSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.get(accountId: self.accountId, appId: self.appId)
    }

    public func create(
        events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create.Events],
        name: String,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Create(events: events, name: name, url: url, enabled: enabled)
        )
    }
}
