public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
import Form_IETF_RFC_4122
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
    public struct Result: Result.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "urlscanner/v2/result"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data
        public var lists: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Lists
        public var meta: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta
        public var page: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Page
        public var scanner: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Scanner
        public var stats: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats
        public var task: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Task
        public var verdicts: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Verdicts

        @inline(never)
        public init(
            data: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data,
            lists: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Lists,
            meta: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta,
            page: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Page,
            scanner: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Scanner,
            stats: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats,
            task: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Task,
            verdicts: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Verdicts
        ) {
            self.data = data
            self.lists = lists
            self.meta = meta
            self.page = page
            self.scanner = scanner
            self.stats = stats
            self.task = task
            self.verdicts = verdicts
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Console {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var source: String
        public var text: String
        public var url: String

        public init(level: String, source: String, text: String, url: String) {
            self.level = level
            self.source = source
            self.text = text
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Initiator: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var type: String
        public var url: String

        public init(host: String, type: String, url: String) {
            self.host = host
            self.type = type
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectResponse: Hashable, Sendable, JSON.Coded {
        public var charset: String
        @Named("mimeType")
        public var mimeType: String
        public var `protocol`: String
        @Named("remoteIPAddress")
        public var remoteIpAddress: String
        @Named("remotePort")
        public var remotePort: Double
        @Named("securityHeaders")
        public var securityHeaders: [Cloudflare.Attributes]
        @Named("securityState")
        public var securityState: String
        public var status: Double
        @Named("statusText")
        public var statusText: String
        public var url: String
        public var headers: JSON?

        public init(
            charset: String,
            mimeType: String,
            protocol: String,
            remoteIpAddress: String,
            remotePort: Double,
            securityHeaders: [Cloudflare.Attributes],
            securityState: String,
            status: Double,
            statusText: String,
            url: String,
            headers: JSON? = nil
        ) {
            self.charset = charset
            self.mimeType = mimeType
            self.`protocol` = `protocol`
            self.remoteIpAddress = remoteIpAddress
            self.remotePort = remotePort
            self.securityHeaders = securityHeaders
            self.securityState = securityState
            self.status = status
            self.statusText = statusText
            self.url = url
            self.headers = headers
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestValue: Hashable, Sendable, JSON.Coded {
        @Named("initialPriority")
        public var initialPriority: String
        @Named("isSameSite")
        public var isSameSite: Bool
        public var method: String
        @Named("mixedContentType")
        public var mixedContentType: String
        @Named("referrerPolicy")
        public var referrerPolicy: String
        public var url: String
        public var headers: JSON?

        public init(initialPriority: String, isSameSite: Bool, method: String, mixedContentType: String, referrerPolicy: String, url: String, headers: JSON? = nil) {
            self.initialPriority = initialPriority
            self.isSameSite = isSameSite
            self.method = method
            self.mixedContentType = mixedContentType
            self.referrerPolicy = referrerPolicy
            self.url = url
            self.headers = headers
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.RequestsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var headers: Cloudflare.Headers2
        @Named("initialPriority")
        public var initialPriority: String
        @Named("isSameSite")
        public var isSameSite: Bool
        public var method: String
        @Named("mixedContentType")
        public var mixedContentType: String
        @Named("referrerPolicy")
        public var referrerPolicy: String
        public var url: String

        public init(headers: Cloudflare.Headers2, initialPriority: String, isSameSite: Bool, method: String, mixedContentType: String, referrerPolicy: String, url: String) {
            self.headers = headers
            self.initialPriority = initialPriority
            self.isSameSite = isSameSite
            self.method = method
            self.mixedContentType = mixedContentType
            self.referrerPolicy = referrerPolicy
            self.url = url
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.ResponseValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityDetails: Hashable, Sendable, JSON.Coded {
        @Named("certificateId")
        public var certificateId: Double
        @Named("certificateTransparencyCompliance")
        public var certificateTransparencyCompliance: String
        public var cipher: String
        @Named("encryptedClientHello")
        public var encryptedClientHello: Bool
        public var issuer: String
        @Named("keyExchange")
        public var keyExchange: String
        @Named("keyExchangeGroup")
        public var keyExchangeGroup: String
        public var `protocol`: String
        @Named("sanList")
        public var sanList: [String]
        @Named("serverSignatureAlgorithm")
        public var serverSignatureAlgorithm: Double
        @Named("subjectName")
        public var subjectName: String
        @Named("validFrom")
        public var validFrom: Double
        @Named("validTo")
        public var validTo: Double

        public init(
            certificateId: Double,
            certificateTransparencyCompliance: String,
            cipher: String,
            encryptedClientHello: Bool,
            issuer: String,
            keyExchange: String,
            keyExchangeGroup: String,
            protocol: String,
            sanList: [String],
            serverSignatureAlgorithm: Double,
            subjectName: String,
            validFrom: Double,
            validTo: Double
        ) {
            self.certificateId = certificateId
            self.certificateTransparencyCompliance = certificateTransparencyCompliance
            self.cipher = cipher
            self.encryptedClientHello = encryptedClientHello
            self.issuer = issuer
            self.keyExchange = keyExchange
            self.keyExchangeGroup = keyExchangeGroup
            self.`protocol` = `protocol`
            self.sanList = sanList
            self.serverSignatureAlgorithm = serverSignatureAlgorithm
            self.subjectName = subjectName
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geoip: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var country: String
        public var countryName: String
        @Named("geonameId")
        public var geonameId: String
        public var ll: [Double]
        public var region: String

        public init(city: String, country: String, countryName: String, geonameId: String, ll: [Double], region: String) {
            self.city = city
            self.country = country
            self.countryName = countryName
            self.geonameId = geonameId
            self.ll = ll
            self.region = region
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseValue: Hashable, Sendable, JSON.Coded {
        public var charset: String
        @Named("mimeType")
        public var mimeType: String
        public var `protocol`: String
        @Named("remoteIPAddress")
        public var remoteIpAddress: String
        @Named("remotePort")
        public var remotePort: Double
        @Named("securityDetails")
        public var securityDetails: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.ResponseValue.SecurityDetails
        @Named("securityHeaders")
        public var securityHeaders: [Cloudflare.Attributes]
        @Named("securityState")
        public var securityState: String
        public var status: Double
        @Named("statusText")
        public var statusText: String
        public var url: String
        public var headers: JSON?

        public init(
            charset: String,
            mimeType: String,
            protocol: String,
            remoteIpAddress: String,
            remotePort: Double,
            securityDetails: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.ResponseValue.SecurityDetails,
            securityHeaders: [Cloudflare.Attributes],
            securityState: String,
            status: Double,
            statusText: String,
            url: String,
            headers: JSON? = nil
        ) {
            self.charset = charset
            self.mimeType = mimeType
            self.`protocol` = `protocol`
            self.remoteIpAddress = remoteIpAddress
            self.remotePort = remotePort
            self.securityDetails = securityDetails
            self.securityHeaders = securityHeaders
            self.securityState = securityState
            self.status = status
            self.statusText = statusText
            self.url = url
            self.headers = headers
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        @Named("documentURL")
        public var documentUrl: String
        @Named("hasUserGesture")
        public var hasUserGesture: Bool
        public var initiator: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request.Initiator
        @Named("redirectHasExtraInfo")
        public var redirectHasExtraInfo: Bool
        public var request: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request.RequestValue
        @Named("requestId")
        public var requestId: String
        public var type: String
        @Named("wallTime")
        public var wallTime: Double
        @Named("frameId")
        public var frameId: String?
        @Named("loaderId")
        public var loaderId: String?
        @Named("primaryRequest")
        public var primaryRequest: Bool?
        @Named("redirectResponse")
        public var redirectResponse: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request.RedirectResponse?

        public init(
            documentUrl: String,
            hasUserGesture: Bool,
            initiator: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request.Initiator,
            redirectHasExtraInfo: Bool,
            request: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request.RequestValue,
            requestId: String,
            type: String,
            wallTime: Double,
            frameId: String? = nil,
            loaderId: String? = nil,
            primaryRequest: Bool? = nil,
            redirectResponse: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request.RedirectResponse? = nil
        ) {
            self.documentUrl = documentUrl
            self.hasUserGesture = hasUserGesture
            self.initiator = initiator
            self.redirectHasExtraInfo = redirectHasExtraInfo
            self.request = request
            self.requestId = requestId
            self.type = type
            self.wallTime = wallTime
            self.frameId = frameId
            self.loaderId = loaderId
            self.primaryRequest = primaryRequest
            self.redirectResponse = redirectResponse
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestsValue: Hashable, Sendable, JSON.Coded {
        @Named("documentURL")
        public var documentUrl: String
        @Named("frameId")
        public var frameId: String
        @Named("hasUserGesture")
        public var hasUserGesture: Bool
        public var initiator: Cloudflare.Items
        @Named("loaderId")
        public var loaderId: String
        @Named("redirectHasExtraInfo")
        public var redirectHasExtraInfo: Bool
        public var request: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.RequestsValue.Request
        @Named("requestId")
        public var requestId: String
        public var type: String
        @Named("wallTime")
        public var wallTime: Double

        public init(
            documentUrl: String,
            frameId: String,
            hasUserGesture: Bool,
            initiator: Cloudflare.Items,
            loaderId: String,
            redirectHasExtraInfo: Bool,
            request: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.RequestsValue.Request,
            requestId: String,
            type: String,
            wallTime: Double
        ) {
            self.documentUrl = documentUrl
            self.frameId = frameId
            self.hasUserGesture = hasUserGesture
            self.initiator = initiator
            self.loaderId = loaderId
            self.redirectHasExtraInfo = redirectHasExtraInfo
            self.request = request
            self.requestId = requestId
            self.type = type
            self.wallTime = wallTime
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var asn: Cloudflare.Asn
        @Named("dataLength")
        public var dataLength: Double
        @Named("encodedDataLength")
        public var encodedDataLength: Double
        public var geoip: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.Geoip
        @Named("hasExtraInfo")
        public var hasExtraInfo: Bool
        @Named("requestId")
        public var requestId: String
        public var response: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.ResponseValue
        public var size: Double
        public var type: String
        @Named("contentAvailable")
        public var contentAvailable: Bool?
        public var hash: String?

        @inline(never)
        public init(
            asn: Cloudflare.Asn,
            dataLength: Double,
            encodedDataLength: Double,
            geoip: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.Geoip,
            hasExtraInfo: Bool,
            requestId: String,
            response: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response.ResponseValue,
            size: Double,
            type: String,
            contentAvailable: Bool? = nil,
            hash: String? = nil
        ) {
            self.asn = asn
            self.dataLength = dataLength
            self.encodedDataLength = encodedDataLength
            self.geoip = geoip
            self.hasExtraInfo = hasExtraInfo
            self.requestId = requestId
            self.response = response
            self.size = size
            self.type = type
            self.contentAvailable = contentAvailable
            self.hash = hash
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Console: Hashable, Sendable, JSON.Coded {
        public var message: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Console.Message

        public init(message: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Console.Message) {
            self.message = message
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cookies: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var expires: Double
        @Named("httpOnly")
        public var httpOnly: Bool
        public var name: String
        public var path: String
        public var priority: String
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

        public init(
            domain: String,
            expires: Double,
            httpOnly: Bool,
            name: String,
            path: String,
            priority: String,
            sameParty: Bool,
            secure: Bool,
            session: Bool,
            size: Double,
            sourcePort: Double,
            sourceScheme: String,
            value: String
        ) {
            self.domain = domain
            self.expires = expires
            self.httpOnly = httpOnly
            self.name = name
            self.path = path
            self.priority = priority
            self.sameParty = sameParty
            self.secure = secure
            self.session = session
            self.size = size
            self.sourcePort = sourcePort
            self.sourceScheme = sourceScheme
            self.value = value
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Globals: Hashable, Sendable, JSON.Coded {
        public var prop: String
        public var type: String

        public init(prop: String, type: String) {
            self.prop = prop
            self.type = type
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Performance: Hashable, Sendable, JSON.Coded {
        public var duration: Double
        @Named("entryType")
        public var entryType: String
        public var name: String
        @Named("startTime")
        public var startTime: Double

        public init(duration: Double, entryType: String, name: String, startTime: Double) {
            self.duration = duration
            self.entryType = entryType
            self.name = name
            self.startTime = startTime
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var request: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request
        public var response: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response
        public var requests: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.RequestsValue]?

        @inline(never)
        public init(
            request: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Request,
            response: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.Response,
            requests: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests.RequestsValue]? = nil
        ) {
            self.request = request
            self.response = response
            self.requests = requests
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotAccessControl: Hashable, Sendable, JSON.Coded {
        @Named("contentSignals")
        public var contentSignals: Cloudflare.ContentSignals
        @Named("robotsTxtAiRules")
        public var robotsTxtAiRules: Cloudflare.ContentSignals
        @Named("webBotAuth")
        public var webBotAuth: Cloudflare.ContentSignals

        public init(contentSignals: Cloudflare.ContentSignals, robotsTxtAiRules: Cloudflare.ContentSignals, webBotAuth: Cloudflare.ContentSignals) {
            self.contentSignals = contentSignals
            self.robotsTxtAiRules = robotsTxtAiRules
            self.webBotAuth = webBotAuth
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commerce: Hashable, Sendable, JSON.Coded {
        public var acp: Cloudflare.ContentSignals
        public var ap2: Cloudflare.ContentSignals
        public var mpp: Cloudflare.ContentSignals
        public var ucp: Cloudflare.ContentSignals
        public var x402: Cloudflare.ContentSignals

        public init(acp: Cloudflare.ContentSignals, ap2: Cloudflare.ContentSignals, mpp: Cloudflare.ContentSignals, ucp: Cloudflare.ContentSignals, x402: Cloudflare.ContentSignals) {
            self.acp = acp
            self.ap2 = ap2
            self.mpp = mpp
            self.ucp = ucp
            self.x402 = x402
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentAccessibility: Hashable, Sendable, JSON.Coded {
        @Named("markdownNegotiation")
        public var markdownNegotiation: Cloudflare.ContentSignals
        @Named("searchForAgents")
        public var searchForAgents: Cloudflare.ContentSignals?

        public init(markdownNegotiation: Cloudflare.ContentSignals, searchForAgents: Cloudflare.ContentSignals? = nil) {
            self.markdownNegotiation = markdownNegotiation
            self.searchForAgents = searchForAgents
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discoverability: Hashable, Sendable, JSON.Coded {
        @Named("dnsAid")
        public var dnsAid: Cloudflare.ContentSignals
        @Named("linkHeaders")
        public var linkHeaders: Cloudflare.ContentSignals
        @Named("robotsTxt")
        public var robotsTxt: Cloudflare.ContentSignals
        public var sitemap: Cloudflare.ContentSignals

        public init(dnsAid: Cloudflare.ContentSignals, linkHeaders: Cloudflare.ContentSignals, robotsTxt: Cloudflare.ContentSignals, sitemap: Cloudflare.ContentSignals) {
            self.dnsAid = dnsAid
            self.linkHeaders = linkHeaders
            self.robotsTxt = robotsTxt
            self.sitemap = sitemap
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discovery: Hashable, Sendable, JSON.Coded {
        @Named("a2aAgentCard")
        public var a2aAgentCard: Cloudflare.ContentSignals
        @Named("agentSkills")
        public var agentSkills: Cloudflare.ContentSignals
        @Named("apiCatalog")
        public var apiCatalog: Cloudflare.ContentSignals
        public var ard: Cloudflare.ContentSignals
        @Named("authMd")
        public var authMd: Cloudflare.ContentSignals
        @Named("mcpServerCard")
        public var mcpServerCard: Cloudflare.ContentSignals
        @Named("oauthDiscovery")
        public var oauthDiscovery: Cloudflare.ContentSignals
        @Named("oauthProtectedResource")
        public var oauthProtectedResource: Cloudflare.ContentSignals
        @Named("personalAgentProtocol")
        public var personalAgentProtocol: Cloudflare.ContentSignals
        @Named("webMcp")
        public var webMcp: Cloudflare.ContentSignals

        @inline(never)
        public init(
            a2aAgentCard: Cloudflare.ContentSignals,
            agentSkills: Cloudflare.ContentSignals,
            apiCatalog: Cloudflare.ContentSignals,
            ard: Cloudflare.ContentSignals,
            authMd: Cloudflare.ContentSignals,
            mcpServerCard: Cloudflare.ContentSignals,
            oauthDiscovery: Cloudflare.ContentSignals,
            oauthProtectedResource: Cloudflare.ContentSignals,
            personalAgentProtocol: Cloudflare.ContentSignals,
            webMcp: Cloudflare.ContentSignals
        ) {
            self.a2aAgentCard = a2aAgentCard
            self.agentSkills = agentSkills
            self.apiCatalog = apiCatalog
            self.ard = ard
            self.authMd = authMd
            self.mcpServerCard = mcpServerCard
            self.oauthDiscovery = oauthDiscovery
            self.oauthProtectedResource = oauthProtectedResource
            self.personalAgentProtocol = personalAgentProtocol
            self.webMcp = webMcp
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.NextLevel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requirements: Hashable, Sendable, JSON.Coded {
        public var check: String
        public var description: String
        public var prompt: String
        @Named("skillUrl")
        public var skillUrl: String
        @Named("specUrls")
        public var specUrls: [String]

        public init(check: String, description: String, prompt: String, skillUrl: String, specUrls: [String]) {
            self.check = check
            self.description = description
            self.prompt = prompt
            self.skillUrl = skillUrl
            self.specUrls = specUrls
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        @Named("botAccessControl")
        public var botAccessControl: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.BotAccessControl
        public var commerce: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.Commerce
        @Named("contentAccessibility")
        public var contentAccessibility: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.ContentAccessibility
        public var discoverability: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.Discoverability
        public var discovery: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.Discovery

        @inline(never)
        public init(
            botAccessControl: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.BotAccessControl,
            commerce: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.Commerce,
            contentAccessibility: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.ContentAccessibility,
            discoverability: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.Discoverability,
            discovery: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks.Discovery
        ) {
            self.botAccessControl = botAccessControl
            self.commerce = commerce
            self.contentAccessibility = contentAccessibility
            self.discoverability = discoverability
            self.discovery = discovery
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextLevel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var requirements: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.NextLevel.Requirements]
        public var target: Int64

        public init(name: String, requirements: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.NextLevel.Requirements], target: Int64) {
            self.name = name
            self.requirements = requirements
            self.target = target
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Asn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var country: String
        public var description: String
        public var ip: String
        public var name: String

        public init(asn: String, country: String, description: String, ip: String, name: String) {
            self.asn = asn
            self.country = country
            self.description = description
            self.ip = ip
            self.name = name
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.DomainCategories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var inherited: JSON
        @Named("isPrimary")
        public var isPrimary: Bool
        public var name: String

        public init(inherited: JSON, isPrimary: Bool, name: String) {
            self.inherited = inherited
            self.isPrimary = isPrimary
            self.name = name
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Geoip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var geoip: Cloudflare.Geoip
        public var ip: String

        public init(geoip: Cloudflare.Geoip, ip: String) {
            self.geoip = geoip
            self.ip = ip
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RadarRank {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var hostname: String
        public var rank: Double?

        public init(bucket: String, hostname: String, rank: Double? = nil) {
            self.bucket = bucket
            self.hostname = hostname
            self.rank = rank
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSignal: Hashable, Sendable, JSON.Coded {
        @Named("ai-input")
        public var aiInput: String?
        @Named("ai-train")
        public var aiTrain: String?
        public var search: String?

        public init(aiInput: String? = nil, aiTrain: String? = nil, search: String? = nil) {
            self.aiInput = aiInput
            self.aiTrain = aiTrain
            self.search = search
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var allow: [String]
        public var disallow: [String]
        @Named("contentSignal")
        public var contentSignal: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data.Rules.ContentSignal?
        @Named("crawlDelay")
        public var crawlDelay: Double?

        public init(
            allow: [String],
            disallow: [String],
            contentSignal: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data.Rules.ContentSignal? = nil,
            crawlDelay: Double? = nil
        ) {
            self.allow = allow
            self.disallow = disallow
            self.contentSignal = contentSignal
            self.crawlDelay = crawlDelay
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var rules: [String: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data.Rules]
        public var sitemaps: [String]
        public var hash: String?

        public init(rules: [String: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data.Rules], sitemaps: [String], hash: String? = nil) {
            self.rules = rules
            self.sitemaps = sitemaps
            self.hash = hash
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherited: Hashable, Sendable, JSON.Coded {
        public var content: [Cloudflare.Categories]
        public var from: String
        public var risks: [Cloudflare.Categories]

        public init(content: [Cloudflare.Categories], from: String, risks: [Cloudflare.Categories]) {
            self.content = content
            self.from = from
            self.risks = risks
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var content: [Cloudflare.Categories]
        public var inherited: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories.Data.Inherited
        public var name: String
        public var risks: [Cloudflare.Categories]

        public init(
            content: [Cloudflare.Categories],
            inherited: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories.Data.Inherited,
            name: String,
            risks: [Cloudflare.Categories]
        ) {
            self.content = content
            self.inherited = inherited
            self.name = name
            self.risks = risks
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var priority: Int64

        public init(name: String, priority: Int64) {
            self.name = name
            self.priority = priority
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confidence: Hashable, Sendable, JSON.Coded {
        public var confidence: Double
        public var name: String
        public var pattern: String
        @Named("patternType")
        public var patternType: String

        public init(confidence: Double, name: String, pattern: String, patternType: String) {
            self.confidence = confidence
            self.name = name
            self.pattern = pattern
            self.patternType = patternType
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var app: String
        public var categories: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data.Categories]
        public var confidence: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data.Confidence]
        @Named("confidenceTotal")
        public var confidenceTotal: Double
        public var icon: String
        public var website: String

        public init(
            app: String,
            categories: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data.Categories],
            confidence: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data.Confidence],
            confidenceTotal: Double,
            icon: String,
            website: String
        ) {
            self.app = app
            self.categories = categories
            self.confidence = confidence
            self.confidenceTotal = confidenceTotal
            self.icon = icon
            self.website = website
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentReadiness: Hashable, Sendable, JSON.Coded {
        public var checks: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks
        public var level: Int64
        @Named("levelName")
        public var levelName: String
        @Named("commerceSignals")
        public var commerceSignals: [String]?
        @Named("isCommerce")
        public var isCommerce: Bool?
        @Named("nextLevel")
        public var nextLevel: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.NextLevel?

        @inline(never)
        public init(
            checks: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.Checks,
            level: Int64,
            levelName: String,
            commerceSignals: [String]? = nil,
            isCommerce: Bool? = nil,
            nextLevel: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness.NextLevel? = nil
        ) {
            self.checks = checks
            self.level = level
            self.levelName = levelName
            self.commerceSignals = commerceSignals
            self.isCommerce = isCommerce
            self.nextLevel = nextLevel
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asn: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Asn.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Asn.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.Dns]

        public init(data: [Cloudflare.Dns]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCategories: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.DomainCategories.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.DomainCategories.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geoip: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Geoip.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Geoip.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarRank: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RadarRank.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RadarRank.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RobotsTxt: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlCategories: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Wappa: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data]

        public init(data: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa.Data]) {
            self.data = data
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processors: Hashable, Sendable, JSON.Coded {
        public var asn: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Asn
        public var dns: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Dns
        @Named("domainCategories")
        public var domainCategories: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.DomainCategories
        public var geoip: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Geoip
        public var phishing: Cloudflare.Phishing
        @Named("radarRank")
        public var radarRank: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RadarRank
        public var wappa: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa
        @Named("agentReadiness")
        public var agentReadiness: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness?
        public var phishingV2: Cloudflare.Phishing?
        @Named("robotsTxt")
        public var robotsTxt: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt?
        @Named("urlCategories")
        public var urlCategories: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories?

        @inline(never)
        public init(
            asn: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Asn,
            dns: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Dns,
            domainCategories: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.DomainCategories,
            geoip: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Geoip,
            phishing: Cloudflare.Phishing,
            radarRank: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RadarRank,
            wappa: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.Wappa,
            agentReadiness: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.AgentReadiness? = nil,
            phishingV2: Cloudflare.Phishing? = nil,
            robotsTxt: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.RobotsTxt? = nil,
            urlCategories: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors.UrlCategories? = nil
        ) {
            self.asn = asn
            self.dns = dns
            self.domainCategories = domainCategories
            self.geoip = geoip
            self.phishing = phishing
            self.radarRank = radarRank
            self.wappa = wappa
            self.agentReadiness = agentReadiness
            self.phishingV2 = phishingV2
            self.robotsTxt = robotsTxt
            self.urlCategories = urlCategories
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Page {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshot: Hashable, Sendable, JSON.Coded {
        public var dhash: String
        @Named("mm3Hash")
        public var mm3Hash: Double
        public var name: String
        public var phash: String

        public init(dhash: String, mm3Hash: Double, name: String, phash: String) {
            self.dhash = dhash
            self.mm3Hash = mm3Hash
            self.name = name
            self.phash = phash
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.TlsStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Protocols: Hashable, Sendable, JSON.Coded {
        @Named("TLS 1.3 / AES_128_GCM")
        public var tls13Aes128Gcm: Double

        public init(tls13Aes128Gcm: Double) {
            self.tls13Aes128Gcm = tls13Aes128Gcm
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var countries: [String]
        public var domain: String
        @Named("encodedSize")
        public var encodedSize: Double
        public var index: Double
        public var initiators: [String]
        public var ips: [String]
        public var redirects: Double
        public var size: Double

        public init(count: Int64, countries: [String], domain: String, encodedSize: Double, index: Double, initiators: [String], ips: [String], redirects: Double, size: Double) {
            self.count = count
            self.countries = countries
            self.domain = domain
            self.encodedSize = encodedSize
            self.index = index
            self.initiators = initiators
            self.ips = ips
            self.redirects = redirects
            self.size = size
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpStats: Hashable, Sendable, JSON.Coded {
        public var asn: Cloudflare.Asn
        public var countries: [String]
        public var domains: [String]
        @Named("encodedSize")
        public var encodedSize: Double
        public var geoip: Cloudflare.Geoip
        public var index: Double
        public var ip: String
        public var ipv6: Bool
        public var redirects: Double
        public var requests: Double
        public var size: Double
        public var count: Int64?

        public init(
            asn: Cloudflare.Asn,
            countries: [String],
            domains: [String],
            encodedSize: Double,
            geoip: Cloudflare.Geoip,
            index: Double,
            ip: String,
            ipv6: Bool,
            redirects: Double,
            requests: Double,
            size: Double,
            count: Int64? = nil
        ) {
            self.asn = asn
            self.countries = countries
            self.domains = domains
            self.encodedSize = encodedSize
            self.geoip = geoip
            self.index = index
            self.ip = ip
            self.ipv6 = ipv6
            self.redirects = redirects
            self.requests = requests
            self.size = size
            self.count = count
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var countries: [String]
        @Named("encodedSize")
        public var encodedSize: Double
        public var ips: [String]
        public var `protocol`: String
        public var size: Double

        public init(count: Int64, countries: [String], encodedSize: Double, ips: [String], protocol: String, size: Double) {
            self.count = count
            self.countries = countries
            self.encodedSize = encodedSize
            self.ips = ips
            self.`protocol` = `protocol`
            self.size = size
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceStats: Hashable, Sendable, JSON.Coded {
        public var compression: Double
        public var count: Int64
        public var countries: [String]
        @Named("encodedSize")
        public var encodedSize: Double
        public var ips: [String]
        public var percentage: Double
        public var size: Double
        public var type: String

        public init(compression: Double, count: Int64, countries: [String], encodedSize: Double, ips: [String], percentage: Double, size: Double, type: String) {
            self.compression = compression
            self.count = count
            self.countries = countries
            self.encodedSize = encodedSize
            self.ips = ips
            self.percentage = percentage
            self.size = size
            self.type = type
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var countries: [String]
        @Named("encodedSize")
        public var encodedSize: Double
        public var ips: [String]
        public var server: String
        public var size: Double

        public init(count: Int64, countries: [String], encodedSize: Double, ips: [String], server: String, size: Double) {
            self.count = count
            self.countries = countries
            self.encodedSize = encodedSize
            self.ips = ips
            self.server = server
            self.size = size
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var countries: [String]
        @Named("encodedSize")
        public var encodedSize: Double
        public var ips: [String]
        public var protocols: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.TlsStats.Protocols
        @Named("securityState")
        public var securityState: String
        public var size: Double

        public init(
            count: Int64,
            countries: [String],
            encodedSize: Double,
            ips: [String],
            protocols: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.TlsStats.Protocols,
            securityState: String,
            size: Double
        ) {
            self.count = count
            self.countries = countries
            self.encodedSize = encodedSize
            self.ips = ips
            self.protocols = protocols
            self.securityState = securityState
            self.size = size
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Task {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("customHeaders")
        public var customHeaders: JSON?
        @Named("screenshotsResolutions")
        public var screenshotsResolutions: [String]?

        public init(customHeaders: JSON? = nil, screenshotsResolutions: [String]? = nil) {
            self.customHeaders = customHeaders
            self.screenshotsResolutions = screenshotsResolutions
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Verdicts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overall: Hashable, Sendable, JSON.Coded {
        public var categories: [String]
        @Named("hasVerdicts")
        public var hasVerdicts: Bool
        public var malicious: Bool
        public var tags: [String]

        public init(categories: [String], hasVerdicts: Bool, malicious: Bool, tags: [String]) {
            self.categories = categories
            self.hasVerdicts = hasVerdicts
            self.malicious = malicious
            self.tags = tags
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var console: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Console]
        public var cookies: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Cookies]
        public var globals: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Globals]
        public var links: [Cloudflare.Link]
        public var performance: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Performance]
        public var requests: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests]

        public init(
            console: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Console],
            cookies: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Cookies],
            globals: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Globals],
            links: [Cloudflare.Link],
            performance: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Performance],
            requests: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Data.Requests]
        ) {
            self.console = console
            self.cookies = cookies
            self.globals = globals
            self.links = links
            self.performance = performance
            self.requests = requests
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lists: Hashable, Sendable, JSON.Coded {
        public var asns: [String]
        public var certificates: [Cloudflare.Certificates]
        public var continents: [String]
        public var countries: [String]
        public var domains: [String]
        public var hashes: [String]
        public var ips: [String]
        @Named("linkDomains")
        public var linkDomains: [String]
        public var servers: [String]
        public var urls: [String]

        public init(
            asns: [String],
            certificates: [Cloudflare.Certificates],
            continents: [String],
            countries: [String],
            domains: [String],
            hashes: [String],
            ips: [String],
            linkDomains: [String],
            servers: [String],
            urls: [String]
        ) {
            self.asns = asns
            self.certificates = certificates
            self.continents = continents
            self.countries = countries
            self.domains = domains
            self.hashes = hashes
            self.ips = ips
            self.linkDomains = linkDomains
            self.servers = servers
            self.urls = urls
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var processors: Cloudflare.Indirect<CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors>

        public init(processors: Cloudflare.Indirect<CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Meta.Processors>) {
            self.processors = processors
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        @Named("apexDomain")
        public var apexDomain: String
        public var asn: String
        public var asnname: String
        public var city: String
        public var country: String
        public var domain: String
        public var ip: String
        @Named("mimeType")
        public var mimeType: String
        public var server: String
        public var status: String
        public var title: String
        @Named("tlsAgeDays")
        public var tlsAgeDays: Double
        @Named("tlsIssuer")
        public var tlsIssuer: String
        @Named("tlsValidDays")
        public var tlsValidDays: Double
        @Named("tlsValidFrom")
        public var tlsValidFrom: String
        public var url: String
        public var screenshot: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Page.Screenshot?

        public init(
            apexDomain: String,
            asn: String,
            asnname: String,
            city: String,
            country: String,
            domain: String,
            ip: String,
            mimeType: String,
            server: String,
            status: String,
            title: String,
            tlsAgeDays: Double,
            tlsIssuer: String,
            tlsValidDays: Double,
            tlsValidFrom: String,
            url: String,
            screenshot: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Page.Screenshot? = nil
        ) {
            self.apexDomain = apexDomain
            self.asn = asn
            self.asnname = asnname
            self.city = city
            self.country = country
            self.domain = domain
            self.ip = ip
            self.mimeType = mimeType
            self.server = server
            self.status = status
            self.title = title
            self.tlsAgeDays = tlsAgeDays
            self.tlsIssuer = tlsIssuer
            self.tlsValidDays = tlsValidDays
            self.tlsValidFrom = tlsValidFrom
            self.url = url
            self.screenshot = screenshot
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scanner: Hashable, Sendable, JSON.Coded {
        public var colo: String
        public var country: String

        public init(colo: String, country: String) {
            self.colo = colo
            self.country = country
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        @Named("IPv6Percentage")
        public var ipv6Percentage: Double
        @Named("domainStats")
        public var domainStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.DomainStats]
        @Named("ipStats")
        public var ipStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.IpStats]
        public var malicious: Double
        @Named("protocolStats")
        public var protocolStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.ProtocolStats]
        @Named("resourceStats")
        public var resourceStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.ResourceStats]
        @Named("securePercentage")
        public var securePercentage: Double
        @Named("secureRequests")
        public var secureRequests: Double
        @Named("serverStats")
        public var serverStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.ServerStats]
        @Named("tlsStats")
        public var tlsStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.TlsStats]
        @Named("totalLinks")
        public var totalLinks: Double
        @Named("uniqASNs")
        public var uniqAsns: Double
        @Named("uniqCountries")
        public var uniqCountries: Double

        public init(
            ipv6Percentage: Double,
            domainStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.DomainStats],
            ipStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.IpStats],
            malicious: Double,
            protocolStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.ProtocolStats],
            resourceStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.ResourceStats],
            securePercentage: Double,
            secureRequests: Double,
            serverStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.ServerStats],
            tlsStats: [CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Stats.TlsStats],
            totalLinks: Double,
            uniqAsns: Double,
            uniqCountries: Double
        ) {
            self.ipv6Percentage = ipv6Percentage
            self.domainStats = domainStats
            self.ipStats = ipStats
            self.malicious = malicious
            self.protocolStats = protocolStats
            self.resourceStats = resourceStats
            self.securePercentage = securePercentage
            self.secureRequests = secureRequests
            self.serverStats = serverStats
            self.tlsStats = tlsStats
            self.totalLinks = totalLinks
            self.uniqAsns = uniqAsns
            self.uniqCountries = uniqCountries
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        @Named("apexDomain")
        public var apexDomain: String
        @Named("domURL")
        public var domUrl: String
        public var domain: String
        public var method: String
        public var options: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Task.Options
        @Named("reportURL")
        public var reportUrl: String
        @Named("screenshotURL")
        public var screenshotUrl: String
        public var source: String
        public var success: Bool
        public var time: String
        public var url: String
        public var uuid: String
        public var visibility: String

        public init(
            apexDomain: String,
            domUrl: String,
            domain: String,
            method: String,
            options: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Task.Options,
            reportUrl: String,
            screenshotUrl: String,
            source: String,
            success: Bool,
            time: String,
            url: String,
            uuid: String,
            visibility: String
        ) {
            self.apexDomain = apexDomain
            self.domUrl = domUrl
            self.domain = domain
            self.method = method
            self.options = options
            self.reportUrl = reportUrl
            self.screenshotUrl = screenshotUrl
            self.source = source
            self.success = success
            self.time = time
            self.url = url
            self.uuid = uuid
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verdicts: Hashable, Sendable, JSON.Coded {
        public var overall: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Verdicts.Overall

        public init(overall: CloudflareContracts29.Accounts.Urlscanner.V2.Result.Reply.Get.Verdicts.Overall) {
            self.overall = overall
        }
    }
}
