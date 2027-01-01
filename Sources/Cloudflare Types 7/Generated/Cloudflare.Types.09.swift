public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_4291
public import IETF_RFC_791
public import JSON
import JSON_Domain
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCondition: Hashable, Sendable, JSON.Coded {
        public var requestIp: Cloudflare.IamRequestIp?

        public init(requestIp: Cloudflare.IamRequestIp? = nil) {
            self.requestIp = requestIp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamPolicyWithPermissionGroupsAndResources: Hashable, Sendable, JSON.Coded {
        public var effect: Cloudflare.IamPolicyWithPermissionGroupsAndResources.Effect
        public var id: String
        public var permissionGroups: [Cloudflare.IamPermissionGroup]
        public var resources: Cloudflare.IamResources

        public init(effect: Cloudflare.IamPolicyWithPermissionGroupsAndResources.Effect, id: String, permissionGroups: [Cloudflare.IamPermissionGroup], resources: Cloudflare.IamResources) {
            self.effect = effect
            self.id = id
            self.permissionGroups = permissionGroups
            self.resources = resources
        }
    }
}

extension Cloudflare.IamPolicyWithPermissionGroupsAndResources.Effect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamPolicyWithPermissionGroupsAndResources {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Har: Hashable, Sendable, JSON.Coded {
        public var log: Cloudflare.Har.Log

        public init(log: Cloudflare.Har.Log) {
            self.log = log
        }
    }
}

extension Cloudflare.Har.Log.Entries.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String
        public var size: Double
        public var compression: Int64?

        public init(mimeType: String, size: Double, compression: Int64? = nil) {
            self.mimeType = mimeType
            self.size = size
            self.compression = compression
        }
    }
}

extension Cloudflare.Har.Log.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        @Named("bodySize")
        public var bodySize: Double
        public var headers: [Cloudflare.Attributes]
        @Named("headersSize")
        public var headersSize: Double
        @Named("httpVersion")
        public var httpVersion: String
        public var method: String
        public var url: String

        public init(bodySize: Double, headers: [Cloudflare.Attributes], headersSize: Double, httpVersion: String, method: String, url: String) {
            self.bodySize = bodySize
            self.headers = headers
            self.headersSize = headersSize
            self.httpVersion = httpVersion
            self.method = method
            self.url = url
        }
    }
}

extension Cloudflare.Har.Log.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("_transferSize")
        public var transferSize: Double
        @Named("bodySize")
        public var bodySize: Double
        public var content: Cloudflare.Har.Log.Entries.Response.Content
        public var headers: [Cloudflare.Attributes]
        @Named("headersSize")
        public var headersSize: Double
        @Named("httpVersion")
        public var httpVersion: String
        @Named("redirectURL")
        public var redirectUrl: String
        public var status: Double
        @Named("statusText")
        public var statusText: String

        public init(
            transferSize: Double,
            bodySize: Double,
            content: Cloudflare.Har.Log.Entries.Response.Content,
            headers: [Cloudflare.Attributes],
            headersSize: Double,
            httpVersion: String,
            redirectUrl: String,
            status: Double,
            statusText: String
        ) {
            self.transferSize = transferSize
            self.bodySize = bodySize
            self.content = content
            self.headers = headers
            self.headersSize = headersSize
            self.httpVersion = httpVersion
            self.redirectUrl = redirectUrl
            self.status = status
            self.statusText = statusText
        }
    }
}

extension Cloudflare.Har.Log.Pages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageTimings: Hashable, Sendable, JSON.Coded {
        @Named("onContentLoad")
        public var onContentLoad: Double
        @Named("onLoad")
        public var onLoad: Double

        public init(onContentLoad: Double, onLoad: Double) {
            self.onContentLoad = onContentLoad
            self.onLoad = onLoad
        }
    }
}

extension Cloudflare.Har.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var name: String
        public var version: String

        public init(comment: String, name: String, version: String) {
            self.comment = comment
            self.name = name
            self.version = version
        }
    }
}

