public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_7
public import Coder
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts28.Accounts.Stream.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                identifier: String,
                _ request: CloudflareContracts28.Accounts.Stream.Audio.Copy.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamAddAudioTrackResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Audio.Copy: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Audio.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "audio/copy"
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Audio.Copy.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamAddAudioTrackResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamAddAudioTrackResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Audio.Copy {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Audio.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(label: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.label = label
            self.url = url
        }
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            var copy: CloudflareContracts28.Accounts.Stream.Audio.Copy { get }
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamListAudioTrackResponse
            func update(
                accountId: String,
                identifier: String,
                audioIdentifier: String,
                _ request: CloudflareContracts28.Accounts.Stream.Audio.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamAddAudioTrackResponse
            func delete(accountId: String, identifier: String, audioIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Audio: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Audio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/stream/live_inputs/{}", "client/v4/accounts/{}/stream/watermarks/{}")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "audio"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamListAudioTrackResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamListAudioTrackResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Audio.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "audio"
        \.audioIdentifier
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Audio.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamAddAudioTrackResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamAddAudioTrackResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Audio.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "audio"
        \.audioIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Audio {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Audio.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var label: String?

        public init(default: Bool? = nil, label: String? = nil) {
            self.`default` = `default`
            self.label = label
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vtt: Vtt.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, identifier: String, language: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Vtt: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Captions.Vtt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "captions"
        \.language
        "vtt"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captions: Captions.Interface, Sendable {
        public protocol Interface {
            var vtt: CloudflareContracts28.Accounts.Stream.Captions.Vtt { get }
            func list(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseCollection
            func get(accountId: String, identifier: String, language: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle
            func replace(
                accountId: String,
                identifier: String,
                language: String,
                _ request: CloudflareContracts28.Accounts.Stream.Captions.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle
            func delete(accountId: String, identifier: String, language: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete
            func generate(accountId: String, identifier: String, language: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Captions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/stream/live_inputs/{}", "client/v4/accounts/{}/stream/watermarks/{}")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "captions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLanguageResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLanguageResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/stream/live_inputs/{}/outputs")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "captions"
        \.language
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLanguageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLanguageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "captions"
        \.language
        HTTP.Body.multipart(CloudflareContracts28.Accounts.Stream.Captions.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLanguageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLanguageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "captions"
        \.language
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "captions"
        \.language
        "generate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLanguageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLanguageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Captions.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Stream.Captions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete.Success
        public var result: String?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete.Success, result: String?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: values.file)
    }

    public var values: Values { .init(file: file) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete.Success {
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

extension CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
