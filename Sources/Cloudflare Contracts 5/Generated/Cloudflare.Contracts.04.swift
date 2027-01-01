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
    public struct DataTagCategories: DataTagCategories.Interface, Sendable {
        public protocol Interface {
            var dataTags: CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create
            func get(accountId: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get
            func replace(
                accountId: String,
                categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace
            func delete(accountId: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_categories"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_categories"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_categories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var tags: [Cloudflare.DlpNewDataTag]?
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String, description: String? = nil, tags: [Cloudflare.DlpNewDataTag]? = nil, templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.description = description
            self.tags = tags
            self.templateId = templateId
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var tags: [Cloudflare.DlpDataTagCategoryTagUpdate]?

        public init(description: String? = nil, name: String? = nil, tags: [Cloudflare.DlpDataTagCategoryTagUpdate]? = nil) {
            self.description = description
            self.name = name
            self.tags = tags
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List.Success
        public var result: [Cloudflare.DlpDataTagCategory]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpDataTagCategory]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List.Success,
            result: [Cloudflare.DlpDataTagCategory]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create.Success
        public var result: Cloudflare.DlpDataTagCategory?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDataTagCategory? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create.Success,
            result: Cloudflare.DlpDataTagCategory?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get.Success
        public var result: Cloudflare.DlpDataTagCategory?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDataTagCategory? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get.Success,
            result: Cloudflare.DlpDataTagCategory?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace.Success
        public var result: Cloudflare.DlpDataTagCategory?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDataTagCategory? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace.Success,
            result: Cloudflare.DlpDataTagCategory?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataTagCategoryTemplates: DataTagCategoryTemplates.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List
            func get(accountId: String, templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_category_templates"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/data_tag_category_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List.Success
        public var result: [Cloudflare.DlpDataTagCategoryTemplate]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpDataTagCategoryTemplate]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List.Success,
            result: [Cloudflare.DlpDataTagCategoryTemplate]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get.Success
        public var result: Cloudflare.DlpDataTagCategoryTemplate?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpDataTagCategoryTemplate? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get.Success,
            result: Cloudflare.DlpDataTagCategoryTemplate?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
