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
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var references: CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References { get }
            func delete(
                accountId: String,
                profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/integration"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var recursive: Int32?

        public init(recursive: Int32? = nil) {
            self.recursive = recursive
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get
            func create(
                accountId: String,
                profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create
            func replace(
                accountId: String,
                profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "config"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/predefined"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "config"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var aiContextEnabled: Bool?
        public var allowedMatchCount: Int32?
        public var confidenceThreshold: String?
        public var enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]?
        public var ocrEnabled: Bool?

        public init(
            aiContextEnabled: Bool? = nil,
            allowedMatchCount: Int32? = nil,
            confidenceThreshold: String? = nil,
            enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
            ocrEnabled: Bool? = nil
        ) {
            self.aiContextEnabled = aiContextEnabled
            self.allowedMatchCount = allowedMatchCount
            self.confidenceThreshold = confidenceThreshold
            self.enabledEntries = enabledEntries
            self.entries = entries
            self.ocrEnabled = ocrEnabled
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aiContextEnabled: Bool?
        public var allowedMatchCount: Int32?
        public var confidenceThreshold: String?
        public var enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]?
        public var ocrEnabled: Bool?

        public init(
            aiContextEnabled: Bool? = nil,
            allowedMatchCount: Int32? = nil,
            confidenceThreshold: String? = nil,
            enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
            ocrEnabled: Bool? = nil
        ) {
            self.aiContextEnabled = aiContextEnabled
            self.allowedMatchCount = allowedMatchCount
            self.confidenceThreshold = confidenceThreshold
            self.enabledEntries = enabledEntries
            self.entries = entries
            self.ocrEnabled = ocrEnabled
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get.Success
        public var result: Cloudflare.DlpPredefinedProfileConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpPredefinedProfileConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get.Success,
            result: Cloudflare.DlpPredefinedProfileConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create.Success
        public var result: Cloudflare.DlpPredefinedProfileConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpPredefinedProfileConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create.Success,
            result: Cloudflare.DlpPredefinedProfileConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace.Success
        public var result: Cloudflare.DlpPredefinedProfileConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpPredefinedProfileConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace.Success,
            result: Cloudflare.DlpPredefinedProfileConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
