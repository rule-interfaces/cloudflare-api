public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts6.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get
            func replace(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace
            func update(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.Dlp.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update
            func delete(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings: HTTP.Interface {}

extension CloudflareContracts6.Accounts.Dlp.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/settings"
        HTTP.Body.json(CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dlp/settings"
        HTTP.Body.json(CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aiContextAnalysis: Bool?
        public var ocr: Bool?
        public var payloadLogging: CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging?

        public init(aiContextAnalysis: Bool? = nil, ocr: Bool? = nil, payloadLogging: CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging? = nil) {
            self.aiContextAnalysis = aiContextAnalysis
            self.ocr = ocr
            self.payloadLogging = payloadLogging
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var aiContextAnalysis: Bool?
        public var ocr: Bool?
        public var payloadLogging: CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging?

        public init(aiContextAnalysis: Bool? = nil, ocr: Bool? = nil, payloadLogging: CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging? = nil) {
            self.aiContextAnalysis = aiContextAnalysis
            self.ocr = ocr
            self.payloadLogging = payloadLogging
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get.Success
        public var result: Cloudflare.DlpDlpSettings?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDlpSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get.Success, result: Cloudflare.DlpDlpSettings?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace.Success
        public var result: Cloudflare.DlpDlpSettings?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDlpSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace.Success, result: Cloudflare.DlpDlpSettings?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update.Success
        public var result: Cloudflare.DlpDlpSettings?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDlpSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update.Success, result: Cloudflare.DlpDlpSettings?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete.Success
        public var result: Cloudflare.DlpDlpSettings?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDlpSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete.Success, result: Cloudflare.DlpDlpSettings?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging.MaskingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "clear": .clear
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .clear: "clear"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging {
    public enum MaskingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case clear
        case `default`
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadLogging: Hashable, Sendable, JSON.Coded {
        public var maskingLevel: CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging.MaskingLevel?
        public var publicKey: String?

        public init(maskingLevel: CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging.MaskingLevel? = nil, publicKey: String? = nil) {
            self.maskingLevel = maskingLevel
            self.publicKey = publicKey
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging.MaskingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "clear": .clear
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .clear: "clear"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging {
    public enum MaskingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case clear
        case `default`
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadLogging: Hashable, Sendable, JSON.Coded {
        public var maskingLevel: CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging.MaskingLevel?
        public var publicKey: String?

        public init(maskingLevel: CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging.MaskingLevel? = nil, publicKey: String? = nil) {
            self.maskingLevel = maskingLevel
            self.publicKey = publicKey
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProximityWords: ProximityWords.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create
            func get(accountId: String, validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get
            func replace(
                accountId: String,
                validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace
            func delete(
                accountId: String,
                validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords: HTTP.Interface {}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/validators/proximity_words"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/validators/proximity_words"
        HTTP.Body.json(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/validators/proximity_words"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/validators/proximity_words"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/validators/proximity_words"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var words: [Cloudflare.DlpProximityWord]

        public init(name: String, words: [Cloudflare.DlpProximityWord]) {
            self.name = name
            self.words = words
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var words: [Cloudflare.DlpProximityWord]

        public init(name: String, words: [Cloudflare.DlpProximityWord]) {
            self.name = name
            self.words = words
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List.Success
        public var result: [Cloudflare.DlpProximityWordValidator]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpProximityWordValidator]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List.Success,
            result: [Cloudflare.DlpProximityWordValidator]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create.Success
        public var result: Cloudflare.DlpProximityWordValidator?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProximityWordValidator? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create.Success,
            result: Cloudflare.DlpProximityWordValidator?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get.Success
        public var result: Cloudflare.DlpProximityWordValidator?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProximityWordValidator? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get.Success,
            result: Cloudflare.DlpProximityWordValidator?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace.Success
        public var result: Cloudflare.DlpProximityWordValidator?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProximityWordValidator? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace.Success,
            result: Cloudflare.DlpProximityWordValidator?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
