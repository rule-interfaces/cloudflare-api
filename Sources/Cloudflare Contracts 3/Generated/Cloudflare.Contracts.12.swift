public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TakedownNotices: TakedownNotices.Interface, Sendable {
        public protocol Interface {
            var lookup: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup { get }
            var letters: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Reply.GetAccountId
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.Notice
            func get(accountId: String, noticeId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.Notice
            func replace(
                accountId: String,
                noticeId: Int64,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.Notice
            func delete(accountId: String, noticeId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.GetAccountIdNoticeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeleteDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeleteDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("matchId")
        public var matchId: Int64?
        @Named("matchType")
        public var matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.MatchType?
        @Named("queryId")
        public var queryId: Int64?
        public var status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.Status?

        public init(
            domain: String,
            matchId: Int64? = nil,
            matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.MatchType? = nil,
            queryId: Int64? = nil,
            status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.Status? = nil
        ) {
            self.domain = domain
            self.matchId = matchId
            self.matchType = matchType
            self.queryId = queryId
            self.status = status
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Named("matchId")
        public var matchId: Int64?
        @Named("matchType")
        public var matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.MatchType?
        @Named("queryId")
        public var queryId: Int64?
        public var status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.Status?

        public init(
            domain: String? = nil,
            matchId: Int64? = nil,
            matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.MatchType? = nil,
            queryId: Int64? = nil,
            status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.Status? = nil
        ) {
            self.domain = domain
            self.matchId = matchId
            self.matchType = matchType
            self.queryId = queryId
            self.status = status
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountId: Hashable, Sendable, JSON.Coded {
        public var notices: [Cloudflare.Notice]

        public init(notices: [Cloudflare.Notice]) {
            self.notices = notices
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logo": .logo
            case "domain": .domain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logo: "logo"
        case .domain: "domain"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "sent": .sent
            case "resolved": .resolved
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .sent: "sent"
        case .resolved: "resolved"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logo
        case domain
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case sent
        case resolved
        case expired
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logo": .logo
            case "domain": .domain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logo: "logo"
        case .domain: "domain"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "sent": .sent
            case "resolved": .resolved
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .sent: "sent"
        case .resolved: "resolved"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logo
        case domain
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case sent
        case resolved
        case expired
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TotalQueries: TotalQueries.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries.Reply.List]
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/total-queries"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalQueries: Int64

        public init(totalQueries: Int64) {
            self.totalQueries = totalQueries
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/url/info"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.url = url
            self.urlId = urlId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List.Result]
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List.Result], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var submittedAt: String
        public var url: String
        public var urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var country: String?
        public var malicious: Bool?
        public var scanSuccess: Bool?
        public var scannedUrl: String?
        public var visibility: String?

        public init(
            submittedAt: String,
            url: String,
            urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            country: String? = nil,
            malicious: Bool? = nil,
            scanSuccess: Bool? = nil,
            scannedUrl: String? = nil,
            visibility: String? = nil
        ) {
            self.submittedAt = submittedAt
            self.url = url
            self.urlId = urlId
            self.country = country
            self.malicious = malicious
            self.scanSuccess = scanSuccess
            self.scannedUrl = scannedUrl
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submit: Submit.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/url/submit"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create.Result]
        public var success: Bool

        public init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Errors5],
            result: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create.Result],
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var skippedUrls: [Cloudflare.SkippedUrls]
        public var submittedUrls: [Cloudflare.SkippedUrls]

        public init(skippedUrls: [Cloudflare.SkippedUrls], submittedUrls: [Cloudflare.SkippedUrls]) {
            self.skippedUrls = skippedUrls
            self.submittedUrls = submittedUrls
        }
    }
}
