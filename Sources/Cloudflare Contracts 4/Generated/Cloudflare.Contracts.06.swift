public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parts: Parts.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                projectType: String,
                requestId: String,
                partNumber: Int64,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Request.ReplaceQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets/multipart/parts"
        \.partNumber
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var key: String
        public var uploadId: String

        public init(key: String, uploadId: String) {
            self.key = key
            self.uploadId = uploadId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var etag: String
        public var partNumber: Int64

        public init(etag: String, partNumber: Int64) {
            self.etag = etag
            self.partNumber = partNumber
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Multipart: Multipart.Interface, Sendable {
        public protocol Interface {
            var abort: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort { get }
            var complete: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete { get }
            var parts: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts { get }
            func create(
                accountId: String,
                projectType: String,
                requestId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets/multipart"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contentType: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create.ContentType
        public var fileName: String
        public var fileSize: Int64

        public init(contentType: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create.ContentType, fileName: String, fileSize: Int64) {
            self.contentType = contentType
            self.fileName = fileName
            self.fileSize = fileSize
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "image/png": .imagePng
            case "image/gif": .imageGif
            case "application/pdf": .applicationPdf
            case "text/plain": .textPlain
            case "application/msword": .applicationMsword
            case "application/vnd.openxmlformats-officedocument.wordprocessingml.document": .applicationVndOpenxmlformatsOfficedocumentWordprocessingmlDocument
            case "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet": .applicationVndOpenxmlformatsOfficedocumentSpreadsheetmlSheet
            case "application/toml": .applicationToml
            case "text/x-toml": .textXToml
            case "application/json": .applicationJson
            case "text/yaml": .textYaml
            case "application/yaml": .applicationYaml
            case "text/x-yaml": .textXYaml
            case "application/zip": .applicationZip
            case "application/x-zip-compressed": .applicationXZipCompressed
            case "text/csv": .textCsv
            case "application/octet-stream": .applicationOctetStream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageJpeg: "image/jpeg"
        case .imagePng: "image/png"
        case .imageGif: "image/gif"
        case .applicationPdf: "application/pdf"
        case .textPlain: "text/plain"
        case .applicationMsword: "application/msword"
        case .applicationVndOpenxmlformatsOfficedocumentWordprocessingmlDocument: "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
        case .applicationVndOpenxmlformatsOfficedocumentSpreadsheetmlSheet: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        case .applicationToml: "application/toml"
        case .textXToml: "text/x-toml"
        case .applicationJson: "application/json"
        case .textYaml: "text/yaml"
        case .applicationYaml: "application/yaml"
        case .textXYaml: "text/x-yaml"
        case .applicationZip: "application/zip"
        case .applicationXZipCompressed: "application/x-zip-compressed"
        case .textCsv: "text/csv"
        case .applicationOctetStream: "application/octet-stream"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case imagePng
        case imageGif
        case applicationPdf
        case textPlain
        case applicationMsword
        case applicationVndOpenxmlformatsOfficedocumentWordprocessingmlDocument
        case applicationVndOpenxmlformatsOfficedocumentSpreadsheetmlSheet
        case applicationToml
        case textXToml
        case applicationJson
        case textYaml
        case applicationYaml
        case textXYaml
        case applicationZip
        case applicationXZipCompressed
        case textCsv
        case applicationOctetStream
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var key: String
        public var partCount: Int64
        public var partSize: Int64
        public var uploadId: String

        public init(id: String, key: String, partCount: Int64, partSize: Int64, uploadId: String) {
            self.id = id
            self.key = key
            self.partCount = partCount
            self.partSize = partSize
            self.uploadId = uploadId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                projectType: String,
                requestId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets/upload"
        HTTP.Body.multipart(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var source: HTTP.Body.Multipart.File?
        public var description: String?
        public var metadata: String?

        public init(file: HTTP.Body.Multipart.File? = nil, source: HTTP.Body.Multipart.File? = nil, description: String? = nil, metadata: String? = nil) {
            self.file = file
            self.source = source
            self.description = description
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Reply.Create.Properties
        public var type: String

        public init(properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Reply.Create.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first, source: files["source"]?.first, description: values.description, metadata: values.metadata)
    }

    public var values: Values { .init(description: description, metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        parts["source"] = source.map { [$0] }
        return parts
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var metadata: String?

        public init(description: String? = nil, metadata: String? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: Cloudflare.Items
        public var downloadable: Cloudflare.Properties2
        @Named("expiresAt")
        public var expiresAt: Cloudflare.ExpiresAt
        @Named("fileName")
        public var fileName: Cloudflare.Items
        @Named("fileSize")
        public var fileSize: Cloudflare.Items
        public var id: Cloudflare.Items
        public var isCloudflareTeam: Cloudflare.Properties2
        public var metadata: Cloudflare.Metadata5
        public var origin: Cloudflare.Items
        public var state: Cloudflare.Items
        public var tlp: Cloudflare.Tlp
        @Named("uploadedAt")
        public var uploadedAt: Cloudflare.Items

        public init(
            contentType: Cloudflare.Items,
            downloadable: Cloudflare.Properties2,
            expiresAt: Cloudflare.ExpiresAt,
            fileName: Cloudflare.Items,
            fileSize: Cloudflare.Items,
            id: Cloudflare.Items,
            isCloudflareTeam: Cloudflare.Properties2,
            metadata: Cloudflare.Metadata5,
            origin: Cloudflare.Items,
            state: Cloudflare.Items,
            tlp: Cloudflare.Tlp,
            uploadedAt: Cloudflare.Items
        ) {
            self.contentType = contentType
            self.downloadable = downloadable
            self.expiresAt = expiresAt
            self.fileName = fileName
            self.fileSize = fileSize
            self.id = id
            self.isCloudflareTeam = isCloudflareTeam
            self.metadata = metadata
            self.origin = origin
            self.state = state
            self.tlp = tlp
            self.uploadedAt = uploadedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectType: String, requestId: String, assetId: String) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Download: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets"
        \.assetId
        "download"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var list: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List { get }
            var multipart: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart { get }
            var upload: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload { get }
            var download: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Download { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                projectType: String,
                requestId: String,
                _ headers: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.CreateHeaders,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.Messages3
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "messages/new"
        HTTP.Header.record(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var attachmentAssetIds: [String]?
        public var authorId: String?
        public var authorName: String?
        public var publish: Bool?
        public var tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create.Tlp?

        public init(
            content: String,
            attachmentAssetIds: [String]? = nil,
            authorId: String? = nil,
            authorName: String? = nil,
            publish: Bool? = nil,
            tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create.Tlp? = nil
        ) {
            self.content = content
            self.attachmentAssetIds = attachmentAssetIds
            self.authorId = authorId
            self.authorName = authorName
            self.publish = publish
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "green": .green
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "red": .red
            case "white": .white
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .green: "green"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .red: "red"
        case .white: "white"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case green
        case amber
        case amberStrict
        case red
        case white
        case other(String)
    }
}
