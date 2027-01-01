public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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

extension CloudflareContracts29.Accounts.VulnScanner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CredentialSets: CredentialSets.Interface, Sendable {
        public protocol Interface {
            var credentials: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create
            func get(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get
            func replace(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace
            func update(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update
            func delete(accountId: String, credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.VulnScannerEmptyResponse
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets: HTTP.Interface {}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Query.form(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Body.json(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.VulnScannerEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.VulnScannerEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.VulnScannerCredentialSet]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.VulnScannerCredentialSet]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.VulnScannerCredentialSet]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create.Success
        public var result: Cloudflare.VulnScannerCredentialSet?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredentialSet? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create.Success,
            result: Cloudflare.VulnScannerCredentialSet?,
            resultInfo: JSON?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get.Success
        public var result: Cloudflare.VulnScannerCredentialSet?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredentialSet? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get.Success,
            result: Cloudflare.VulnScannerCredentialSet?,
            resultInfo: JSON?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace.Success
        public var result: Cloudflare.VulnScannerCredentialSet?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredentialSet? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace.Success,
            result: Cloudflare.VulnScannerCredentialSet?,
            resultInfo: JSON?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update.Success
        public var result: Cloudflare.VulnScannerCredentialSet?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredentialSet? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update.Success,
            result: Cloudflare.VulnScannerCredentialSet?,
            resultInfo: JSON?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
