public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts29.Accounts.Urlscanner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scan: Scan.Interface, Sendable {
        public protocol Interface {
            var har: CloudflareContracts29.Accounts.Urlscanner.Scan.Har { get }
            var screenshot: CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery
            func create(
                accountId: String,
                _ request: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create
            func get(
                accountId: String,
                scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdScanIdQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply>
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/scan"
        HTTP.Query.form(CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "urlscanner/scan"
        HTTP.Body.json(CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.GetAccountIdScanId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/scan"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts29.Accounts.Urlscanner.Scan.Request.GetAccountIdScanIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var limit: Int64?
        public var nextCursor: String?
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var hostname: String?
        public var path: String?
        public var ip: String?
        public var hash: String?
        public var pageUrl: String?
        public var pageHostname: String?
        public var pagePath: String?
        public var pageAsn: String?
        public var pageIp: String?
        public var accountScans: Bool?
        public var isMalicious: Bool?

        public init(
            scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            limit: Int64? = nil,
            nextCursor: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            hostname: String? = nil,
            path: String? = nil,
            ip: String? = nil,
            hash: String? = nil,
            pageUrl: String? = nil,
            pageHostname: String? = nil,
            pagePath: String? = nil,
            pageAsn: String? = nil,
            pageIp: String? = nil,
            accountScans: Bool? = nil,
            isMalicious: Bool? = nil
        ) {
            self.scanId = scanId
            self.limit = limit
            self.nextCursor = nextCursor
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.url = url
            self.hostname = hostname
            self.path = path
            self.ip = ip
            self.hash = hash
            self.pageUrl = pageUrl
            self.pageHostname = pageHostname
            self.pagePath = pagePath
            self.pageAsn = pageAsn
            self.pageIp = pageIp
            self.accountScans = accountScans
            self.isMalicious = isMalicious
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var country: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Country?
        @Named("customHeaders")
        public var customHeaders: [String: String]?
        @Named("screenshotsResolutions")
        public var screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.ScreenshotsResolutions]?
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Visibility?

        public init(
            url: String,
            country: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Country? = nil,
            customHeaders: [String: String]? = nil,
            screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.ScreenshotsResolutions]? = nil,
            visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Visibility? = nil
        ) {
            self.url = url
            self.country = country
            self.customHeaders = customHeaders
            self.screenshotsResolutions = screenshotsResolutions
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdScanIdQuery: Hashable, Sendable, Form.Coded {
        public var full: Bool?

        public init(full: Bool? = nil) {
            self.full = full
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Result
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdScanId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result
        public var success: Bool

        @inline(never)
        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply {
    public enum GetAccountIdScanIdReply: Hashable, Sendable {
        case ok(CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId)
        case accepted(Cloudflare.UrlscannerGetScanReply)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result.Tasks.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "unlisted": .unlisted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .unlisted: "unlisted"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result.Tasks {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var success: Bool
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result.Tasks.Visibility

        public init(
            country: String,
            success: Bool,
            time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result.Tasks.Visibility
        ) {
            self.country = country
            self.success = success
            self.time = time
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var tasks: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result.Tasks]

        public init(tasks: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdQuery.Result.Tasks]) {
            self.tasks = tasks
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Country {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AL": .al
            case "AM": .am
            case "AO": .ao
            case "AR": .ar
            case "AT": .at
            case "AU": .au
            case "AZ": .az
            case "BB": .bb
            case "BD": .bd
            case "BE": .be
            case "BF": .bf
            case "BG": .bg
            case "BH": .bh
            case "BN": .bn
            case "BO": .bo
            case "BR": .br
            case "BT": .bt
            case "BW": .bw
            case "BY": .by
            case "CA": .ca
            case "CH": .ch
            case "CI": .ci
            case "CL": .cl
            case "CM": .cm
            case "CO": .co
            case "CR": .cr
            case "CY": .cy
            case "CZ": .cz
            case "DE": .de
            case "DJ": .dj
            case "DK": .dk
            case "DO": .`do`
            case "DZ": .dz
            case "EC": .ec
            case "EE": .ee
            case "EG": .eg
            case "ES": .es
            case "ET": .et
            case "FI": .fi
            case "FJ": .fj
            case "FR": .fr
            case "GB": .gb
            case "GE": .ge
            case "GH": .gh
            case "GR": .gr
            case "GT": .gt
            case "GY": .gy
            case "HK": .hk
            case "HN": .hn
            case "HR": .hr
            case "HU": .hu
            case "ID": .id
            case "IE": .ie
            case "IL": .il
            case "IN": .`in`
            case "IQ": .iq
            case "IS": .`is`
            case "IT": .it
            case "JM": .jm
            case "JO": .jo
            case "JP": .jp
            case "KE": .ke
            case "KG": .kg
            case "KH": .kh
            case "KR": .kr
            case "KW": .kw
            case "KZ": .kz
            case "LA": .la
            case "LB": .lb
            case "LK": .lk
            case "LT": .lt
            case "LU": .lu
            case "LV": .lv
            case "MD": .md
            case "MG": .mg
            case "MK": .mk
            case "MN": .mn
            case "MO": .mo
            case "MT": .mt
            case "MU": .mu
            case "MV": .mv
            case "MX": .mx
            case "MY": .my
            case "MZ": .mz
            case "NA": .na
            case "NC": .nc
            case "NG": .ng
            case "NL": .nl
            case "NO": .no
            case "NP": .np
            case "NZ": .nz
            case "OM": .om
            case "PA": .pa
            case "PE": .pe
            case "PF": .pf
            case "PH": .ph
            case "PK": .pk
            case "PL": .pl
            case "PR": .pr
            case "PS": .ps
            case "PT": .pt
            case "PY": .py
            case "QA": .qa
            case "RE": .re
            case "RO": .ro
            case "RS": .rs
            case "RU": .ru
            case "RW": .rw
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
            case "SI": .si
            case "SK": .sk
            case "SN": .sn
            case "SR": .sr
            case "TH": .th
            case "TN": .tn
            case "TR": .tr
            case "TT": .tt
            case "TW": .tw
            case "TZ": .tz
            case "UA": .ua
            case "UG": .ug
            case "US": .us
            case "VN": .vn
            case "ZA": .za
            case "ZM": .zm
            case "ZW": .zw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .al: "AL"
        case .am: "AM"
        case .ao: "AO"
        case .ar: "AR"
        case .at: "AT"
        case .au: "AU"
        case .az: "AZ"
        case .bb: "BB"
        case .bd: "BD"
        case .be: "BE"
        case .bf: "BF"
        case .bg: "BG"
        case .bh: "BH"
        case .bn: "BN"
        case .bo: "BO"
        case .br: "BR"
        case .bt: "BT"
        case .bw: "BW"
        case .by: "BY"
        case .ca: "CA"
        case .ch: "CH"
        case .ci: "CI"
        case .cl: "CL"
        case .cm: "CM"
        case .co: "CO"
        case .cr: "CR"
        case .cy: "CY"
        case .cz: "CZ"
        case .de: "DE"
        case .dj: "DJ"
        case .dk: "DK"
        case .`do`: "DO"
        case .dz: "DZ"
        case .ec: "EC"
        case .ee: "EE"
        case .eg: "EG"
        case .es: "ES"
        case .et: "ET"
        case .fi: "FI"
        case .fj: "FJ"
        case .fr: "FR"
        case .gb: "GB"
        case .ge: "GE"
        case .gh: "GH"
        case .gr: "GR"
        case .gt: "GT"
        case .gy: "GY"
        case .hk: "HK"
        case .hn: "HN"
        case .hr: "HR"
        case .hu: "HU"
        case .id: "ID"
        case .ie: "IE"
        case .il: "IL"
        case .`in`: "IN"
        case .iq: "IQ"
        case .`is`: "IS"
        case .it: "IT"
        case .jm: "JM"
        case .jo: "JO"
        case .jp: "JP"
        case .ke: "KE"
        case .kg: "KG"
        case .kh: "KH"
        case .kr: "KR"
        case .kw: "KW"
        case .kz: "KZ"
        case .la: "LA"
        case .lb: "LB"
        case .lk: "LK"
        case .lt: "LT"
        case .lu: "LU"
        case .lv: "LV"
        case .md: "MD"
        case .mg: "MG"
        case .mk: "MK"
        case .mn: "MN"
        case .mo: "MO"
        case .mt: "MT"
        case .mu: "MU"
        case .mv: "MV"
        case .mx: "MX"
        case .my: "MY"
        case .mz: "MZ"
        case .na: "NA"
        case .nc: "NC"
        case .ng: "NG"
        case .nl: "NL"
        case .no: "NO"
        case .np: "NP"
        case .nz: "NZ"
        case .om: "OM"
        case .pa: "PA"
        case .pe: "PE"
        case .pf: "PF"
        case .ph: "PH"
        case .pk: "PK"
        case .pl: "PL"
        case .pr: "PR"
        case .ps: "PS"
        case .pt: "PT"
        case .py: "PY"
        case .qa: "QA"
        case .re: "RE"
        case .ro: "RO"
        case .rs: "RS"
        case .ru: "RU"
        case .rw: "RW"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .si: "SI"
        case .sk: "SK"
        case .sn: "SN"
        case .sr: "SR"
        case .th: "TH"
        case .tn: "TN"
        case .tr: "TR"
        case .tt: "TT"
        case .tw: "TW"
        case .tz: "TZ"
        case .ua: "UA"
        case .ug: "UG"
        case .us: "US"
        case .vn: "VN"
        case .za: "ZA"
        case .zm: "ZM"
        case .zw: "ZW"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.ScreenshotsResolutions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "desktop": .desktop
            case "mobile": .mobile
            case "tablet": .tablet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desktop: "desktop"
        case .mobile: "mobile"
        case .tablet: "tablet"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Public": .`public`
            case "Unlisted": .unlisted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "Public"
        case .unlisted: "Unlisted"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case al
        case am
        case ao
        case ar
        case at
        case au
        case az
        case bb
        case bd
        case be
        case bf
        case bg
        case bh
        case bn
        case bo
        case br
        case bt
        case bw
        case by
        case ca
        case ch
        case ci
        case cl
        case cm
        case co
        case cr
        case cy
        case cz
        case de
        case dj
        case dk
        case `do`
        case dz
        case ec
        case ee
        case eg
        case es
        case et
        case fi
        case fj
        case fr
        case gb
        case ge
        case gh
        case gr
        case gt
        case gy
        case hk
        case hn
        case hr
        case hu
        case id
        case ie
        case il
        case `in`
        case iq
        case `is`
        case it
        case jm
        case jo
        case jp
        case ke
        case kg
        case kh
        case kr
        case kw
        case kz
        case la
        case lb
        case lk
        case lt
        case lu
        case lv
        case md
        case mg
        case mk
        case mn
        case mo
        case mt
        case mu
        case mv
        case mx
        case my
        case mz
        case na
        case nc
        case ng
        case nl
        case no
        case np
        case nz
        case om
        case pa
        case pe
        case pf
        case ph
        case pk
        case pl
        case pr
        case ps
        case pt
        case py
        case qa
        case re
        case ro
        case rs
        case ru
        case rw
        case sa
        case se
        case sg
        case si
        case sk
        case sn
        case sr
        case th
        case tn
        case tr
        case tt
        case tw
        case tz
        case ua
        case ug
        case us
        case vn
        case za
        case zm
        case zw
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create {
    public enum ScreenshotsResolutions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Result.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "unlisted": .unlisted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .unlisted: "unlisted"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Result {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Result.Visibility

        public init(
            time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            visibility: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.Create.Result.Visibility
        ) {
            self.time = time
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Asns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asn: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var description: String
        public var locationAlpha2: String
        public var name: String
        public var orgName: String

        public init(asn: String, description: String, locationAlpha2: String, name: String, orgName: String) {
            self.asn = asn
            self.description = description
            self.locationAlpha2 = locationAlpha2
            self.name = name
            self.orgName = orgName
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom.Categories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherited: Hashable, Sendable, JSON.Coded {
        public var content: [Cloudflare.Content2]?
        public var from: String?
        public var risks: [Cloudflare.Content2]?

        public init(content: [Cloudflare.Content2]? = nil, from: String? = nil, risks: [Cloudflare.Content2]? = nil) {
            self.content = content
            self.from = from
            self.risks = risks
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var inherited: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom.Categories.Inherited
        public var content: [Cloudflare.Content2]?
        public var risks: [Cloudflare.Content2]?

        public init(
            inherited: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom.Categories.Inherited,
            content: [Cloudflare.Content2]? = nil,
            risks: [Cloudflare.Content2]? = nil
        ) {
            self.inherited = inherited
            self.content = content
            self.risks = risks
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExampleCom: Hashable, Sendable, JSON.Coded {
        public var categories: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom.Categories
        public var dns: [Cloudflare.Dns]
        public var name: String
        public var rank: Cloudflare.Rank
        public var type: String

        public init(
            categories: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom.Categories,
            dns: [Cloudflare.Dns],
            name: String,
            rank: Cloudflare.Rank,
            type: String
        ) {
            self.categories = categories
            self.dns = dns
            self.name = name
            self.rank = rank
            self.type = type
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Ips {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ip: Hashable, Sendable, JSON.Coded {
        public var asn: String
        @Named("asnDescription")
        public var asnDescription: String
        @Named("asnLocationAlpha2")
        public var asnLocationAlpha2: String
        @Named("asnName")
        public var asnName: String
        @Named("asnOrgName")
        public var asnOrgName: String
        public var continent: String
        @Named("geonameId")
        public var geonameId: String
        public var ip: String
        @Named("ipVersion")
        public var ipVersion: String
        public var latitude: String
        @Named("locationAlpha2")
        public var locationAlpha2: String
        @Named("locationName")
        public var locationName: String
        public var longitude: String
        @Named("subdivision1Name")
        public var subdivision1Name: String
        @Named("subdivision2Name")
        public var subdivision2Name: String

        public init(
            asn: String,
            asnDescription: String,
            asnLocationAlpha2: String,
            asnName: String,
            asnOrgName: String,
            continent: String,
            geonameId: String,
            ip: String,
            ipVersion: String,
            latitude: String,
            locationAlpha2: String,
            locationName: String,
            longitude: String,
            subdivision1Name: String,
            subdivision2Name: String
        ) {
            self.asn = asn
            self.asnDescription = asnDescription
            self.asnLocationAlpha2 = asnLocationAlpha2
            self.asnName = asnName
            self.asnOrgName = asnOrgName
            self.continent = continent
            self.geonameId = geonameId
            self.ip = ip
            self.ipVersion = ipVersion
            self.latitude = latitude
            self.locationAlpha2 = locationAlpha2
            self.locationName = locationName
            self.longitude = longitude
            self.subdivision1Name = subdivision1Name
            self.subdivision2Name = subdivision2Name
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Categories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Risks: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var superCategoryId: Int64

        public init(id: Int64, name: String, superCategoryId: Int64) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Evidence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patterns: Hashable, Sendable, JSON.Coded {
        public var confidence: Int64
        public var excludes: [String]
        public var implies: [String]
        public var match: String
        public var name: String
        public var regex: String
        public var type: String
        public var value: String
        public var version: String

        public init(confidence: Int64, excludes: [String], implies: [String], match: String, name: String, regex: String, type: String, value: String, version: String) {
            self.confidence = confidence
            self.excludes = excludes
            self.implies = implies
            self.match = match
            self.name = name
            self.regex = regex
            self.type = type
            self.value = value
            self.version = version
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var groups: [Int64]
        public var id: Int64
        public var name: String
        public var priority: Int64
        public var slug: String

        public init(groups: [Int64], id: Int64, name: String, priority: Int64, slug: String) {
            self.groups = groups
            self.id = id
            self.name = name
            self.priority = priority
            self.slug = slug
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evidence: Hashable, Sendable, JSON.Coded {
        @Named("impliedBy")
        public var impliedBy: [String]
        public var patterns: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Evidence.Patterns]

        public init(impliedBy: [String], patterns: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Evidence.Patterns]) {
            self.impliedBy = impliedBy
            self.patterns = patterns
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var content: [Cloudflare.Content2]
        public var risks: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Categories.Risks]

        public init(content: [Cloudflare.Content2], risks: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Categories.Risks]) {
            self.content = content
            self.risks = risks
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tech: Hashable, Sendable, JSON.Coded {
        public var categories: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Categories]
        public var confidence: Int64
        public var evidence: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Evidence
        public var icon: String
        public var name: String
        public var slug: String
        public var website: String
        public var description: String?

        public init(
            categories: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Categories],
            confidence: Int64,
            evidence: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech.Evidence,
            icon: String,
            name: String,
            slug: String,
            website: String,
            description: String? = nil
        ) {
            self.categories = categories
            self.confidence = confidence
            self.evidence = evidence
            self.icon = icon
            self.name = name
            self.slug = slug
            self.website = website
            self.description = description
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processors: Hashable, Sendable, JSON.Coded {
        public var categories: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Categories
        public var phishing: [String]
        public var rank: Cloudflare.Rank
        public var tech: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech]

        public init(
            categories: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Categories,
            phishing: [String],
            rank: Cloudflare.Rank,
            tech: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors.Tech]
        ) {
            self.categories = categories
            self.phishing = phishing
            self.rank = rank
            self.tech = tech
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Console: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var text: String
        public var type: String
        public var url: String?

        public init(category: String, text: String, type: String, url: String? = nil) {
            self.category = category
            self.text = text
            self.type = type
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cookies: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var expires: Double
        @Named("httpOnly")
        public var httpOnly: Bool
        public var name: String
        public var path: String
        @Named("sameParty")
        public var sameParty: Bool
        public var secure: Bool
        public var session: Bool
        public var size: Double
        @Named("sourcePort")
        public var sourcePort: Double
        @Named("sourceScheme")
        public var sourceScheme: String
        public var value: String
        public var priority: String?

        public init(
            domain: String,
            expires: Double,
            httpOnly: Bool,
            name: String,
            path: String,
            sameParty: Bool,
            secure: Bool,
            session: Bool,
            size: Double,
            sourcePort: Double,
            sourceScheme: String,
            value: String,
            priority: String? = nil
        ) {
            self.domain = domain
            self.expires = expires
            self.httpOnly = httpOnly
            self.name = name
            self.path = path
            self.sameParty = sameParty
            self.secure = secure
            self.session = session
            self.size = size
            self.sourcePort = sourcePort
            self.sourceScheme = sourceScheme
            self.value = value
            self.priority = priority
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Js: Hashable, Sendable, JSON.Coded {
        public var variables: [Cloudflare.Meta]

        public init(variables: [Cloudflare.Meta]) {
            self.variables = variables
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityViolations: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var text: String
        public var url: String

        public init(category: String, text: String, url: String) {
            self.category = category
            self.text = text
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Verdicts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overall: Hashable, Sendable, JSON.Coded {
        public var categories: [Cloudflare.Categories]
        public var malicious: Bool
        public var phishing: [String]

        public init(categories: [Cloudflare.Categories], malicious: Bool, phishing: [String]) {
            self.categories = categories
            self.malicious = malicious
            self.phishing = phishing
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asns: Hashable, Sendable, JSON.Coded {
        public var asn: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Asns.Asn?

        public init(asn: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Asns.Asn? = nil) {
            self.asn = asn
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        @Named("example.com")
        public var exampleCom: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom?

        public init(exampleCom: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains.ExampleCom? = nil) {
            self.exampleCom = exampleCom
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geo: Hashable, Sendable, JSON.Coded {
        public var continents: [String]
        public var locations: [String]

        public init(continents: [String], locations: [String]) {
            self.continents = continents
            self.locations = locations
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var ip: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Ips.Ip?

        public init(ip: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Ips.Ip? = nil) {
            self.ip = ip
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var link: Cloudflare.Link?

        public init(link: Cloudflare.Link? = nil) {
            self.link = link
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var processors: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors

        public init(processors: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta.Processors) {
            self.processors = processors
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var asn: String
        @Named("asnLocationAlpha2")
        public var asnLocationAlpha2: String
        public var asnname: String
        public var console: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.Console]
        public var cookies: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.Cookies]
        public var country: String
        @Named("countryLocationAlpha2")
        public var countryLocationAlpha2: String
        public var domain: String
        public var headers: [Cloudflare.Attributes]
        public var ip: String
        public var js: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.Js
        @Named("securityViolations")
        public var securityViolations: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.SecurityViolations]
        public var status: Double
        @Named("subdivision1Name")
        public var subdivision1Name: String
        public var subdivision2name: String
        public var url: String

        public init(
            asn: String,
            asnLocationAlpha2: String,
            asnname: String,
            console: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.Console],
            cookies: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.Cookies],
            country: String,
            countryLocationAlpha2: String,
            domain: String,
            headers: [Cloudflare.Attributes],
            ip: String,
            js: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.Js,
            securityViolations: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page.SecurityViolations],
            status: Double,
            subdivision1Name: String,
            subdivision2name: String,
            url: String
        ) {
            self.asn = asn
            self.asnLocationAlpha2 = asnLocationAlpha2
            self.asnname = asnname
            self.console = console
            self.cookies = cookies
            self.country = country
            self.countryLocationAlpha2 = countryLocationAlpha2
            self.domain = domain
            self.headers = headers
            self.ip = ip
            self.js = js
            self.securityViolations = securityViolations
            self.status = status
            self.subdivision1Name = subdivision1Name
            self.subdivision2name = subdivision2name
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Performance: Hashable, Sendable, JSON.Coded {
        @Named("connectEnd")
        public var connectEnd: Double
        @Named("connectStart")
        public var connectStart: Double
        @Named("decodedBodySize")
        public var decodedBodySize: Double
        @Named("domComplete")
        public var domComplete: Double
        @Named("domContentLoadedEventEnd")
        public var domContentLoadedEventEnd: Double
        @Named("domContentLoadedEventStart")
        public var domContentLoadedEventStart: Double
        @Named("domInteractive")
        public var domInteractive: Double
        @Named("domainLookupEnd")
        public var domainLookupEnd: Double
        @Named("domainLookupStart")
        public var domainLookupStart: Double
        public var duration: Double
        @Named("encodedBodySize")
        public var encodedBodySize: Double
        @Named("entryType")
        public var entryType: String
        @Named("fetchStart")
        public var fetchStart: Double
        @Named("initiatorType")
        public var initiatorType: String
        @Named("loadEventEnd")
        public var loadEventEnd: Double
        @Named("loadEventStart")
        public var loadEventStart: Double
        public var name: String
        @Named("nextHopProtocol")
        public var nextHopProtocol: String
        @Named("redirectCount")
        public var redirectCount: Double
        @Named("redirectEnd")
        public var redirectEnd: Double
        @Named("redirectStart")
        public var redirectStart: Double
        @Named("requestStart")
        public var requestStart: Double
        @Named("responseEnd")
        public var responseEnd: Double
        @Named("responseStart")
        public var responseStart: Double
        @Named("secureConnectionStart")
        public var secureConnectionStart: Double
        @Named("startTime")
        public var startTime: Double
        @Named("transferSize")
        public var transferSize: Double
        public var type: String
        @Named("unloadEventEnd")
        public var unloadEventEnd: Double
        @Named("unloadEventStart")
        public var unloadEventStart: Double
        @Named("workerStart")
        public var workerStart: Double

        public init(
            connectEnd: Double,
            connectStart: Double,
            decodedBodySize: Double,
            domComplete: Double,
            domContentLoadedEventEnd: Double,
            domContentLoadedEventStart: Double,
            domInteractive: Double,
            domainLookupEnd: Double,
            domainLookupStart: Double,
            duration: Double,
            encodedBodySize: Double,
            entryType: String,
            fetchStart: Double,
            initiatorType: String,
            loadEventEnd: Double,
            loadEventStart: Double,
            name: String,
            nextHopProtocol: String,
            redirectCount: Double,
            redirectEnd: Double,
            redirectStart: Double,
            requestStart: Double,
            responseEnd: Double,
            responseStart: Double,
            secureConnectionStart: Double,
            startTime: Double,
            transferSize: Double,
            type: String,
            unloadEventEnd: Double,
            unloadEventStart: Double,
            workerStart: Double
        ) {
            self.connectEnd = connectEnd
            self.connectStart = connectStart
            self.decodedBodySize = decodedBodySize
            self.domComplete = domComplete
            self.domContentLoadedEventEnd = domContentLoadedEventEnd
            self.domContentLoadedEventStart = domContentLoadedEventStart
            self.domInteractive = domInteractive
            self.domainLookupEnd = domainLookupEnd
            self.domainLookupStart = domainLookupStart
            self.duration = duration
            self.encodedBodySize = encodedBodySize
            self.entryType = entryType
            self.fetchStart = fetchStart
            self.initiatorType = initiatorType
            self.loadEventEnd = loadEventEnd
            self.loadEventStart = loadEventStart
            self.name = name
            self.nextHopProtocol = nextHopProtocol
            self.redirectCount = redirectCount
            self.redirectEnd = redirectEnd
            self.redirectStart = redirectStart
            self.requestStart = requestStart
            self.responseEnd = responseEnd
            self.responseStart = responseStart
            self.secureConnectionStart = secureConnectionStart
            self.startTime = startTime
            self.transferSize = transferSize
            self.type = type
            self.unloadEventEnd = unloadEventEnd
            self.unloadEventStart = unloadEventStart
            self.workerStart = workerStart
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verdicts: Hashable, Sendable, JSON.Coded {
        public var overall: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Verdicts.Overall

        public init(overall: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Verdicts.Overall) {
            self.overall = overall
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scan: Hashable, Sendable, JSON.Coded {
        public var certificates: [Cloudflare.Certificates]
        public var geo: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Geo
        public var meta: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta
        public var page: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page
        public var performance: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Performance]
        public var task: Cloudflare.Tasks
        public var verdicts: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Verdicts
        public var asns: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Asns?
        public var domains: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains?
        public var ips: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Ips?
        public var links: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Links?

        @inline(never)
        public init(
            certificates: [Cloudflare.Certificates],
            geo: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Geo,
            meta: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Meta,
            page: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Page,
            performance: [CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Performance],
            task: Cloudflare.Tasks,
            verdicts: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Verdicts,
            asns: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Asns? = nil,
            domains: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Domains? = nil,
            ips: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Ips? = nil,
            links: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan.Links? = nil
        ) {
            self.certificates = certificates
            self.geo = geo
            self.meta = meta
            self.page = page
            self.performance = performance
            self.task = task
            self.verdicts = verdicts
            self.asns = asns
            self.domains = domains
            self.ips = ips
            self.links = links
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var scan: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan

        @inline(never)
        public init(scan: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.Result.Scan) {
            self.scan = scan
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.UrlscannerGetScanReply.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanIdReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(CloudflareContracts29.Accounts.Urlscanner.Scan.Reply.GetAccountIdScanId.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.UrlscannerGetScanReply.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
