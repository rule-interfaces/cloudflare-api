public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts9.Accounts.Workers.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Assets.Upload.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply>
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/assets/upload"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Assets.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var base64: Bool

        public init(base64: Bool) {
            self.base64 = base64
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply {
    public enum CreateReply: Hashable, Sendable {
        case created(Cloudflare.WorkersCompletedUploadAssetsResponse)
        case accepted(Cloudflare.WorkersUploadAssetsResponse)
    }
}

extension CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 201: .created(try HTTP.Reply.JSON(Cloudflare.WorkersCompletedUploadAssetsResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.WorkersUploadAssetsResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.created(let value), 201): try HTTP.Reply.JSON(Cloudflare.WorkersCompletedUploadAssetsResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.WorkersUploadAssetsResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var upload: CloudflareContracts9.Accounts.Workers.Assets.Upload { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Assets: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "bindings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List.Success
        public var result: [Cloudflare.WorkersBindingItem]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersBindingItem]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List.Success,
            result: [Cloudflare.WorkersBindingItem]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, dispatchNamespace: String, scriptName: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?>
            func replace(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ headers: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.ReplaceHeaders,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseSingle
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.Octets>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.Octets())), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "content"
        HTTP.Header.record(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.ReplaceHeaders.self)
        HTTP.Body.multipart(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfWorkerBodyPart: String?
        public var cfWorkerMainModulePart: String?

        public init(cfWorkerBodyPart: String? = nil, cfWorkerMainModulePart: String? = nil) {
            self.cfWorkerBodyPart = cfWorkerBodyPart
            self.cfWorkerMainModulePart = cfWorkerMainModulePart
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.Values.Metadata>
        public var filesValue: [HTTP.Body.Multipart.File]

        public init(
            metadata: Cloudflare.Encoded<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.Values.Metadata>,
            filesValue: [HTTP.Body.Multipart.File] = []
        ) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.ReplaceHeaders {
    public static var names: [String] { ["CF-WORKER-BODY-PART", "CF-WORKER-MAIN-MODULE-PART"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfWorkerBodyPart: values.cfWorkerBodyPart, cfWorkerMainModulePart: values.cfWorkerMainModulePart)
    }

    public var values: Values { .init(cfWorkerBodyPart: cfWorkerBodyPart, cfWorkerMainModulePart: cfWorkerMainModulePart) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("CF-WORKER-BODY-PART")
        public var cfWorkerBodyPart: String?
        @Named("CF-WORKER-MAIN-MODULE-PART")
        public var cfWorkerMainModulePart: String?

        public init(cfWorkerBodyPart: String? = nil, cfWorkerMainModulePart: String? = nil) {
            self.cfWorkerBodyPart = cfWorkerBodyPart
            self.cfWorkerMainModulePart = cfWorkerMainModulePart
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var bodyPart: String?
        public var mainModule: String?

        public init(bodyPart: String? = nil, mainModule: String? = nil) {
            self.bodyPart = bodyPart
            self.mainModule = mainModule
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, filesValue: files["files"] ?? [])
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}
