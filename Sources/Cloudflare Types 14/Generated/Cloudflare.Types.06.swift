public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneApplicationDetailResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneApplicationDetail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneApplicationDetail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedOAuthAppUserList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneOAuthAppUser]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneOAuthAppUser], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedIntegrationV2ListItemList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneIntegrationV2ListItem]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneIntegrationV2ListItem], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneIntegrationCreateResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneIntegrationV2Detail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneIntegrationV2Detail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneIntegrationDetailResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneIntegrationV2Detail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneIntegrationV2Detail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneIntegrationUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneIntegrationV2Detail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneIntegrationV2Detail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneIntegrationPauseResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneIntegrationV2Detail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneIntegrationV2Detail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneIntegrationResumeResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.OneIntegrationV2Detail
        public var success: Bool
        public var errors: [JSON]?
        public var messages: [String]?

        public init(result: Cloudflare.OneIntegrationV2Detail, success: Bool, errors: [JSON]? = nil, messages: [String]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerParticipantDetails: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var customParticipantId: String?
        public var displayName: String?
        public var duration: Double?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var joinedAt: String?
        public var leftAt: String?
        public var peerEvents: [Cloudflare.RealtimekitPeerEvent]?
        public var peerReport: Cloudflare.RealtimekitPeerReport?
        public var role: String?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: String?
        public var userId: String?

        @inline(never)
        public init(
            createdAt: String? = nil,
            customParticipantId: String? = nil,
            displayName: String? = nil,
            duration: Double? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            joinedAt: String? = nil,
            leftAt: String? = nil,
            peerEvents: [Cloudflare.RealtimekitPeerEvent]? = nil,
            peerReport: Cloudflare.RealtimekitPeerReport? = nil,
            role: String? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: String? = nil,
            userId: String? = nil
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.displayName = displayName
            self.duration = duration
            self.id = id
            self.joinedAt = joinedAt
            self.leftAt = leftAt
            self.peerEvents = peerEvents
            self.peerReport = peerReport
            self.role = role
            self.sessionId = sessionId
            self.updatedAt = updatedAt
            self.userId = userId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarSandboxRegistrationContactsResult
        public let success: Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle.Success

        @inline(never)
        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarSandboxRegistrationContactsResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarSandboxRegistrationContactsResult,
            success: Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
