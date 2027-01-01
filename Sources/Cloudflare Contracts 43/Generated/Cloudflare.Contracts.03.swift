public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts43.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            var apis: CloudflareContracts43.Cws.Categories.Apis { get }
            var applications: CloudflareContracts43.Cws.Categories.Applications { get }
            var operations: CloudflareContracts43.Cws.Categories.Operations { get }
        }
    }
}

extension CloudflareContracts43.Cws.Categories: HTTP.Interface {}

extension CloudflareContracts43.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FilterSchema: FilterSchema.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts43.Cws.FilterSchema.Reply.GetHeaders, Cloudflare.CwsResponseFilterSchema>
        }
    }
}

extension CloudflareContracts43.Cws.FilterSchema: HTTP.Interface {}

extension CloudflareContracts43.Cws.FilterSchema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/cws/filter-schema"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts43.Cws.FilterSchema.Reply.GetHeaders>, HTTP.Reply.JSON<Cloudflare.CwsResponseFilterSchema.Codec>>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts43.Cws.FilterSchema.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.CwsResponseFilterSchema.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts43.Cws.FilterSchema {
    public enum Reply {}
}

extension CloudflareContracts43.Cws.FilterSchema.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts43.Cws.FilterSchema.Reply.GetHeaders {
    public static var names: [String] { ["Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Cws.FilterSchema.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cws: Cws.Interface, Sendable {
        public protocol Interface {
            var categories: CloudflareContracts43.Cws.Categories { get }
            var filterSchema: CloudflareContracts43.Cws.FilterSchema { get }
        }
    }
}

extension CloudflareContracts43.Cws: HTTP.Interface {}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func get(
                provider: String,
                service: String,
                _ query: CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> JSON
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services: HTTP.Interface {}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/dns/domainconnect/v2/domainTemplates/providers"
        \.provider
        "services"
        \.service
        HTTP.Query.form(CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Request.GetQuery.self)
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services {
    public enum Request {}
}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dump: String?

        public init(dump: String? = nil) {
            self.dump = dump
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var services: CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services { get }
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers: HTTP.Interface {}

extension CloudflareContracts43.Dns.Domainconnect.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainTemplates: DomainTemplates.Interface, Sendable {
        public protocol Interface {
            var providers: CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers { get }
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates: HTTP.Interface {}

extension CloudflareContracts43.Dns.Domainconnect.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Cloudflare.Failure) -> JSON
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2.Settings: HTTP.Interface {}

extension CloudflareContracts43.Dns.Domainconnect.V2.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/dns/domainconnect/v2"
        \.domain
        "settings"
    }
}

extension CloudflareContracts43.Dns.Domainconnect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var domainTemplates: CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates { get }
            var settings: CloudflareContracts43.Dns.Domainconnect.V2.Settings { get }
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect.V2: HTTP.Interface {}

extension CloudflareContracts43.Dns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domainconnect: Domainconnect.Interface, Sendable {
        public protocol Interface {
            var v2: CloudflareContracts43.Dns.Domainconnect.V2 { get }
        }
    }
}

extension CloudflareContracts43.Dns.Domainconnect: HTTP.Interface {}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            var domainconnect: CloudflareContracts43.Dns.Domainconnect { get }
        }
    }
}

extension CloudflareContracts43.Dns: HTTP.Interface {}

extension CloudflareContracts43.Feedback {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diagnosis: Diagnosis.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure) -> CloudflareContracts43.Feedback.Diagnosis.Reply.Get
        }
    }
}

extension CloudflareContracts43.Feedback.Diagnosis: HTTP.Interface {}

extension CloudflareContracts43.Feedback.Diagnosis.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/feedback/diagnosis"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Feedback.Diagnosis.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Feedback.Diagnosis {
    public enum Reply {}
}

extension CloudflareContracts43.Feedback.Diagnosis.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Errors]
        public var messages: [CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Messages]
        public let success: CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Success
        public var result: Cloudflare.FeedbackFeedbackDiagnosis?

        public init(
            errors: [CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Errors],
            messages: [CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Messages],
            result: Cloudflare.FeedbackFeedbackDiagnosis? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Errors],
            messages: [CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Messages],
            success: CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Success,
            result: Cloudflare.FeedbackFeedbackDiagnosis?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Feedback.Diagnosis.Reply.Get.Success {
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

extension CloudflareContracts43.Feedback.Diagnosis.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: String?

        public init(code: Int64, message: String, documentationUrl: String? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
        }
    }
}

extension CloudflareContracts43.Feedback.Diagnosis.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: String?

        public init(code: Int64, message: String, documentationUrl: String? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
        }
    }
}

extension CloudflareContracts43.Feedback.Diagnosis.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
