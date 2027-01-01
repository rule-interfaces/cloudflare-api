public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImpersonationRegistry: ImpersonationRegistry.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create
            func get(
                accountId: String,
                impersonationRegistryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get
            func update(
                accountId: String,
                impersonationRegistryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update
            func delete(
                accountId: String,
                impersonationRegistryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/impersonation_registry"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/impersonation_registry"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/impersonation_registry"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email-security/settings/impersonation_registry"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/impersonation_registry"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Order?
        public var direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Direction?
        public var provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Provenance?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Direction? = nil,
            provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Provenance? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.direction = direction
            self.provenance = provenance
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var isEmailRegex: Bool
        public var name: String
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var directoryId: Int64?
        public var directoryNodeId: Int64?
        public var externalDirectoryNodeId: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create.Provenance?

        public init(
            email: String,
            isEmailRegex: Bool,
            name: String,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            directoryId: Int64? = nil,
            directoryNodeId: Int64? = nil,
            externalDirectoryNodeId: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create.Provenance? = nil
        ) {
            self.email = email
            self.isEmailRegex = isEmailRegex
            self.name = name
            self.comments = comments
            self.createdAt = createdAt
            self.directoryId = directoryId
            self.directoryNodeId = directoryNodeId
            self.externalDirectoryNodeId = externalDirectoryNodeId
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.provenance = provenance
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var directoryId: Int64?
        public var directoryNodeId: Int64?
        public var email: String?
        public var externalDirectoryNodeId: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isEmailRegex: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update.Provenance?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            directoryId: Int64? = nil,
            directoryNodeId: Int64? = nil,
            email: String? = nil,
            externalDirectoryNodeId: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isEmailRegex: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update.Provenance? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.directoryId = directoryId
            self.directoryNodeId = directoryNodeId
            self.email = email
            self.externalDirectoryNodeId = externalDirectoryNodeId
            self.id = id
            self.isEmailRegex = isEmailRegex
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.name = name
            self.provenance = provenance
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecurityImpersonationRegistry]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecurityImpersonationRegistry]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecurityImpersonationRegistry]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityImpersonationRegistry?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityImpersonationRegistry? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create.Success,
            result: Cloudflare.EmailSecurityImpersonationRegistry?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityImpersonationRegistry?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityImpersonationRegistry? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get.Success,
            result: Cloudflare.EmailSecurityImpersonationRegistry?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update.Success
        public var result: Cloudflare.EmailSecurityImpersonationRegistry?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityImpersonationRegistry? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update.Success,
            result: Cloudflare.EmailSecurityImpersonationRegistry?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete.Success
        public var result: Cloudflare.EmailSecurityDeletedImpersonationRegistry?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDeletedImpersonationRegistry? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete.Success,
            result: Cloudflare.EmailSecurityDeletedImpersonationRegistry?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Provenance {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case email
        case createdAt = "created_at"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery {
    public enum Provenance: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a1sInternal = "A1S_INTERNAL"
        case snoopyCasbOffice365 = "SNOOPY-CASB_OFFICE_365"
        case snoopyOffice365 = "SNOOPY-OFFICE_365"
        case snoopyGoogleDirectory = "SNOOPY-GOOGLE_DIRECTORY"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create.Provenance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A1S_INTERNAL": .a1sInternal
            case "SNOOPY-CASB_OFFICE_365": .snoopyCasbOffice365
            case "SNOOPY-OFFICE_365": .snoopyOffice365
            case "SNOOPY-GOOGLE_DIRECTORY": .snoopyGoogleDirectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a1sInternal: "A1S_INTERNAL"
        case .snoopyCasbOffice365: "SNOOPY-CASB_OFFICE_365"
        case .snoopyOffice365: "SNOOPY-OFFICE_365"
        case .snoopyGoogleDirectory: "SNOOPY-GOOGLE_DIRECTORY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create {
    public enum Provenance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a1sInternal
        case snoopyCasbOffice365
        case snoopyOffice365
        case snoopyGoogleDirectory
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update.Provenance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A1S_INTERNAL": .a1sInternal
            case "SNOOPY-CASB_OFFICE_365": .snoopyCasbOffice365
            case "SNOOPY-OFFICE_365": .snoopyOffice365
            case "SNOOPY-GOOGLE_DIRECTORY": .snoopyGoogleDirectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a1sInternal: "A1S_INTERNAL"
        case .snoopyCasbOffice365: "SNOOPY-CASB_OFFICE_365"
        case .snoopyOffice365: "SNOOPY-OFFICE_365"
        case .snoopyGoogleDirectory: "SNOOPY-GOOGLE_DIRECTORY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update {
    public enum Provenance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a1sInternal
        case snoopyCasbOffice365
        case snoopyOffice365
        case snoopyGoogleDirectory
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
