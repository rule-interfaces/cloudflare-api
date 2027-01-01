public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamDownloads: Hashable, Sendable, JSON.Coded {
        @Named("percentComplete")
        public var percentComplete: Double
        public var status: Cloudflare.StreamDownloads.Status
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(percentComplete: Double, status: Cloudflare.StreamDownloads.Status, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.percentComplete = percentComplete
            self.status = status
            self.url = url
        }
    }
}

extension Cloudflare.StreamDownloads.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "inprogress": .inprogress
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .inprogress: "inprogress"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamDownloads {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case inprogress
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptVersion: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var message: String?
        public var tag: String?

        public init(id: String? = nil, message: String? = nil, tag: String? = nil) {
            self.id = id
            self.message = message
            self.tag = tag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo7: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var perPage: Int64?
        public var previous: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var totalCount: Int64?

        public init(
            count: Int64? = nil,
            next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            previous: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            totalCount: Int64? = nil
        ) {
            self.count = count
            self.next = next
            self.page = page
            self.perPage = perPage
            self.previous = previous
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var ownership: Cloudflare.Status.Ownership
        public var ssl: Cloudflare.Status.Ssl

        public init(ownership: Cloudflare.Status.Ownership, ssl: Cloudflare.Status.Ssl) {
            self.ownership = ownership
            self.ssl = ssl
        }
    }
}

extension Cloudflare.Status.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "deactivated": .deactivated
            case "blocked": .blocked
            case "error": .error
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .deactivated: "deactivated"
        case .blocked: "blocked"
        case .error: "error"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Status.Ssl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending": .pending
            case "active": .active
            case "deactivated": .deactivated
            case "error": .error
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pending: "pending"
        case .active: "active"
        case .deactivated: "deactivated"
        case .error: "error"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Status {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case deactivated
        case blocked
        case error
        case unknown
        case other(String)
    }
}

extension Cloudflare.Status {
    public enum Ssl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pending
        case active
        case deactivated
        case error
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitSummarizationConfig: Hashable, Sendable, JSON.Coded {
        public var summaryType: Cloudflare.RealtimekitSummarizationConfig.SummaryType?
        public var textFormat: Cloudflare.RealtimekitSummarizationConfig.TextFormat?
        public var wordLimit: Int64?

        public init(summaryType: Cloudflare.RealtimekitSummarizationConfig.SummaryType? = nil, textFormat: Cloudflare.RealtimekitSummarizationConfig.TextFormat? = nil, wordLimit: Int64? = nil) {
            self.summaryType = summaryType
            self.textFormat = textFormat
            self.wordLimit = wordLimit
        }
    }
}

extension Cloudflare.RealtimekitSummarizationConfig.SummaryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "general": .general
            case "team_meeting": .teamMeeting
            case "sales_call": .salesCall
            case "client_check_in": .clientCheckIn
            case "interview": .interview
            case "daily_standup": .dailyStandup
            case "one_on_one_meeting": .oneOnOneMeeting
            case "lecture": .lecture
            case "code_review": .codeReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .general: "general"
        case .teamMeeting: "team_meeting"
        case .salesCall: "sales_call"
        case .clientCheckIn: "client_check_in"
        case .interview: "interview"
        case .dailyStandup: "daily_standup"
        case .oneOnOneMeeting: "one_on_one_meeting"
        case .lecture: "lecture"
        case .codeReview: "code_review"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitSummarizationConfig.TextFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plain_text": .plainText
            case "markdown": .markdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plainText: "plain_text"
        case .markdown: "markdown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitSummarizationConfig {
    public enum SummaryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case general
        case teamMeeting
        case salesCall
        case clientCheckIn
        case interview
        case dailyStandup
        case oneOnOneMeeting
        case lecture
        case codeReview
        case other(String)
    }
}

extension Cloudflare.RealtimekitSummarizationConfig {
    public enum TextFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plainText
        case markdown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitTranscriptionConfig: Hashable, Sendable, JSON.Coded {
        public var keywords: [String]?
        public var language: Cloudflare.RealtimekitTranscriptionConfig.Language?
        public var profanityFilter: Bool?

        public init(keywords: [String]? = nil, language: Cloudflare.RealtimekitTranscriptionConfig.Language? = nil, profanityFilter: Bool? = nil) {
            self.keywords = keywords
            self.language = language
            self.profanityFilter = profanityFilter
        }
    }
}

