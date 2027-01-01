public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts.R2.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sippy: Sippy.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get
            func replace(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace
            func delete(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "sippy"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "sippy"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "sippy"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case r2EnableSippyAws(Cloudflare.R2EnableSippyAws)
        indirect case r2EnableSippyGcs(Cloudflare.R2EnableSippyGcs)
        indirect case r2EnableSippyS3(Cloudflare.R2EnableSippyS3)
        indirect case r2EnableSippyAzure(Cloudflare.R2EnableSippyAzure)
        case other(JSON)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2Sippy
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Sippy) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Sippy, success: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2Sippy
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Sippy) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Sippy, success: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Result
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Result,
            success: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .r2EnableSippyAws(try Cloudflare.R2EnableSippyAws.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .r2EnableSippyGcs(try Cloudflare.R2EnableSippyGcs.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .r2EnableSippyS3(try Cloudflare.R2EnableSippyS3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .r2EnableSippyAzure(try Cloudflare.R2EnableSippyAzure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .r2EnableSippyAws(let value): try Cloudflare.R2EnableSippyAws.coder.json(value)
                case .r2EnableSippyGcs(let value): try Cloudflare.R2EnableSippyGcs.coder.json(value)
                case .r2EnableSippyS3(let value): try Cloudflare.R2EnableSippyS3.coder.json(value)
                case .r2EnableSippyAzure(let value): try Cloudflare.R2EnableSippyAzure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
