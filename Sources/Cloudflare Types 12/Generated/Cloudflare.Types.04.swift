public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamStorageUseResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamStorageUseResponse.Success
        public var result: Cloudflare.StreamStorageUseResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamStorageUseResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamStorageUseResponse.Success, result: Cloudflare.StreamStorageUseResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamStorageUseResponse.Success {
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

extension Cloudflare.StreamStorageUseResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamStorageUseResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var creator: String?
        @Named("totalStorageMinutes")
        public var totalStorageMinutes: Double?
        @Named("totalStorageMinutesLimit")
        public var totalStorageMinutesLimit: Int64?
        @Named("videoCount")
        public var videoCount: Int64?

        public init(creator: String? = nil, totalStorageMinutes: Double? = nil, totalStorageMinutesLimit: Int64? = nil, videoCount: Int64? = nil) {
            self.creator = creator
            self.totalStorageMinutes = totalStorageMinutes
            self.totalStorageMinutesLimit = totalStorageMinutesLimit
            self.videoCount = videoCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamWatermarkResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamWatermarkResponseCollection.Success
        public var result: [Cloudflare.StreamWatermarks]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.StreamWatermarks]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamWatermarkResponseCollection.Success, result: [Cloudflare.StreamWatermarks]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamWatermarkResponseCollection.Success {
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

extension Cloudflare.StreamWatermarkResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamWatermarkResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamWatermarkResponseSingle.Success
        public var result: Cloudflare.StreamWatermarks?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamWatermarks? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamWatermarkResponseSingle.Success, result: Cloudflare.StreamWatermarks?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamWatermarkResponseSingle.Success {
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

extension Cloudflare.StreamWatermarkResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamWebhookResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamWebhookResponseSingle.Success
        public var result: Cloudflare.StreamWebhookResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamWebhookResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamWebhookResponseSingle.Success, result: Cloudflare.StreamWebhookResponseSingle.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamWebhookResponseSingle.Success {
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

extension Cloudflare.StreamWebhookResponseSingle.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "modified": modified as Any,
                "notificationUrl": notificationUrl as Any,
                "notificationUrl2": notificationUrl2 as Any,
                "secret": secret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.StreamWebhookResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamWebhookResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("notificationUrl")
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("notification_url")
        public var notificationUrl2: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var secret: String?

        public init(
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            notificationUrl2: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            secret: String? = nil
        ) {
            self.modified = modified
            self.notificationUrl = notificationUrl
            self.notificationUrl2 = notificationUrl2
            self.secret = secret
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamAddAudioTrackResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamAddAudioTrackResponse.Success
        public var result: Cloudflare.StreamAdditionalAudio?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamAdditionalAudio? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamAddAudioTrackResponse.Success, result: Cloudflare.StreamAdditionalAudio?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamAddAudioTrackResponse.Success {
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

extension Cloudflare.StreamAddAudioTrackResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamListAudioTrackResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamListAudioTrackResponse.Success
        public var result: Cloudflare.StreamListAudioTrackResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamListAudioTrackResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamListAudioTrackResponse.Success, result: Cloudflare.StreamListAudioTrackResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamListAudioTrackResponse.Success {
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

extension Cloudflare.StreamListAudioTrackResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamListAudioTrackResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var audio: [Cloudflare.StreamAdditionalAudio]?

        public init(audio: [Cloudflare.StreamAdditionalAudio]? = nil) {
            self.audio = audio
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLanguageResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamLanguageResponseCollection.Success
        public var result: [Cloudflare.StreamCaptions]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.StreamCaptions]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamLanguageResponseCollection.Success, result: [Cloudflare.StreamCaptions]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamLanguageResponseCollection.Success {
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

extension Cloudflare.StreamLanguageResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLanguageResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamLanguageResponseSingle.Success
        public var result: Cloudflare.StreamCaptions?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamCaptions? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamLanguageResponseSingle.Success, result: Cloudflare.StreamCaptions?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamLanguageResponseSingle.Success {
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

extension Cloudflare.StreamLanguageResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamDownloadsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamDownloadsResponse.Success
        public var result: Cloudflare.StreamDownloadsResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamDownloadsResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamDownloadsResponse.Success, result: Cloudflare.StreamDownloadsResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamDownloadsResponse.Success {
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

extension Cloudflare.StreamDownloadsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamDownloadsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.StreamDownloads?
        public var `default`: Cloudflare.StreamDownloads?

        public init(audio: Cloudflare.StreamDownloads? = nil, default: Cloudflare.StreamDownloads? = nil) {
            self.audio = audio
            self.`default` = `default`
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamVideoResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamVideoResponseCollection.Success
        public var result: [Cloudflare.StreamVideos]?
        public var range: Int64?
        public var total: Int64?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.StreamVideos]? = nil, range: Int64? = nil, total: Int64? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.range = range
            self.total = total
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.StreamVideoResponseCollection.Success,
            result: [Cloudflare.StreamVideos]?,
            range: Int64?,
            total: Int64?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.range = range
            self.total = total
        }
    }
}

extension Cloudflare.StreamVideoResponseCollection.Success {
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

extension Cloudflare.StreamVideoResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamSignedTokenResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.StreamSignedTokenResponse.Success
        public var result: Cloudflare.StreamSignedTokenResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.StreamSignedTokenResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.StreamSignedTokenResponse.Success, result: Cloudflare.StreamSignedTokenResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.StreamSignedTokenResponse.Success {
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

extension Cloudflare.StreamSignedTokenResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": token.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.StreamSignedTokenResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.StreamSignedTokenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesAssociationResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesAssociationObject]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesAssociationObject]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesAssociationObject]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseCollection5: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCertificateObject3]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesCertificateObject3]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesCertificateObject3]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseSinglePost: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "gateway_managed": .gatewayManaged
            case "access_managed": .accessManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .gatewayManaged: "gateway_managed"
        case .accessManaged: "access_managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case gatewayManaged
        case accessManaged
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ca: Bool?
        public var certificates: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuer: String?
        public var name: String?
        public var serialNumber: String?
        public var signature: String?
        public var type: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result.TypeValue?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            ca: Bool? = nil,
            certificates: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuer: String? = nil,
            name: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            type: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Result.TypeValue? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.ca = ca
            self.certificates = certificates
            self.expiresOn = expiresOn
            self.id = id
            self.issuer = issuer
            self.name = name
            self.serialNumber = serialNumber
            self.signature = signature
            self.type = type
            self.updatedAt = updatedAt
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseSingle5: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "gateway_managed": .gatewayManaged
            case "access_managed": .accessManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .gatewayManaged: "gateway_managed"
        case .accessManaged: "access_managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case gatewayManaged
        case accessManaged
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ca: Bool?
        public var certificates: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuer: String?
        public var name: String?
        public var serialNumber: String?
        public var signature: String?
        public var type: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result.TypeValue?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            ca: Bool? = nil,
            certificates: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuer: String? = nil,
            name: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            type: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Result.TypeValue? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.ca = ca
            self.certificates = certificates
            self.expiresOn = expiresOn
            self.id = id
            self.issuer = issuer
            self.name = name
            self.serialNumber = serialNumber
            self.signature = signature
            self.type = type
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result41: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var http: Cloudflare.Http
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: Int64
        public var workerBinding: Cloudflare.WorkerBinding
        public var endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var format: Cloudflare.CloudflarePipelinesFormat?
        public var schema: Cloudflare.CloudflarePipelinesConnectionSchema?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            http: Cloudflare.Http,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: Int64,
            workerBinding: Cloudflare.WorkerBinding,
            endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            format: Cloudflare.CloudflarePipelinesFormat? = nil,
            schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil
        ) {
            self.createdAt = createdAt
            self.http = http
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.version = version
            self.workerBinding = workerBinding
            self.endpoint = endpoint
            self.format = format
            self.schema = schema
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result42: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.Metadata6?

        public init(metadata: Cloudflare.Metadata6? = nil) {
            self.metadata = metadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCacheKey: Hashable, Sendable, JSON.Coded {
        public var cacheByDeviceType: Bool?
        public var cacheDeceptionArmor: Bool?
        public var customKey: Cloudflare.RulesetsSetCacheSettingsCustomCacheKey?
        public var ignoreQueryStringsOrder: Bool?

        public init(cacheByDeviceType: Bool? = nil, cacheDeceptionArmor: Bool? = nil, customKey: Cloudflare.RulesetsSetCacheSettingsCustomCacheKey? = nil, ignoreQueryStringsOrder: Bool? = nil) {
            self.cacheByDeviceType = cacheByDeviceType
            self.cacheDeceptionArmor = cacheDeceptionArmor
            self.customKey = customKey
            self.ignoreQueryStringsOrder = ignoreQueryStringsOrder
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumSitesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: [Cloudflare.RumSite]?
        public var resultInfo: Cloudflare.RumResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: [Cloudflare.RumSite]? = nil, resultInfo: Cloudflare.RumResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}
