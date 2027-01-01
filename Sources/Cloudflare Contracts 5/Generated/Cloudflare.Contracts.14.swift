public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts5.Accounts.Dlp.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Predefined: Predefined.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create
            func get(accountId: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get
            func replace(
                accountId: String,
                profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace
            func delete(accountId: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var aiContextEnabled: Bool?
        public var allowedMatchCount: Int32?
        public var confidenceThreshold: String?
        public var contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create.ContextAwareness?
        public var entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]?
        public var ocrEnabled: Bool?

        public init(
            profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            aiContextEnabled: Bool? = nil,
            allowedMatchCount: Int32? = nil,
            confidenceThreshold: String? = nil,
            contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create.ContextAwareness? = nil,
            entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
            ocrEnabled: Bool? = nil
        ) {
            self.profileId = profileId
            self.aiContextEnabled = aiContextEnabled
            self.allowedMatchCount = allowedMatchCount
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.entries = entries
            self.ocrEnabled = ocrEnabled
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aiContextEnabled: Bool?
        public var allowedMatchCount: Int32?
        public var confidenceThreshold: String?
        public var contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace.ContextAwareness?
        public var entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]?
        public var ocrEnabled: Bool?

        public init(
            aiContextEnabled: Bool? = nil,
            allowedMatchCount: Int32? = nil,
            confidenceThreshold: String? = nil,
            contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace.ContextAwareness? = nil,
            entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
            ocrEnabled: Bool? = nil
        ) {
            self.aiContextEnabled = aiContextEnabled
            self.allowedMatchCount = allowedMatchCount
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.entries = entries
            self.ocrEnabled = ocrEnabled
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create.Success,
            result: Cloudflare.DlpProfile?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get.Success, result: Cloudflare.DlpProfile?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace.Success,
            result: Cloudflare.DlpProfile?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextAwareness: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var skip: Cloudflare.DlpSkipConfig

        public init(enabled: Bool, skip: Cloudflare.DlpSkipConfig) {
            self.enabled = enabled
            self.skip = skip
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextAwareness: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var skip: Cloudflare.DlpSkipConfig

        public init(enabled: Bool, skip: Cloudflare.DlpSkipConfig) {
            self.enabled = enabled
            self.skip = skip
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var custom: CloudflareContracts5.Accounts.Dlp.Profiles.Custom { get }
            var integration: CloudflareContracts5.Accounts.Dlp.Profiles.Integration { get }
            var predefined: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts5.Accounts.Dlp.Profiles.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List
            func get(accountId: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Profiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/profiles"
        HTTP.Query.form(CloudflareContracts5.Accounts.Dlp.Profiles.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/dlp/profiles/custom")
        "client/v4/accounts"
        \.accountId
        "dlp/profiles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var all: Bool?

        public init(all: Bool? = nil) {
            self.all = all
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List.Success
        public var result: [Cloudflare.DlpProfile]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpProfile]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List.Success, result: [Cloudflare.DlpProfile]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get.Success, result: Cloudflare.DlpProfile?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
