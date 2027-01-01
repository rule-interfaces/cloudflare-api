public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_4
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsRecords: DnsRecords.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts37.Zones.DnsRecords.Batch { get }
            var export: CloudflareContracts37.Zones.DnsRecords.Export { get }
            var `import`: CloudflareContracts37.Zones.DnsRecords.Import { get }
            var scan: CloudflareContracts37.Zones.DnsRecords.Scan { get }
            var usage: CloudflareContracts37.Zones.DnsRecords.Usage { get }
            func list(zoneId: String, _ query: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseList
            func create(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.DnsRecords.Request.CreateQuery,
                _ request: Cloudflare.DnsRecordsDnsRecordPost
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle
            func get(zoneId: String, dnsRecordId: String, _ query: CloudflareContracts37.Zones.DnsRecords.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle
            func replace(
                zoneId: String,
                dnsRecordId: String,
                _ query: CloudflareContracts37.Zones.DnsRecords.Request.ReplaceQuery,
                _ request: Cloudflare.DnsRecordsDnsRecordPost
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle
            func update(
                zoneId: String,
                dnsRecordId: String,
                _ query: CloudflareContracts37.Zones.DnsRecords.Request.UpdateQuery,
                _ request: Cloudflare.DnsRecordsDnsRecordPatch
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle
            func delete(zoneId: String, dnsRecordId: String) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.DnsRecords.Reply.Delete
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_records"
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "dns_records"
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Request.CreateQuery.self)
        HTTP.Body.json(Cloudflare.DnsRecordsDnsRecordPost.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/dns_records/export", "client/v4/zones/{}/dns_records/usage")
        "client/v4/zones"
        \.zoneId
        "dns_records"
        \.dnsRecordId
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "dns_records"
        \.dnsRecordId
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Request.ReplaceQuery.self)
        HTTP.Body.json(Cloudflare.DnsRecordsDnsRecordPost.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "dns_records"
        \.dnsRecordId
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Request.UpdateQuery.self)
        HTTP.Body.json(Cloudflare.DnsRecordsDnsRecordPatch.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "dns_records"
        \.dnsRecordId
    }
}

extension CloudflareContracts37.Zones.DnsRecords {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        @Named("name.exact")
        public var nameExact: String?
        @Named("name.contains")
        public var nameContains: String?
        @Named("name.startswith")
        public var nameStartswith: String?
        @Named("name.endswith")
        public var nameEndswith: String?
        public var type: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TypeValue?
        public var content: String?
        @Named("content.exact")
        public var contentExact: String?
        @Named("content.contains")
        public var contentContains: String?
        @Named("content.startswith")
        public var contentStartswith: String?
        @Named("content.endswith")
        public var contentEndswith: String?
        public var proxied: Bool?
        public var match: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Match?
        public var comment: String?
        @Named("comment.present")
        public var commentPresent: String?
        @Named("comment.absent")
        public var commentAbsent: String?
        @Named("comment.exact")
        public var commentExact: String?
        @Named("comment.contains")
        public var commentContains: String?
        @Named("comment.startswith")
        public var commentStartswith: String?
        @Named("comment.endswith")
        public var commentEndswith: String?
        public var tag: String?
        @Named("tag.present")
        public var tagPresent: String?
        @Named("tag.absent")
        public var tagAbsent: String?
        @Named("tag.exact")
        public var tagExact: String?
        @Named("tag.contains")
        public var tagContains: String?
        @Named("tag.startswith")
        public var tagStartswith: String?
        @Named("tag.endswith")
        public var tagEndswith: String?
        public var search: String?
        public var tagMatch: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TagMatch?
        public var cursor: String?
        public var prevCursor: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Order?
        public var direction: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Direction?
        public var includeShadowMetadata: Bool?
        public var shadowedByName: String?
        public var shadowingName: String?

        @inline(never)
        public init(
            name: String? = nil,
            nameExact: String? = nil,
            nameContains: String? = nil,
            nameStartswith: String? = nil,
            nameEndswith: String? = nil,
            type: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TypeValue? = nil,
            content: String? = nil,
            contentExact: String? = nil,
            contentContains: String? = nil,
            contentStartswith: String? = nil,
            contentEndswith: String? = nil,
            proxied: Bool? = nil,
            match: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Match? = nil,
            comment: String? = nil,
            commentPresent: String? = nil,
            commentAbsent: String? = nil,
            commentExact: String? = nil,
            commentContains: String? = nil,
            commentStartswith: String? = nil,
            commentEndswith: String? = nil,
            tag: String? = nil,
            tagPresent: String? = nil,
            tagAbsent: String? = nil,
            tagExact: String? = nil,
            tagContains: String? = nil,
            tagStartswith: String? = nil,
            tagEndswith: String? = nil,
            search: String? = nil,
            tagMatch: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TagMatch? = nil,
            cursor: String? = nil,
            prevCursor: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Direction? = nil,
            includeShadowMetadata: Bool? = nil,
            shadowedByName: String? = nil,
            shadowingName: String? = nil
        ) {
            self.name = name
            self.nameExact = nameExact
            self.nameContains = nameContains
            self.nameStartswith = nameStartswith
            self.nameEndswith = nameEndswith
            self.type = type
            self.content = content
            self.contentExact = contentExact
            self.contentContains = contentContains
            self.contentStartswith = contentStartswith
            self.contentEndswith = contentEndswith
            self.proxied = proxied
            self.match = match
            self.comment = comment
            self.commentPresent = commentPresent
            self.commentAbsent = commentAbsent
            self.commentExact = commentExact
            self.commentContains = commentContains
            self.commentStartswith = commentStartswith
            self.commentEndswith = commentEndswith
            self.tag = tag
            self.tagPresent = tagPresent
            self.tagAbsent = tagAbsent
            self.tagExact = tagExact
            self.tagContains = tagContains
            self.tagStartswith = tagStartswith
            self.tagEndswith = tagEndswith
            self.search = search
            self.tagMatch = tagMatch
            self.cursor = cursor
            self.prevCursor = prevCursor
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.includeShadowMetadata = includeShadowMetadata
            self.shadowedByName = shadowedByName
            self.shadowingName = shadowingName
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var includeShadowMetadata: Bool?

        public init(includeShadowMetadata: Bool? = nil) {
            self.includeShadowMetadata = includeShadowMetadata
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeShadowMetadata: Bool?

        public init(includeShadowMetadata: Bool? = nil) {
            self.includeShadowMetadata = includeShadowMetadata
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var includeShadowMetadata: Bool?

        public init(includeShadowMetadata: Bool? = nil) {
            self.includeShadowMetadata = includeShadowMetadata
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var includeShadowMetadata: Bool?

        public init(includeShadowMetadata: Bool? = nil) {
            self.includeShadowMetadata = includeShadowMetadata
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords {
    public enum Reply {}
}

extension CloudflareContracts37.Zones.DnsRecords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result53?

        public init(result: Cloudflare.Result53? = nil) {
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.TagMatch {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case aaaa = "AAAA"
        case caa = "CAA"
        case cert = "CERT"
        case cname = "CNAME"
        case dnskey = "DNSKEY"
        case ds = "DS"
        case https = "HTTPS"
        case loc = "LOC"
        case mx = "MX"
        case naptr = "NAPTR"
        case ns = "NS"
        case openpgpkey = "OPENPGPKEY"
        case ptr = "PTR"
        case smimea = "SMIMEA"
        case srv = "SRV"
        case sshfp = "SSHFP"
        case svcb = "SVCB"
        case tlsa = "TLSA"
        case txt = "TXT"
        case uri = "URI"
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery {
    public enum TagMatch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case type
        case name
        case content
        case ttl
        case proxied
        case createdOn = "created_on"
        case modifiedOn = "modified_on"
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