extension Cloudflare.RealtimekitTranscriptionConfig.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "en-IN": .enIn
            case "de": .de
            case "hi": .hi
            case "sv": .sv
            case "ru": .ru
            case "pl": .pl
            case "el": .el
            case "fr": .fr
            case "nl": .nl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .enIn: "en-IN"
        case .de: "de"
        case .hi: "hi"
        case .sv: "sv"
        case .ru: "ru"
        case .pl: "pl"
        case .el: "el"
        case .fr: "fr"
        case .nl: "nl"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitTranscriptionConfig {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case enIn
        case de
        case hi
        case sv
        case ru
        case pl
        case el
        case fr
        case nl
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerEvent: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var eventName: Cloudflare.RealtimekitPeerEvent.EventName?
        public var id: String?
        public var minutesConsumed: Double?
        public var participantId: String?
        public var peerId: String?
        public var presetViewType: Cloudflare.RealtimekitPeerEvent.PresetViewType?
        public var sessionId: String?
        public var socketSessionId: String?
        public var updatedAt: String?

        public init(
            createdAt: String? = nil,
            eventName: Cloudflare.RealtimekitPeerEvent.EventName? = nil,
            id: String? = nil,
            minutesConsumed: Double? = nil,
            participantId: String? = nil,
            peerId: String? = nil,
            presetViewType: Cloudflare.RealtimekitPeerEvent.PresetViewType? = nil,
            sessionId: String? = nil,
            socketSessionId: String? = nil,
            updatedAt: String? = nil
        ) {
            self.createdAt = createdAt
            self.eventName = eventName
            self.id = id
            self.minutesConsumed = minutesConsumed
            self.participantId = participantId
            self.peerId = peerId
            self.presetViewType = presetViewType
            self.sessionId = sessionId
            self.socketSessionId = socketSessionId
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.RealtimekitPeerEvent.EventName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PEER_CREATED": .peerCreated
            case "PEER_JOINING": .peerJoining
            case "PEER_LEAVING": .peerLeaving
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .peerCreated: "PEER_CREATED"
        case .peerJoining: "PEER_JOINING"
        case .peerLeaving: "PEER_LEAVING"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitPeerEvent.PresetViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            case "CHAT": .chat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .chat: "CHAT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitPeerEvent {
    public enum EventName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case peerCreated
        case peerJoining
        case peerLeaving
        case other(String)
    }
}

extension Cloudflare.RealtimekitPeerEvent {
    public enum PresetViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case chat
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitWebhook: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var events: [Cloudflare.RealtimekitWebhook.Events]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            events: [Cloudflare.RealtimekitWebhook.Events],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.events = events
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.url = url
        }
    }
}