extension Cloudflare.Har.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        @Named("_initialPriority")
        public var initialPriority: String
        @Named("_initiator_type")
        public var initiatorType: String
        @Named("_priority")
        public var priority: String
        @Named("_requestId")
        public var requestId: String
        @Named("_requestTime")
        public var requestTime: Double
        @Named("_resourceType")
        public var resourceType: String
        public var cache: JSON
        public var connection: String
        public var pageref: String
        public var request: Cloudflare.Har.Log.Entries.Request
        public var response: Cloudflare.Har.Log.Entries.Response
        @Named("serverIPAddress")
        public var serverIpAddress: String
        @Named("startedDateTime")
        public var startedDateTime: String
        public var time: Double

        public init(
            initialPriority: String,
            initiatorType: String,
            priority: String,
            requestId: String,
            requestTime: Double,
            resourceType: String,
            cache: JSON,
            connection: String,
            pageref: String,
            request: Cloudflare.Har.Log.Entries.Request,
            response: Cloudflare.Har.Log.Entries.Response,
            serverIpAddress: String,
            startedDateTime: String,
            time: Double
        ) {
            self.initialPriority = initialPriority
            self.initiatorType = initiatorType
            self.priority = priority
            self.requestId = requestId
            self.requestTime = requestTime
            self.resourceType = resourceType
            self.cache = cache
            self.connection = connection
            self.pageref = pageref
            self.request = request
            self.response = response
            self.serverIpAddress = serverIpAddress
            self.startedDateTime = startedDateTime
            self.time = time
        }
    }
}

extension Cloudflare.Har.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("pageTimings")
        public var pageTimings: Cloudflare.Har.Log.Pages.PageTimings
        @Named("startedDateTime")
        public var startedDateTime: String
        public var title: String

        public init(id: String, pageTimings: Cloudflare.Har.Log.Pages.PageTimings, startedDateTime: String, title: String) {
            self.id = id
            self.pageTimings = pageTimings
            self.startedDateTime = startedDateTime
            self.title = title
        }
    }
}

extension Cloudflare.Har {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var creator: Cloudflare.Har.Log.Creator
        public var entries: [Cloudflare.Har.Log.Entries]
        public var pages: [Cloudflare.Har.Log.Pages]
        public var version: String

        public init(creator: Cloudflare.Har.Log.Creator, entries: [Cloudflare.Har.Log.Entries], pages: [Cloudflare.Har.Log.Pages], version: String) {
            self.creator = creator
            self.entries = entries
            self.pages = pages
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesAutomationsCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.IssuesAutomationsCreateReply.Result
        public let success: Cloudflare.IssuesAutomationsCreateReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.IssuesAutomationsCreateReply.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.IssuesAutomationsCreateReply.Result, success: Cloudflare.IssuesAutomationsCreateReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.IssuesAutomationsCreateReply.Success {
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

extension Cloudflare.IssuesAutomationsCreateReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var automation: Cloudflare.Automations

        public init(automation: Cloudflare.Automations) {
            self.automation = automation
        }
    }
}

extension Cloudflare.IssuesAutomationsCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesGroupsCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.IssuesGroupsCreateReply.Result
        public let success: Cloudflare.IssuesGroupsCreateReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.IssuesGroupsCreateReply.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.IssuesGroupsCreateReply.Result, success: Cloudflare.IssuesGroupsCreateReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.IssuesGroupsCreateReply.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "resolved": .resolved
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .resolved: "resolved"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IssuesGroupsCreateReply.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case resolved
        case ignored
        case other(String)
    }
}

extension Cloudflare.IssuesGroupsCreateReply.Success {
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

extension Cloudflare.IssuesGroupsCreateReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var created: Double
        @Named("firstObserved")
        public var firstObserved: Double
        public var id: String
        @Named("lastObserved")
        public var lastObserved: Double
        public var service: String
        public var status: Cloudflare.IssuesGroupsCreateReply.Result.Status
        @Named("statusUpdated")
        public var statusUpdated: Double
        public var title: String
        public var updated: Double
        public var fingerprint: String?
        public var members: [Cloudflare.Members2]?
        public var type: String?

        public init(
            count: Int64,
            created: Double,
            firstObserved: Double,
            id: String,
            lastObserved: Double,
            service: String,
            status: Cloudflare.IssuesGroupsCreateReply.Result.Status,
            statusUpdated: Double,
            title: String,
            updated: Double,
            fingerprint: String? = nil,
            members: [Cloudflare.Members2]? = nil,
            type: String? = nil
        ) {
            self.count = count
            self.created = created
            self.firstObserved = firstObserved
            self.id = id
            self.lastObserved = lastObserved
            self.service = service
            self.status = status
            self.statusUpdated = statusUpdated
            self.title = title
            self.updated = updated
            self.fingerprint = fingerprint
            self.members = members
            self.type = type
        }
    }
}

