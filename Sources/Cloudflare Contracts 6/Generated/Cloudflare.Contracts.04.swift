public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/move"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.Destination
        public var ids: [String]
        public var expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.ExpectedDisposition?
        public var postfixIds: [String]?

        public init(
            destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.Destination,
            ids: [String],
            expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.ExpectedDisposition? = nil,
            postfixIds: [String]? = nil
        ) {
            self.destination = destination
            self.ids = ids
            self.expectedDisposition = expectedDisposition
            self.postfixIds = postfixIds
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create.Success
        public var result: [Cloudflare.EmailSecurityMoveResponseItem]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityMoveResponseItem]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create.Success,
            result: [Cloudflare.EmailSecurityMoveResponseItem]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Inbox": .inbox
            case "JunkEmail": .junkEmail
            case "DeletedItems": .deletedItems
            case "RecoverableItemsDeletions": .recoverableItemsDeletions
            case "RecoverableItemsPurges": .recoverableItemsPurges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbox: "Inbox"
        case .junkEmail: "JunkEmail"
        case .deletedItems: "DeletedItems"
        case .recoverableItemsDeletions: "RecoverableItemsDeletions"
        case .recoverableItemsPurges: "RecoverableItemsPurges"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create.ExpectedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case junkEmail
        case deletedItems
        case recoverableItemsDeletions
        case recoverableItemsPurges
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Request.Create {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create
            func get(accountId: String, investigateId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/preview"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email-security/investigate/bulk/{}")
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "preview"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityMessagePreview

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityMessagePreview) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create.Success,
            result: Cloudflare.EmailSecurityMessagePreview
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityMessagePreview

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityMessagePreview) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get.Success,
            result: Cloudflare.EmailSecurityMessagePreview
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Release: Release.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/release"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create.Success
        public var result: [Cloudflare.EmailSecurityReleaseResponse]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityReleaseResponse]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create.Success,
            result: [Cloudflare.EmailSecurityReleaseResponse]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActionLog: ActionLog.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                investigateId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email-security/investigate/bulk/{}")
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "action_log"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List.Success
        public var result: [Cloudflare.EmailSecurityActionEntry]
        public var resultInfo: Cloudflare.ResultInfo3?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityActionEntry], resultInfo: Cloudflare.ResultInfo3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List.Success,
            result: [Cloudflare.EmailSecurityActionEntry],
            resultInfo: Cloudflare.ResultInfo3?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detections: Detections.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, investigateId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email-security/investigate/bulk/{}")
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "detections"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityMessageDetectionDetails

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityMessageDetectionDetails) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get.Success,
            result: Cloudflare.EmailSecurityMessageDetectionDetails
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, investigateId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email-security/investigate/bulk/{}")
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "raw"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityMessageRaw

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityMessageRaw) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get.Success,
            result: Cloudflare.EmailSecurityMessageRaw
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