extension Cloudflare.RealtimekitWebhook.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "meeting.started": .meetingStarted
            case "meeting.ended": .meetingEnded
            case "meeting.participantJoined": .meetingParticipantJoined
            case "meeting.participantLeft": .meetingParticipantLeft
            case "meeting.chatSynced": .meetingChatSynced
            case "recording.statusUpdate": .recordingStatusUpdate
            case "livestreaming.statusUpdate": .livestreamingStatusUpdate
            case "meeting.transcript": .meetingTranscript
            case "meeting.summary": .meetingSummary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meetingStarted: "meeting.started"
        case .meetingEnded: "meeting.ended"
        case .meetingParticipantJoined: "meeting.participantJoined"
        case .meetingParticipantLeft: "meeting.participantLeft"
        case .meetingChatSynced: "meeting.chatSynced"
        case .recordingStatusUpdate: "recording.statusUpdate"
        case .livestreamingStatusUpdate: "livestreaming.statusUpdate"
        case .meetingTranscript: "meeting.transcript"
        case .meetingSummary: "meeting.summary"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitWebhook {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meetingStarted
        case meetingEnded
        case meetingParticipantJoined
        case meetingParticipantLeft
        case meetingChatSynced
        case recordingStatusUpdate
        case livestreamingStatusUpdate
        case meetingTranscript
        case meetingSummary
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactsUpdateContext: Hashable, Sendable, JSON.Coded {
        public var corRequired: Bool
        public var domainName: String
        public var confirmationSentTo: [Coder::Coder.Text<Email::Email.Address>]?
        public var corExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var corStatus: Cloudflare.RegistrarSandboxRegistrationContactsUpdateContext.CorStatus?

        public init(
            corRequired: Bool,
            domainName: String,
            confirmationSentTo: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            corExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            corStatus: Cloudflare.RegistrarSandboxRegistrationContactsUpdateContext.CorStatus? = nil
        ) {
            self.corRequired = corRequired
            self.domainName = domainName
            self.confirmationSentTo = confirmationSentTo
            self.corExpiresAt = corExpiresAt
            self.corStatus = corStatus
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateContext.CorStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsUpdateContext {
    public enum CorStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case failed
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxWorkflowError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxWorkflowLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: String
        public var resource: String?

        public init(self _self: String, resource: String? = nil) {
            self.`self` = _self
            self.resource = resource
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct RegistrarSandboxRegistration: Hashable, Sendable, JSON.Coded {
        public var autoRenew: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domainName: String
        public var locked: Bool
        public var privacyMode: Cloudflare.RegistrarSandboxRegistration.PrivacyMode
        public var status: Cloudflare.RegistrarSandboxRegistration.Status
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            autoRenew: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domainName: String,
            locked: Bool,
            privacyMode: Cloudflare.RegistrarSandboxRegistration.PrivacyMode,
            status: Cloudflare.RegistrarSandboxRegistration.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.autoRenew = autoRenew
            self.createdAt = createdAt
            self.domainName = domainName
            self.locked = locked
            self.privacyMode = privacyMode
            self.status = status
            self.expiresAt = expiresAt
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistration.PrivacyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "redaction": .redaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .redaction: "redaction"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "registration_pending": .registrationPending
            case "transfer_pending": .transferPending
            case "expired": .expired
            case "suspended": .suspended
            case "redemption_period": .redemptionPeriod
            case "pending_delete": .pendingDelete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .registrationPending: "registration_pending"
        case .transferPending: "transfer_pending"
        case .expired: "expired"
        case .suspended: "suspended"
        case .redemptionPeriod: "redemption_period"
        case .pendingDelete: "pending_delete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistration {
    public enum PrivacyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case redaction
        case other(String)
    }
}

extension Cloudflare.RegistrarSandboxRegistration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case registrationPending
        case transferPending
        case expired
        case suspended
        case redemptionPeriod
        case pendingDelete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxCursorResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String
        public var perPage: Int64

        public init(count: Int64, cursor: String, perPage: Int64) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactsUpdateContext: Hashable, Sendable, JSON.Coded {
        public var corRequired: Bool
        public var domainName: String
        public var confirmationSentTo: [Coder::Coder.Text<Email::Email.Address>]?
        public var corExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var corStatus: Cloudflare.RegistrarRegistrationContactsUpdateContext.CorStatus?

        public init(
            corRequired: Bool,
            domainName: String,
            confirmationSentTo: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            corExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            corStatus: Cloudflare.RegistrarRegistrationContactsUpdateContext.CorStatus? = nil
        ) {
            self.corRequired = corRequired
            self.domainName = domainName
            self.confirmationSentTo = confirmationSentTo
            self.corExpiresAt = corExpiresAt
            self.corStatus = corStatus
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsUpdateContext.CorStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsUpdateContext {
    public enum CorStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case failed
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarWorkflowError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarWorkflowLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: String
        public var resource: String?

        public init(self _self: String, resource: String? = nil) {
            self.`self` = _self
            self.resource = resource
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct RegistrarRegistration: Hashable, Sendable, JSON.Coded {
        public var autoRenew: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domainName: String
        public var locked: Bool
        public var privacyMode: Cloudflare.RegistrarRegistration.PrivacyMode
        public var status: Cloudflare.RegistrarRegistration.Status
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            autoRenew: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domainName: String,
            locked: Bool,
            privacyMode: Cloudflare.RegistrarRegistration.PrivacyMode,
            status: Cloudflare.RegistrarRegistration.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.autoRenew = autoRenew
            self.createdAt = createdAt
            self.domainName = domainName
            self.locked = locked
            self.privacyMode = privacyMode
            self.status = status
            self.expiresAt = expiresAt
        }
    }
}

extension Cloudflare.RegistrarRegistration.PrivacyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "redaction": .redaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .redaction: "redaction"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarRegistration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "registration_pending": .registrationPending
            case "transfer_pending": .transferPending
            case "expired": .expired
            case "suspended": .suspended
            case "redemption_period": .redemptionPeriod
            case "pending_delete": .pendingDelete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .registrationPending: "registration_pending"
        case .transferPending: "transfer_pending"
        case .expired: "expired"
        case .suspended: "suspended"
        case .redemptionPeriod: "redemption_period"
        case .pendingDelete: "pending_delete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarRegistration {
    public enum PrivacyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case redaction
        case other(String)
    }
}

extension Cloudflare.RegistrarRegistration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case registrationPending
        case transferPending
        case expired
        case suspended
        case redemptionPeriod
        case pendingDelete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarCursorResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String
        public var perPage: Int64

        public init(count: Int64, cursor: String, perPage: Int64) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source5: Hashable, Sendable, JSON.Coded {
        public var pointer: String

        public init(pointer: String) {
            self.pointer = pointer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRewriteUriPath: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var value: String?

        public init(expression: String? = nil, value: String? = nil) {
            self.expression = expression
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRewriteUriQuery: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var value: String?

        public init(expression: String? = nil, value: String? = nil) {
            self.expression = expression
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsVaryDefault: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.RulesetsSetCacheSettingsVaryDefault.Action

        public init(action: Cloudflare.RulesetsSetCacheSettingsVaryDefault.Action) {
            self.action = action
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsVaryDefault.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "passthrough": .passthrough
            case "normalize": .normalize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .passthrough: "passthrough"
        case .normalize: "normalize"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsVaryDefault {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case passthrough
        case normalize
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsVaryHeader: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.RulesetsSetCacheSettingsVaryHeader.Action
        public var languages: [String]?
        public var mediaTypes: [String]?

        public init(action: Cloudflare.RulesetsSetCacheSettingsVaryHeader.Action, languages: [String]? = nil, mediaTypes: [String]? = nil) {
            self.action = action
            self.languages = languages
            self.mediaTypes = mediaTypes
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsVaryHeader.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "passthrough": .passthrough
            case "normalize": .normalize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .passthrough: "passthrough"
        case .normalize: "normalize"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsVaryHeader {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case passthrough
        case normalize
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumRule: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var host: String?
        public var id: String?
        public var inclusive: Bool?
        public var isPaused: Bool?
        public var paths: [String]?
        public var priority: Int64?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            host: String? = nil,
            id: String? = nil,
            inclusive: Bool? = nil,
            isPaused: Bool? = nil,
            paths: [String]? = nil,
            priority: Int64? = nil
        ) {
            self.created = created
            self.host = host
            self.id = id
            self.inclusive = inclusive
            self.isPaused = isPaused
            self.paths = paths
            self.priority = priority
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumRuleset: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var id: String?
        public var zoneName: String?
        public var zoneTag: String?

        public init(enabled: Bool? = nil, id: String? = nil, zoneName: String? = nil, zoneTag: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.zoneName = zoneName
            self.zoneTag = zoneTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryDnsAcl: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var ipRange: String
        public var name: String

        public init(id: String, ipRange: String, name: String) {
            self.id = id
            self.ipRange = ipRange
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryDnsPeer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ip: String?
        public var ixfrEnable: Bool?
        public var port: Int64?
        public var tsigId: String?

        public init(id: String, name: String, ip: String? = nil, ixfrEnable: Bool? = nil, port: Int64? = nil, tsigId: String? = nil) {
            self.id = id
            self.name = name
            self.ip = ip
            self.ixfrEnable = ixfrEnable
            self.port = port
            self.tsigId = tsigId
        }
    }
}
