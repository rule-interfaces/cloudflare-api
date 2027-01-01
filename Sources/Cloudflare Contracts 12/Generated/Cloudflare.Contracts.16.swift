public import Cloudflare_Namespace
public import Cloudflare_Types
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Websearch: Websearch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.Websearch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Websearch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/websearch"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.self)
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Websearch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var options: CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.Options
        public var query: String
        @Named("byokAlias")
        public var byokAlias: String?
        public var limit: Int64?
        public var provider: String?

        public init(options: CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.Options, query: String, byokAlias: String? = nil, limit: Int64? = nil, provider: String? = nil) {
            self.options = options
            self.query = query
            self.byokAlias = byokAlias
            self.limit = limit
            self.provider = provider
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Websearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create.Items]
        public var metadata: CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create.Metadata

        public init(items: [CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create.Items], metadata: CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create.Metadata) {
            self.items = items
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gateway: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var gateway: CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.Options.Gateway

        public init(gateway: CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.Options.Gateway) {
            self.gateway = gateway
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        @Named("faviconUrl")
        public var faviconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("imageUrl")
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("lastModifiedDate")
        public var lastModifiedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            title: String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String? = nil,
            faviconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            lastModifiedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.title = title
            self.url = url
            self.description = description
            self.faviconUrl = faviconUrl
            self.imageUrl = imageUrl
            self.lastModifiedDate = lastModifiedDate
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("latencyMs")
        public var latencyMs: Double
        public var query: String
        @Named("requestId")
        public var requestId: String

        public init(latencyMs: Double, query: String, requestId: String) {
            self.latencyMs = latencyMs
            self.query = query
            self.requestId = requestId
        }
    }
}

extension CloudflareContracts12.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var authors: CloudflareContracts12.Accounts.Ai.Authors { get }
            var finetunes: CloudflareContracts12.Accounts.Ai.Finetunes { get }
            var models: CloudflareContracts12.Accounts.Ai.Models { get }
            var run: CloudflareContracts12.Accounts.Ai.Run { get }
            var tasks: CloudflareContracts12.Accounts.Ai.Tasks { get }
            var tomarkdown: CloudflareContracts12.Accounts.Ai.Tomarkdown { get }
            var v1: CloudflareContracts12.Accounts.Ai.V1 { get }
            var websearch: CloudflareContracts12.Accounts.Ai.Websearch { get }
        }
    }
}

extension CloudflareContracts12.Accounts.Ai: HTTP.Interface {}