extension Cloudflare.IssuesGroupsCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta10: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]

        public init(dateRange: [Cloudflare.DateRange]) {
            self.dateRange = dateRange
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallRuleSingleIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallRuleSingleIdResponse.Result
        public let success: Cloudflare.FirewallRuleSingleIdResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallRuleSingleIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.FirewallRuleSingleIdResponse.Result,
            success: Cloudflare.FirewallRuleSingleIdResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallRuleSingleIdResponse.Success {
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

extension Cloudflare.FirewallRuleSingleIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare.FirewallRuleSingleIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsRecordBatchPatch: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: Cloudflare.DnsRecordsDnsRecordBatchPatch.Content?
        public var privateRouting: Bool?
        public var type: Cloudflare.DnsRecordsDnsRecordBatchPatch.TypeValue?
        public var priority: Int64?
        public var data: Cloudflare.DnsRecordsDnsRecordBatchPatch.Data?

        public init(
            id: String,
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: Cloudflare.DnsRecordsDnsRecordBatchPatch.Content? = nil,
            privateRouting: Bool? = nil,
            type: Cloudflare.DnsRecordsDnsRecordBatchPatch.TypeValue? = nil,
            priority: Int64? = nil,
            data: Cloudflare.DnsRecordsDnsRecordBatchPatch.Data? = nil
        ) {
            self.id = id
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.privateRouting = privateRouting
            self.type = type
            self.priority = priority
            self.data = data
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSettings(try Cloudflare.DnsRecordsSettings.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .flattenCname(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings.FlattenCname.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsSettings(let value): try Cloudflare.DnsRecordsSettings.coder.json(value)
                case .flattenCname(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings.FlattenCname.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlattenCname: Hashable, Sendable, JSON.Coded {
        public var ipv4Only: Bool?
        public var ipv6Only: Bool?
        public var flattenCname: Bool?

        public init(ipv4Only: Bool? = nil, ipv6Only: Bool? = nil, flattenCname: Bool? = nil) {
            self.ipv4Only = ipv4Only
            self.ipv6Only = ipv6Only
            self.flattenCname = flattenCname
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .hostname(try Coder::Coder.Text<Domain::Domain>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text5(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text6(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .hostname(let value): try Coder::Coder.Text<Domain::Domain>.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .text6(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "CNAME": .cname
            case "MX": .mx
            case "NS": .ns
            case "OPENPGPKEY": .openpgpkey
            case "PTR": .ptr
            case "TXT": .txt
            case "CAA": .caa
            case "CERT": .cert
            case "DNSKEY": .dnskey
            case "DS": .ds
            case "HTTPS": .https
            case "LOC": .loc
            case "NAPTR": .naptr
            case "SMIMEA": .smimea
            case "SRV": .srv
            case "SSHFP": .sshfp
            case "SVCB": .svcb
            case "TLSA": .tlsa
            case "URI": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .cname: "CNAME"
        case .mx: "MX"
        case .ns: "NS"
        case .openpgpkey: "OPENPGPKEY"
        case .ptr: "PTR"
        case .txt: "TXT"
        case .caa: "CAA"
        case .cert: "CERT"
        case .dnskey: "DNSKEY"
        case .ds: "DS"
        case .https: "HTTPS"
        case .loc: "LOC"
        case .naptr: "NAPTR"
        case .smimea: "SMIMEA"
        case .srv: "SRV"
        case .sshfp: "SSHFP"
        case .svcb: "SVCB"
        case .tlsa: "TLSA"
        case .uri: "URI"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.LatDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N": .n
            case "S": .s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .n: "N"
        case .s: "S"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.LongDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "E": .e
            case "W": .w
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e: "E"
        case .w: "W"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude {
    public enum LatDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case n
        case s
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude {
    public enum LongDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e
        case w
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tag(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Tag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .`protocol`(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.ProtocolValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .digest(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Digest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .data(try Cloudflare.Data.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .altitude(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .order(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Order.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .data2(try Cloudflare.Data2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .port(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Port.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .fingerprint(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Fingerprint.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object2(try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tag(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Tag.coder.json(value)
                case .object(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Object.coder.json(value)
                case .`protocol`(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.ProtocolValue.coder.json(value)
                case .digest(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Digest.coder.json(value)
                case .data(let value): try Cloudflare.Data.coder.json(value)
                case .altitude(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.coder.json(value)
                case .order(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Order.coder.json(value)
                case .data2(let value): try Cloudflare.Data2.coder.json(value)
                case .port(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Port.coder.json(value)
                case .fingerprint(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Fingerprint.coder.json(value)
                case .object2(let value): try Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var flags: Int64?
        public var tag: String?
        public var value: String?

        public init(flags: Int64? = nil, tag: String? = nil, value: String? = nil) {
            self.flags = flags
            self.tag = tag
            self.value = value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var certificate: String?
        public var keyTag: Int64?
        public var type: Int64?

        public init(algorithm: Int64? = nil, certificate: String? = nil, keyTag: Int64? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.certificate = certificate
            self.keyTag = keyTag
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolValue: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var flags: Int64?
        public var `protocol`: Int64?
        public var publicKey: String?

        public init(algorithm: Int64? = nil, flags: Int64? = nil, protocol: Int64? = nil, publicKey: String? = nil) {
            self.algorithm = algorithm
            self.flags = flags
            self.`protocol` = `protocol`
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Digest: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var digest: String?
        public var digestType: Int64?
        public var keyTag: Int64?

        public init(algorithm: Int64? = nil, digest: String? = nil, digestType: Int64? = nil, keyTag: Int64? = nil) {
            self.algorithm = algorithm
            self.digest = digest
            self.digestType = digestType
            self.keyTag = keyTag
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Altitude: Hashable, Sendable, JSON.Coded {
        public var altitude: Double?
        public var latDegrees: Int64?
        public var latDirection: Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.LatDirection?
        public var latMinutes: Int64?
        public var latSeconds: Double?
        public var longDegrees: Int64?
        public var longDirection: Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.LongDirection?
        public var longMinutes: Int64?
        public var longSeconds: Double?
        public var precisionHorz: Double?
        public var precisionVert: Double?
        public var size: Int64?

        public init(
            altitude: Double? = nil,
            latDegrees: Int64? = nil,
            latDirection: Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.LatDirection? = nil,
            latMinutes: Int64? = nil,
            latSeconds: Double? = nil,
            longDegrees: Int64? = nil,
            longDirection: Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude.LongDirection? = nil,
            longMinutes: Int64? = nil,
            longSeconds: Double? = nil,
            precisionHorz: Double? = nil,
            precisionVert: Double? = nil,
            size: Int64? = nil
        ) {
            self.altitude = altitude
            self.latDegrees = latDegrees
            self.latDirection = latDirection
            self.latMinutes = latMinutes
            self.latSeconds = latSeconds
            self.longDegrees = longDegrees
            self.longDirection = longDirection
            self.longMinutes = longMinutes
            self.longSeconds = longSeconds
            self.precisionHorz = precisionHorz
            self.precisionVert = precisionVert
            self.size = size
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var flags: String?
        public var order: Int64?
        public var preference: Int64?
        public var regex: String?
        public var replacement: String?
        public var service: String?

        public init(flags: String? = nil, order: Int64? = nil, preference: Int64? = nil, regex: String? = nil, replacement: String? = nil, service: String? = nil) {
            self.flags = flags
            self.order = order
            self.preference = preference
            self.regex = regex
            self.replacement = replacement
            self.service = service
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Port: Hashable, Sendable, JSON.Coded {
        public var port: Int64?
        public var priority: Int64?
        public var target: Coder::Coder.Text<Domain::Domain>?
        public var weight: Int64?

        public init(port: Int64? = nil, priority: Int64? = nil, target: Coder::Coder.Text<Domain::Domain>? = nil, weight: Int64? = nil) {
            self.port = port
            self.priority = priority
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fingerprint: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var fingerprint: String?
        public var type: Int64?

        public init(algorithm: Int64? = nil, fingerprint: String? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.fingerprint = fingerprint
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var weight: Int64?

        public init(target: String? = nil, weight: Int64? = nil) {
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsSettings(Cloudflare.DnsRecordsSettings)
        indirect case flattenCname(Cloudflare.DnsRecordsDnsRecordBatchPatch.Settings.FlattenCname)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case text(String)
        indirect case hostname(Coder::Coder.Text<Domain::Domain>)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        indirect case text6(String)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case cname
        case mx
        case ns
        case openpgpkey
        case ptr
        case txt
        case caa
        case cert
        case dnskey
        case ds
        case https
        case loc
        case naptr
        case smimea
        case srv
        case sshfp
        case svcb
        case tlsa
        case uri
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPatch {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case tag(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Tag)
        indirect case object(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Object)
        indirect case `protocol`(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.ProtocolValue)
        indirect case digest(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Digest)
        indirect case data(Cloudflare.Data)
        indirect case altitude(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Altitude)
        indirect case order(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Order)
        indirect case data2(Cloudflare.Data2)
        indirect case port(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Port)
        indirect case fingerprint(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Fingerprint)
        indirect case object2(Cloudflare.DnsRecordsDnsRecordBatchPatch.Data.Object2)
        case other(JSON)
    }
}
