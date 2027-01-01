public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts24.Accounts.Pcaps.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Validate: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pcaps/ownership/validate"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Validate {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: String
        public var ownershipChallenge: String

        public init(destinationConf: String, ownershipChallenge: String) {
            self.destinationConf = destinationConf
            self.ownershipChallenge = ownershipChallenge
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ownership: Ownership.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts24.Accounts.Pcaps.Ownership.Validate { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pcaps.Ownership.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse
            func delete(accountId: String, ownershipId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pcaps/ownership"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pcaps/ownership"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pcaps.Ownership.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pcaps/ownership"
        \.ownershipId
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pcaps.Ownership.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: String

        public init(destinationConf: String) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, pcapId: String) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Download: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pcaps.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pcaps"
        \.pcapId
        "download"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.tcpdump.pcap"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.tcpdump.pcap"), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts24.Accounts.Pcaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, pcapId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Stop: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pcaps.Stop.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "pcaps"
        \.pcapId
        "stop"
    }
}

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pcaps: Pcaps.Interface, Sendable {
        public protocol Interface {
            var ownership: CloudflareContracts24.Accounts.Pcaps.Ownership { get }
            var download: CloudflareContracts24.Accounts.Pcaps.Download { get }
            var stop: CloudflareContracts24.Accounts.Pcaps.Stop { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse
            func create(accountId: String, _ request: Cloudflare.MagicVisibilityPcapsPcapsRequestPcap) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsSingleResponse
            func get(accountId: String, pcapId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsSingleResponse
        }
    }
}

extension CloudflareContracts24.Accounts.Pcaps: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pcaps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pcaps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pcaps"
        HTTP.Body.json(Cloudflare.MagicVisibilityPcapsPcapsRequestPcap.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pcaps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/pcaps/ownership")
        "client/v4/accounts"
        \.accountId
        "pcaps"
        \.pcapId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityPcapsPcapsSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.Create
            func get(accountId: String, pipelineId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply
            func delete(accountId: String, pipelineId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply
            func updateTables(accountId: String, pipelineId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/pipelines"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/pipelines"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/pipelines"
        \.pipelineId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/pipelines"
        \.pipelineId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.UpdateTables: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pipelines/v1/pipelines"
        \.pipelineId
        "update_tables"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var name: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, name: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.name = name
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sql: String

        public init(name: String, sql: String) {
            self.name = name
            self.sql = sql
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result40]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [Cloudflare.Result40], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result40
        public var success: Bool

        public init(result: Cloudflare.Result40, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}
