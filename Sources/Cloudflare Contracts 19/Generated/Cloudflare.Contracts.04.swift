public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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

extension CloudflareContracts19.Accounts.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseAccountUsage
        }
    }
}

extension CloudflareContracts19.Accounts.DnsRecords.Usage: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsRecords.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_records/usage"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseAccountUsage.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseAccountUsage.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsRecords: DnsRecords.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts19.Accounts.DnsRecords.Usage { get }
        }
    }
}

extension CloudflareContracts19.Accounts.DnsRecords: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NameserverSets: NameserverSets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseSingle
            func get(accountId: String, nameserverSetId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseSingle
            func update(
                accountId: String,
                nameserverSetId: String,
                _ request: CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseSingle
            func delete(accountId: String, nameserverSetId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetDeleteResponse
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_settings/nameserver_sets"
        HTTP.Query.form(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsNameserverSetResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsNameserverSetResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dns_settings/nameserver_sets"
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsNameserverSetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsNameserverSetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_settings/nameserver_sets"
        \.nameserverSetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsNameserverSetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsNameserverSetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dns_settings/nameserver_sets"
        \.nameserverSetId
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsNameserverSetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsNameserverSetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dns_settings/nameserver_sets"
        \.nameserverSetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsNameserverSetDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsNameserverSetDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var nameservers: [Cloudflare.DnsSettingsNameserverSetCreateMember]
        public var advanced: Bool?
        public var ipSet: Int64?

        public init(name: String, nameservers: [Cloudflare.DnsSettingsNameserverSetCreateMember], advanced: Bool? = nil, ipSet: Int64? = nil) {
            self.name = name
            self.nameservers = nameservers
            self.advanced = advanced
            self.ipSet = ipSet
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseCollection
            func create(accountId: String, _ request: CloudflareContracts19.Accounts.DnsSettings.Views.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseSingle
            func get(accountId: String, viewId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseSingle
            func update(
                accountId: String,
                viewId: String,
                _ request: CloudflareContracts19.Accounts.DnsSettings.Views.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseSingle
            func delete(accountId: String, viewId: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsSettings.Views.Reply.Delete
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsSettings.Views.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_settings/views"
        HTTP.Query.form(CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsViewResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsViewResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dns_settings/views"
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsSettings.Views.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsViewResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsViewResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_settings/views"
        \.viewId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsViewResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsViewResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "dns_settings/views"
        \.viewId
        HTTP.Body.json(CloudflareContracts19.Accounts.DnsSettings.Views.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsSettingsDnsViewResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsSettingsDnsViewResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "dns_settings/views"
        \.viewId
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request {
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
        public var zoneId: String?
        public var zoneName: String?
        public var match: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Match?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Order?
        public var direction: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Direction?

        public init(
            name: String? = nil,
            nameExact: String? = nil,
            nameContains: String? = nil,
            nameStartswith: String? = nil,
            nameEndswith: String? = nil,
            zoneId: String? = nil,
            zoneName: String? = nil,
            match: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Match? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Direction? = nil
        ) {
            self.name = name
            self.nameExact = nameExact
            self.nameContains = nameContains
            self.nameStartswith = nameStartswith
            self.nameEndswith = nameEndswith
            self.zoneId = zoneId
            self.zoneName = zoneName
            self.match = match
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var zones: [String]
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, zones: [String], createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.zones = zones
            self.createdTime = createdTime
            self.modifiedTime = modifiedTime
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var zones: [String]?

        public init(createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, name: String? = nil, zones: [String]? = nil) {
            self.createdTime = createdTime
            self.modifiedTime = modifiedTime
            self.name = name
            self.zones = zones
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result36?

        public init(result: Cloudflare.Result36? = nil) {
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdOn = "created_on"
        case modifiedOn = "modified_on"
    }
}

extension CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
