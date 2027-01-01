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

extension CloudflareContracts5.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPromptTopics: CustomPromptTopics.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create
            func get(accountId: String, entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get
            func replace(
                accountId: String,
                entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace
            func delete(accountId: String, entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/custom_prompt_topics"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/custom_prompt_topics"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/custom_prompt_topics"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/custom_prompt_topics"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/custom_prompt_topics"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var topic: String
        public var description: String?
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(enabled: Bool, name: String, topic: String, description: String? = nil, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.enabled = enabled
            self.name = name
            self.topic = topic
            self.description = description
            self.profileId = profileId
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var topic: String
        public var description: String?

        public init(enabled: Bool, name: String, topic: String, description: String? = nil) {
            self.enabled = enabled
            self.name = name
            self.topic = topic
            self.description = description
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List.Success
        public var result: [Cloudflare.DlpCustomPromptTopic]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpCustomPromptTopic]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List.Success,
            result: [Cloudflare.DlpCustomPromptTopic]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create.Success
        public var result: Cloudflare.DlpCustomPromptTopic?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpCustomPromptTopic? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create.Success,
            result: Cloudflare.DlpCustomPromptTopic?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get.Success
        public var result: Cloudflare.DlpCustomPromptTopic?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpCustomPromptTopic? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get.Success,
            result: Cloudflare.DlpCustomPromptTopic?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace.Success
        public var result: Cloudflare.DlpCustomPromptTopic?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpCustomPromptTopic? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace.Success,
            result: Cloudflare.DlpCustomPromptTopic?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List.Success {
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

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete.Success {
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

extension CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
