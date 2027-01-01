public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamKeyResponseCollection
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamKeyGenerationResponse
            func delete(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Keys: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamKeyResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamKeyResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamKeyGenerationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamKeyGenerationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream/keys"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outputs: Outputs.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, liveInputIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseCollection
            func create(
                accountId: String,
                liveInputIdentifier: String,
                _ request: CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseSingle
            func replace(
                accountId: String,
                liveInputIdentifier: String,
                outputIdentifier: String,
                _ request: CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseSingle
            func delete(accountId: String, liveInputIdentifier: String, outputIdentifier: String) async throws(Cloudflare.Failure) -> JSON
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "outputs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamOutputResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamOutputResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "outputs"
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamOutputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamOutputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "outputs"
        \.outputIdentifier
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamOutputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamOutputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "outputs"
        \.outputIdentifier
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("streamKey")
        public var streamKey: String
        public var url: String
        public var enabled: Bool?

        public init(streamKey: String, url: String, enabled: Bool? = nil) {
            self.streamKey = streamKey
            self.url = url
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "streamKey": "hidden",
                "url": "hidden",
                "enabled": enabled as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveInputs: LiveInputs.Interface, Sendable {
        public protocol Interface {
            var outputs: CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs { get }
            func list(accountId: String, _ query: CloudflareContracts28.Accounts.Stream.LiveInputs.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseCollection
            func create(
                accountId: String,
                _ headers: CloudflareContracts28.Accounts.Stream.LiveInputs.Request.CreateHeaders,
                _ request: CloudflareContracts28.Accounts.Stream.LiveInputs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle
            func get(accountId: String, liveInputIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle
            func replace(
                accountId: String,
                liveInputIdentifier: String,
                _ request: CloudflareContracts28.Accounts.Stream.LiveInputs.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle
            func delete(accountId: String, liveInputIdentifier: String) async throws(Cloudflare.Failure) -> JSON
            func disable(accountId: String, liveInputIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle
            func enable(accountId: String, liveInputIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle
            func rotateKeys(accountId: String, liveInputIdentifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        HTTP.Query.form(CloudflareContracts28.Accounts.Stream.LiveInputs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        HTTP.Header.record(CloudflareContracts28.Accounts.Stream.LiveInputs.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.LiveInputs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.LiveInputs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "disable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "enable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.RotateKeys: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/live_inputs"
        \.liveInputIdentifier
        "rotate_keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamLiveInputResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamLiveInputResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeCounts: Bool?

        public init(includeCounts: Bool? = nil) {
            self.includeCounts = includeCounts
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("defaultCreator")
        public var defaultCreator: String?
        @Named("deleteRecordingAfterDays")
        public var deleteRecordingAfterDays: Int64?
        public var enabled: Bool?
        public var meta: JSON?
        @Named("preferLowLatency")
        public var preferLowLatency: Bool?
        public var recording: Cloudflare.StreamLiveInputRecordingSettings?

        public init(
            defaultCreator: String? = nil,
            deleteRecordingAfterDays: Int64? = nil,
            enabled: Bool? = nil,
            meta: JSON? = nil,
            preferLowLatency: Bool? = nil,
            recording: Cloudflare.StreamLiveInputRecordingSettings? = nil
        ) {
            self.defaultCreator = defaultCreator
            self.deleteRecordingAfterDays = deleteRecordingAfterDays
            self.enabled = enabled
            self.meta = meta
            self.preferLowLatency = preferLowLatency
            self.recording = recording
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("defaultCreator")
        public var defaultCreator: String?
        @Named("deleteRecordingAfterDays")
        public var deleteRecordingAfterDays: Int64?
        public var enabled: Bool?
        public var meta: JSON?
        @Named("preferLowLatency")
        public var preferLowLatency: Bool?
        public var recording: Cloudflare.StreamLiveInputRecordingSettings?

        public init(
            defaultCreator: String? = nil,
            deleteRecordingAfterDays: Int64? = nil,
            enabled: Bool? = nil,
            meta: JSON? = nil,
            preferLowLatency: Bool? = nil,
            recording: Cloudflare.StreamLiveInputRecordingSettings? = nil
        ) {
            self.defaultCreator = defaultCreator
            self.deleteRecordingAfterDays = deleteRecordingAfterDays
            self.enabled = enabled
            self.meta = meta
            self.preferLowLatency = preferLowLatency
            self.recording = recording
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts28.Accounts.Stream.LiveInputs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
