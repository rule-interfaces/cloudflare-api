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

extension CloudflareContracts29.Accounts.Vectorize {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var indexes: CloudflareContracts29.Accounts.Vectorize.V2.Indexes { get }
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2: HTTP.Interface {}

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vectorize: Vectorize.Interface, Sendable {
        public protocol Interface {
            var indexes: CloudflareContracts29.Accounts.Vectorize.Indexes { get }
            var v2: CloudflareContracts29.Accounts.Vectorize.V2 { get }
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize: HTTP.Interface {}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List
            func create(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create
            func get(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get
            func replace(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace
            func update(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update
            func delete(
                accountId: String,
                credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.VulnScannerEmptyResponse
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials: HTTP.Interface {}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credentials"
        HTTP.Query.form(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credentials"
        HTTP.Body.json(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "vuln_scanner/credential_sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.VulnScannerEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.VulnScannerEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create.Location
        public var locationName: String
        public var name: String
        public var value: String

        public init(location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create.Location, locationName: String, name: String, value: String) {
            self.location = location
            self.locationName = locationName
            self.name = name
            self.value = value
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace.Location
        public var locationName: String
        public var name: String
        public var value: String

        public init(location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace.Location, locationName: String, name: String, value: String) {
            self.location = location
            self.locationName = locationName
            self.name = name
            self.value = value
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update.Location?
        public var locationName: String?
        public var name: String?
        public var value: String?

        public init(
            location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update.Location? = nil,
            locationName: String? = nil,
            name: String? = nil,
            value: String? = nil
        ) {
            self.location = location
            self.locationName = locationName
            self.name = name
            self.value = value
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.VulnScannerCredential]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.VulnScannerCredential]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.VulnScannerCredential]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create.Success
        public var result: Cloudflare.VulnScannerCredential?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredential? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create.Success,
            result: Cloudflare.VulnScannerCredential?,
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get.Success
        public var result: Cloudflare.VulnScannerCredential?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredential? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get.Success,
            result: Cloudflare.VulnScannerCredential?,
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace.Success
        public var result: Cloudflare.VulnScannerCredential?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredential? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace.Success,
            result: Cloudflare.VulnScannerCredential?,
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update.Success
        public var result: Cloudflare.VulnScannerCredential?
        public var resultInfo: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.VulnScannerCredential? = nil, resultInfo: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update.Success,
            result: Cloudflare.VulnScannerCredential?,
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create.Location {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "location": location as Any,
                "locationName": locationName as Any,
                "name": name as Any,
                "value": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace.Location {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "location": location as Any,
                "locationName": locationName as Any,
                "name": name as Any,
                "value": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update.Location {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "location": location as Any,
                "locationName": locationName as Any,
                "name": name as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update.Success {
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

extension CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
