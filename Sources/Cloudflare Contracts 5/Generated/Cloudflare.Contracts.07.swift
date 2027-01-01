public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts5.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DocumentFingerprints: DocumentFingerprints.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create
            func get(
                accountId: String,
                documentFingerprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get
            func update(
                accountId: String,
                documentFingerprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update
            func replace(
                accountId: String,
                documentFingerprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace
            func delete(accountId: String, documentFingerprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/document_fingerprints"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/document_fingerprints"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/document_fingerprints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/document_fingerprints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/document_fingerprints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.multipart(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/document_fingerprints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var matchPercent: Int32
        public var name: String
        public var description: String?

        public init(matchPercent: Int32, name: String, description: String? = nil) {
            self.matchPercent = matchPercent
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var matchPercent: Int32?
        public var name: String?

        public init(description: String? = nil, matchPercent: Int32? = nil, name: String? = nil) {
            self.description = description
            self.matchPercent = matchPercent
            self.name = name
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List.Success
        public var result: [Cloudflare.DlpDocumentFingerprint]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpDocumentFingerprint]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List.Success,
            result: [Cloudflare.DlpDocumentFingerprint]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create.Success
        public var result: Cloudflare.DlpDocumentFingerprint?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDocumentFingerprint? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create.Success,
            result: Cloudflare.DlpDocumentFingerprint?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get.Success
        public var result: Cloudflare.DlpDocumentFingerprint?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDocumentFingerprint? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get.Success,
            result: Cloudflare.DlpDocumentFingerprint?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update.Success
        public var result: Cloudflare.DlpDocumentFingerprint?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDocumentFingerprint? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update.Success,
            result: Cloudflare.DlpDocumentFingerprint?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace.Success
        public var result: Cloudflare.DlpDocumentFingerprintUpload?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDocumentFingerprintUpload? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace.Success,
            result: Cloudflare.DlpDocumentFingerprintUpload?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
