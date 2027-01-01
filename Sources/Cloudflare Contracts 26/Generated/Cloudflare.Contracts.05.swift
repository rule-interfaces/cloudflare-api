public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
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

extension CloudflareContracts26.Accounts.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ReportsPoliciesListResponse
            func get(accountId: String, policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ReportsPolicySingleResponse
        }
    }
}

extension CloudflareContracts26.Accounts.Reporting.Policies: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Reporting.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "reporting/policies"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ReportsPoliciesListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ReportsPoliciesListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Reporting.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "reporting/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ReportsPolicySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ReportsPolicySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ReportsReportsListResponse
            func get(accountId: String, reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ReportsReportSingleResponse
        }
    }
}

extension CloudflareContracts26.Accounts.Reporting.Reports: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Reporting.Reports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "reporting/reports"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ReportsReportsListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ReportsReportsListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Reporting.Reports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "reporting/reports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ReportsReportSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ReportsReportSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reporting: Reporting.Interface, Sendable {
        public protocol Interface {
            var industry: CloudflareContracts26.Accounts.Reporting.Industry { get }
            var policies: CloudflareContracts26.Accounts.Reporting.Policies { get }
            var reports: CloudflareContracts26.Accounts.Reporting.Reports { get }
        }
    }
}

extension CloudflareContracts26.Accounts.Reporting: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RequestTracer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trace: Trace.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "request-tracer/trace"
        HTTP.Body.json(CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var url: String
        public var body: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Body?
        public var context: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Context?
        public var cookies: [String: String]?
        public var headers: [String: String]?
        public var `protocol`: String?
        public var skipResponse: Bool?

        public init(
            method: String,
            url: String,
            body: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Body? = nil,
            context: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Context? = nil,
            cookies: [String: String]? = nil,
            headers: [String: String]? = nil,
            protocol: String? = nil,
            skipResponse: Bool? = nil
        ) {
            self.method = method
            self.url = url
            self.body = body
            self.context = context
            self.cookies = cookies
            self.headers = headers
            self.`protocol` = `protocol`
            self.skipResponse = skipResponse
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Success
        public var result: CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Success,
            result: CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geoloc: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var continent: String?
        public var isEuCountry: Bool?
        public var isoCode: String?
        public var latitude: Double?
        public var longitude: Double?
        public var postalCode: String?
        public var regionCode: String?
        @Named("subdivision_2_iso_code")
        public var subdivision2IsoCode: String?
        public var timezone: String?

        public init(
            city: String? = nil,
            continent: String? = nil,
            isEuCountry: Bool? = nil,
            isoCode: String? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil,
            postalCode: String? = nil,
            regionCode: String? = nil,
            subdivision2IsoCode: String? = nil,
            timezone: String? = nil
        ) {
            self.city = city
            self.continent = continent
            self.isEuCountry = isEuCountry
            self.isoCode = isoCode
            self.latitude = latitude
            self.longitude = longitude
            self.postalCode = postalCode
            self.regionCode = regionCode
            self.subdivision2IsoCode = subdivision2IsoCode
            self.timezone = timezone
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Body: Hashable, Sendable, JSON.Coded {
        public var base64: String?
        public var json: JSON?
        public var plainText: String?

        public init(base64: String? = nil, json: JSON? = nil, plainText: String? = nil) {
            self.base64 = base64
            self.json = json
            self.plainText = plainText
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var botScore: Int64?
        public var geoloc: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Context.Geoloc?
        public var skipChallenge: Bool?
        public var threatScore: Int64?

        public init(botScore: Int64? = nil, geoloc: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Context.Geoloc? = nil, skipChallenge: Bool? = nil, threatScore: Int64? = nil) {
            self.botScore = botScore
            self.geoloc = geoloc
            self.skipChallenge = skipChallenge
            self.threatScore = threatScore
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "method": method as Any,
                "url": url as Any,
                "body": body as Any,
                "context": context as Any,
                "cookies": cookies.map { _ in "hidden" } as Any,
                "headers": headers as Any,
                "protocol": `protocol` as Any,
                "skipResponse": skipResponse as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Success {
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

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trace: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var actionParameters: JSON?
        public var description: String?
        public var expression: String?
        public var kind: String?
        public var matched: Bool?
        public var name: String?
        public var stepName: String?
        public var trace: JSON?
        public var type: String?

        public init(
            action: String? = nil,
            actionParameters: JSON? = nil,
            description: String? = nil,
            expression: String? = nil,
            kind: String? = nil,
            matched: Bool? = nil,
            name: String? = nil,
            stepName: String? = nil,
            trace: JSON? = nil,
            type: String? = nil
        ) {
            self.action = action
            self.actionParameters = actionParameters
            self.description = description
            self.expression = expression
            self.kind = kind
            self.matched = matched
            self.name = name
            self.stepName = stepName
            self.trace = trace
            self.type = type
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var statusCode: Int64?
        public var trace: [CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Result.Trace]?

        public init(statusCode: Int64? = nil, trace: [CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create.Result.Trace]? = nil) {
            self.statusCode = statusCode
            self.trace = trace
        }
    }
}

extension CloudflareContracts26.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequestTracer: RequestTracer.Interface, Sendable {
        public protocol Interface {
            var trace: CloudflareContracts26.Accounts.RequestTracer.Trace { get }
        }
    }
}

extension CloudflareContracts26.Accounts.RequestTracer: HTTP.Interface {}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request.CreateQuery,
                _ request: CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationsResponse
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup: HTTP.Interface {}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "resource-library/applications/lookup"
        HTTP.Query.form(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetApplicationsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetApplicationsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        public var limit: Int64?
        public var fields: String?

        public init(filter: String? = nil, limit: Int64? = nil, fields: String? = nil) {
            self.filter = filter
            self.limit = limit
            self.fields = fields
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var lookup: String

        public init(lookup: String) {
            self.lookup = lookup
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, id: Int64) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaApplicationReferencesResponse
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.References: HTTP.Interface {}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.References.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "resource-library/applications"
        \.id
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaApplicationReferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaApplicationReferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var lookup: CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup { get }
            var references: CloudflareContracts26.Accounts.ResourceLibrary.Applications.References { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationsResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationResponse
            func get(accountId: String, id: Int64) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationResponse
            func update(
                accountId: String,
                id: Int64,
                _ request: CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationResponse
            func delete(accountId: String, id: Int64) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaDeleteApplicationResponse
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications: HTTP.Interface {}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "resource-library/applications"
        HTTP.Query.form(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetApplicationsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetApplicationsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "resource-library/applications"
        HTTP.Body.json(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetApplicationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetApplicationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "resource-library/applications"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetApplicationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetApplicationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "resource-library/applications"
        \.id
        HTTP.Body.json(CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetApplicationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetApplicationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "resource-library/applications"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaDeleteApplicationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaDeleteApplicationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        public var limit: Int64?
        public var offset: Int64?
        public var cursor: String?
        public var orderBy: String?
        public var search: String?
        public var lookup: String?
        public var fields: String?

        public init(
            filter: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            cursor: String? = nil,
            orderBy: String? = nil,
            search: String? = nil,
            lookup: String? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.limit = limit
            self.offset = offset
            self.cursor = cursor
            self.orderBy = orderBy
            self.search = search
            self.lookup = lookup
            self.fields = fields
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var categoryId: Int64
        public var humanId: String
        public var name: String
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var portProtocols: [String]?
        public var supportDomains: [String]?

        public init(categoryId: Int64, humanId: String, name: String, hostnames: [String]? = nil, ipSubnets: [String]? = nil, portProtocols: [String]? = nil, supportDomains: [String]? = nil) {
            self.categoryId = categoryId
            self.humanId = humanId
            self.name = name
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.portProtocols = portProtocols
            self.supportDomains = supportDomains
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var portProtocols: [String]?
        public var supportDomains: [String]?

        public init(hostnames: [String]? = nil, ipSubnets: [String]? = nil, portProtocols: [String]? = nil, supportDomains: [String]? = nil) {
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.portProtocols = portProtocols
            self.supportDomains = supportDomains
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.ResourceLibrary.Categories.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetCategoriesResponse
            func get(accountId: String, id: Int64) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetCategoryResponse
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Categories: HTTP.Interface {}

extension CloudflareContracts26.Accounts.ResourceLibrary.Categories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "resource-library/categories"
        HTTP.Query.form(CloudflareContracts26.Accounts.ResourceLibrary.Categories.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetCategoriesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetCategoriesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "resource-library/categories"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AlexandriaGetCategoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AlexandriaGetCategoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Categories {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.ResourceLibrary.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts26.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceLibrary: ResourceLibrary.Interface, Sendable {
        public protocol Interface {
            var applications: CloudflareContracts26.Accounts.ResourceLibrary.Applications { get }
            var categories: CloudflareContracts26.Accounts.ResourceLibrary.Categories { get }
        }
    }
}

extension CloudflareContracts26.Accounts.ResourceLibrary: HTTP.Interface {}
