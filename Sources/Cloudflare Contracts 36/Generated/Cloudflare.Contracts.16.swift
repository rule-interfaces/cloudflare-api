public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts36.Zones.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.Variants.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.Cache.Variants.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.Variants.Reply.Update
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.Variants.Reply.Delete
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.Variants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cache/variants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.Variants.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "cache/variants"
        HTTP.Body.json(CloudflareContracts36.Zones.Cache.Variants.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.Variants.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "cache/variants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.Variants {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Cache.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.CacheSettingsVariantsValue

        public init(value: Cloudflare.CacheSettingsVariantsValue) {
            self.value = value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Success
        public var result: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Success,
            result: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Success
        public var result: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Success,
            result: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Success
        public var result: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Success,
            result: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result.Id
        public var value: Cloudflare.CacheSettingsVariantsValue
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: Cloudflare.CacheSettingsVariantsValue, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .variants
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Cache.Variants.Reply.Get.Result.Id,
            value: Cloudflare.CacheSettingsVariantsValue,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result.Id
        public var value: Cloudflare.CacheSettingsVariantsValue
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: Cloudflare.CacheSettingsVariantsValue, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .variants
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Cache.Variants.Reply.Update.Result.Id,
            value: Cloudflare.CacheSettingsVariantsValue,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Success {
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

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.Variants.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .variants
        }

        private init(editable: Bool, id: CloudflareContracts36.Zones.Cache.Variants.Reply.Delete.Result.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var cacheReserve: CloudflareContracts36.Zones.Cache.CacheReserve { get }
            var cacheReserveClear: CloudflareContracts36.Zones.Cache.CacheReserveClear { get }
            var originCloudRegions: CloudflareContracts36.Zones.Cache.OriginCloudRegions { get }
            var originPostQuantumEncryption: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption { get }
            var regionalTieredCache: CloudflareContracts36.Zones.Cache.RegionalTieredCache { get }
            var tieredCacheSmartTopologyEnable: CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable { get }
            var variants: CloudflareContracts36.Zones.Cache.Variants { get }
        }
    }
}

extension CloudflareContracts36.Zones.Cache: HTTP.Interface {}

extension CloudflareContracts36.Zones.CertificateAuthorities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostnameAssociations: HostnameAssociations.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse
            func replace(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse
        }
    }
}

extension CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations: HTTP.Interface {}

extension CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "certificate_authorities/hostname_associations"
        HTTP.Query.form(CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "certificate_authorities/hostname_associations"
        HTTP.Body.json(CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations {
    public enum Request {}
}

extension CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mtlsCertificateId: String?

        public init(mtlsCertificateId: String? = nil) {
            self.mtlsCertificateId = mtlsCertificateId
        }
    }
}

extension CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hostnames: [String]?
        public var mtlsCertificateId: String?

        public init(hostnames: [String]? = nil, mtlsCertificateId: String? = nil) {
            self.hostnames = hostnames
            self.mtlsCertificateId = mtlsCertificateId
        }
    }
}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CertificateAuthorities: CertificateAuthorities.Interface, Sendable {
        public protocol Interface {
            var hostnameAssociations: CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations { get }
        }
    }
}

extension CloudflareContracts36.Zones.CertificateAuthorities: HTTP.Interface {}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientCertificates: ClientCertificates.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ClientCertificates.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle
            func get(zoneId: String, clientCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle
            func update(
                zoneId: String,
                clientCertificateId: String,
                _ request: CloudflareContracts36.Zones.ClientCertificates.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle
            func delete(zoneId: String, clientCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle
        }
    }
}

extension CloudflareContracts36.Zones.ClientCertificates: HTTP.Interface {}

extension CloudflareContracts36.Zones.ClientCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "client_certificates"
        HTTP.Query.form(CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "client_certificates"
        HTTP.Body.json(CloudflareContracts36.Zones.ClientCertificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "client_certificates"
        \.clientCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "client_certificates"
        \.clientCertificateId
        HTTP.Body.json(CloudflareContracts36.Zones.ClientCertificates.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "client_certificates"
        \.clientCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ClientCertificates {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ClientCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery.Status?
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(status: CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery.Status? = nil, page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.status = status
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var csr: String
        public var validityDays: Int64

        public init(csr: String, validityDays: Int64) {
            self.csr = csr
            self.validityDays = validityDays
        }
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var reactivate: Bool?

        public init(reactivate: Bool? = nil) {
            self.reactivate = reactivate
        }
    }
}

extension CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ClientCertificates.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case active
        case pendingReactivation = "pending_reactivation"
        case pendingRevocation = "pending_revocation"
        case revoked
    }
}
