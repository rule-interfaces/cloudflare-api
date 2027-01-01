public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scan: Scan.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply.Create
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/scan"
        HTTP.Body.json(CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.self)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("agentReadiness")
        public var agentReadiness: Bool?
        public var country: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Country?
        @Named("customHeaders")
        public var customHeaders: [String: String]?
        public var customagent: String?
        public var referer: String?
        @Named("screenshotsResolutions")
        public var screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.ScreenshotsResolutions]?
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Visibility?

        public init(
            url: String,
            agentReadiness: Bool? = nil,
            country: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Country? = nil,
            customHeaders: [String: String]? = nil,
            customagent: String? = nil,
            referer: String? = nil,
            screenshotsResolutions: [CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.ScreenshotsResolutions]? = nil,
            visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Visibility? = nil
        ) {
            self.url = url
            self.agentReadiness = agentReadiness
            self.country = country
            self.customHeaders = customHeaders
            self.customagent = customagent
            self.referer = referer
            self.screenshotsResolutions = screenshotsResolutions
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var api: String
        public var message: String
        public var result: String
        public var url: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply.Create.Visibility
        public var options: Cloudflare.Options3?

        public init(
            api: String,
            message: String,
            result: String,
            url: String,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            visibility: CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply.Create.Visibility,
            options: Cloudflare.Options3? = nil
        ) {
            self.api = api
            self.message = message
            self.result = result
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
            self.options = options
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Country {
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

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.ScreenshotsResolutions {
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

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create.Visibility {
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

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create {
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

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create {
    public enum ScreenshotsResolutions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply.Create.Visibility {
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

extension CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Reply.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/search"
        HTTP.Query.form(CloudflareContracts29.Accounts.Urlscanner.V2.Search.Request.GetQuery.self)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var size: Int64?
        public var q: String?

        public init(size: Int64? = nil, q: String? = nil) {
            self.size = size
            self.q = q
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: [CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results]

        public init(results: [CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results]) {
            self.results = results
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var country: String
        public var ip: String
        public var url: String

        public init(asn: String, country: String, ip: String, url: String) {
            self.asn = asn
            self.country = country
            self.ip = ip
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        @Named("dataLength")
        public var dataLength: Double
        public var requests: Double
        @Named("uniqCountries")
        public var uniqCountries: Double
        @Named("uniqIPs")
        public var uniqIps: Double

        public init(dataLength: Double, requests: Double, uniqCountries: Double, uniqIps: Double) {
            self.dataLength = dataLength
            self.requests = requests
            self.uniqCountries = uniqCountries
            self.uniqIps = uniqIps
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        public var time: String
        public var url: String
        public var uuid: String
        public var visibility: String

        public init(time: String, url: String, uuid: String, visibility: String) {
            self.time = time
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verdicts: Hashable, Sendable, JSON.Coded {
        public var malicious: Bool

        public init(malicious: Bool) {
            self.malicious = malicious
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var page: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Page
        public var result: String
        public var stats: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Stats
        public var task: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Task
        public var verdicts: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Verdicts

        public init(
            id: String,
            page: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Page,
            result: String,
            stats: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Stats,
            task: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Task,
            verdicts: CloudflareContracts29.Accounts.Urlscanner.V2.Search.Reply.Get.Results.Verdicts
        ) {
            self.id = id
            self.page = page
            self.result = result
            self.stats = stats
            self.task = task
            self.verdicts = verdicts
        }
    }
}
