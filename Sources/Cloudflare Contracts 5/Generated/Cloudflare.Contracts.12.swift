public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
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

extension CloudflareContracts5.Accounts.Dlp.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create
            func get(accountId: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get
            func replace(
                accountId: String,
                profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace
            func delete(accountId: String, profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/custom"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/custom"
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/custom"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/custom"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/custom"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom {
    public enum Request {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var aiContextEnabled: Bool?
        public var allowedMatchCount: Int32?
        public var confidenceThreshold: String?
        public var contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create.ContextAwareness?
        public var dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var entries: [Cloudflare.DlpEntryOfNewProfile]?
        public var ocrEnabled: Bool?
        public var sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]?
        public var sharedEntries: [Cloudflare.DlpNewSharedEntry]?

        public init(
            name: String,
            aiContextEnabled: Bool? = nil,
            allowedMatchCount: Int32? = nil,
            confidenceThreshold: String? = nil,
            contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create.ContextAwareness? = nil,
            dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            entries: [Cloudflare.DlpEntryOfNewProfile]? = nil,
            ocrEnabled: Bool? = nil,
            sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil,
            sharedEntries: [Cloudflare.DlpNewSharedEntry]? = nil
        ) {
            self.name = name
            self.aiContextEnabled = aiContextEnabled
            self.allowedMatchCount = allowedMatchCount
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.dataClasses = dataClasses
            self.dataTags = dataTags
            self.description = description
            self.entries = entries
            self.ocrEnabled = ocrEnabled
            self.sensitivityLevels = sensitivityLevels
            self.sharedEntries = sharedEntries
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var aiContextEnabled: Bool?
        public var allowedMatchCount: Int32?
        public var confidenceThreshold: String?
        public var contextAwareness: Cloudflare.DlpContextAwareness?
        public var dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var entries: [Cloudflare.DlpProfileEntryUpdate]?
        public var ocrEnabled: Bool?
        public var sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]?
        public var sharedEntries: [Cloudflare.DlpSharedEntryUpdate]?

        public init(
            name: String,
            aiContextEnabled: Bool? = nil,
            allowedMatchCount: Int32? = nil,
            confidenceThreshold: String? = nil,
            contextAwareness: Cloudflare.DlpContextAwareness? = nil,
            dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            entries: [Cloudflare.DlpProfileEntryUpdate]? = nil,
            ocrEnabled: Bool? = nil,
            sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil,
            sharedEntries: [Cloudflare.DlpSharedEntryUpdate]? = nil
        ) {
            self.name = name
            self.aiContextEnabled = aiContextEnabled
            self.allowedMatchCount = allowedMatchCount
            self.confidenceThreshold = confidenceThreshold
            self.contextAwareness = contextAwareness
            self.dataClasses = dataClasses
            self.dataTags = dataTags
            self.description = description
            self.entries = entries
            self.ocrEnabled = ocrEnabled
            self.sensitivityLevels = sensitivityLevels
            self.sharedEntries = sharedEntries
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List.Success
        public var result: [Cloudflare.DlpCustomProfile]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DlpCustomProfile]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List.Success,
            result: [Cloudflare.DlpCustomProfile]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create.Success, result: Cloudflare.DlpProfile?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get.Success, result: Cloudflare.DlpProfile?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace.Success
        public var result: Cloudflare.DlpProfile?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpProfile? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace.Success, result: Cloudflare.DlpProfile?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References: HTTP.Interface {}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dlp/profiles/integration"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References {
    public enum Reply {}
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get.Success
        public var result: Cloudflare.DlpIntegrationProfileReferences?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlpIntegrationProfileReferences? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get.Success,
            result: Cloudflare.DlpIntegrationProfileReferences?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get.Success {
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

extension CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
