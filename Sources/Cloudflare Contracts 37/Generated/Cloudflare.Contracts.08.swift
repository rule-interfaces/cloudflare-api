public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsAnalytics: DnsAnalytics.Interface, Sendable {
        public protocol Interface {
            var report: CloudflareContracts37.Zones.DnsAnalytics.Report { get }
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.DnsRecords.Batch.Request.CreateQuery,
                _ request: CloudflareContracts37.Zones.DnsRecords.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseBatch
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Batch: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "dns_records/batch"
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Batch.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts37.Zones.DnsRecords.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseBatch.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseBatch.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Batch {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsRecords.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var includeShadowMetadata: Bool?

        public init(includeShadowMetadata: Bool? = nil) {
            self.includeShadowMetadata = includeShadowMetadata
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.DnsRecordsDnsRecordBatchDelete]?
        public var patches: [Cloudflare.DnsRecordsDnsRecordBatchPatch]?
        public var posts: [Cloudflare.DnsRecordsDnsRecordBatchPost]?
        public var puts: [Cloudflare.DnsRecordsDnsRecordBatchPut]?

        public init(
            deletes: [Cloudflare.DnsRecordsDnsRecordBatchDelete]? = nil,
            patches: [Cloudflare.DnsRecordsDnsRecordBatchPatch]? = nil,
            posts: [Cloudflare.DnsRecordsDnsRecordBatchPost]? = nil,
            puts: [Cloudflare.DnsRecordsDnsRecordBatchPut]? = nil
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Export: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_records/export"
        HTTP.Query.form(CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Export {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsRecords.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeGeneratedRecords: Bool?
        public var name: String?
        @Named("name.exact")
        public var nameExact: String?
        @Named("name.contains")
        public var nameContains: String?
        @Named("name.startswith")
        public var nameStartswith: String?
        @Named("name.endswith")
        public var nameEndswith: String?
        public var type: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TypeValue?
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
        public var match: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.Match?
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
        public var tagMatch: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TagMatch?
        public var includeShadowMetadata: Bool?
        public var shadowedByName: String?
        public var shadowingName: String?

        public init(
            includeGeneratedRecords: Bool? = nil,
            name: String? = nil,
            nameExact: String? = nil,
            nameContains: String? = nil,
            nameStartswith: String? = nil,
            nameEndswith: String? = nil,
            type: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TypeValue? = nil,
            content: String? = nil,
            contentExact: String? = nil,
            contentContains: String? = nil,
            contentStartswith: String? = nil,
            contentEndswith: String? = nil,
            proxied: Bool? = nil,
            match: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.Match? = nil,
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
            tagMatch: CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TagMatch? = nil,
            includeShadowMetadata: Bool? = nil,
            shadowedByName: String? = nil,
            shadowingName: String? = nil
        ) {
            self.includeGeneratedRecords = includeGeneratedRecords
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
            self.includeShadowMetadata = includeShadowMetadata
            self.shadowedByName = shadowedByName
            self.shadowingName = shadowingName
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery.TagMatch {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery {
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

extension CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Export.Request.GetQuery {
    public enum TagMatch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts37.Zones.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.DnsRecords.Import.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseImportScan
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Import: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "dns_records/import"
        HTTP.Body.multipart(CloudflareContracts37.Zones.DnsRecords.Import.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseImportScan.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseImportScan.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Import {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsRecords.Import.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var proxied: String?

        public init(file: HTTP.Body.Multipart.File, proxied: String? = nil) {
            self.file = file
            self.proxied = proxied
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Import.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, proxied: values.proxied)
    }

    public var values: Values { .init(proxied: proxied) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Import.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var proxied: String?

        public init(proxied: String? = nil) {
            self.proxied = proxied
        }
    }
}
