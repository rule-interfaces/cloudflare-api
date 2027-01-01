public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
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
    public struct Scans: Scans.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts29.Accounts.VulnScanner.Scans.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List
            func create(accountId: String, _ request: Cloudflare.VulnScannerCreateBolaScanRequest) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create
            func get(accountId: String, scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get
            func delete(accountId: String, scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans: HTTP.Interface {}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/scans"
        HTTP.Query.form(CloudflareContracts29.Accounts.VulnScanner.Scans.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/scans"
        HTTP.Body.json(Cloudflare.VulnScannerCreateBolaScanRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/scans"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/scans"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Request {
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.VulnScannerScan]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.VulnScannerScan]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.VulnScannerScan]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create.Success
        public var result: Cloudflare.VulnScannerScan?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerScan? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create.Success,
            result: Cloudflare.VulnScannerScan?,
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get.Success
        public var result: Cloudflare.VulnScannerScan?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerScan? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get.Success,
            result: Cloudflare.VulnScannerScan?,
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete.Success
        public var result: Cloudflare.VulnScannerDeleteScanResponse?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerDeleteScanResponse? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete.Success,
            result: Cloudflare.VulnScannerDeleteScanResponse?,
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
