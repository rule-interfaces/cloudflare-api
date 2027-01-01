import Cloudflare_Contracts_2
public import Cloudflare_Contracts_3
public import Cloudflare_Contracts_4
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne.Scans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create
            func update(
                accountId: String,
                configId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update
            func delete(accountId: String, configId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Delete
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/scans/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/scans/config"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/scans/config"
        \.configId
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/scans/config"
        \.configId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ips: [String]
        public var frequency: Int64?
        public var ports: [String]?

        public init(ips: [String], frequency: Int64? = nil, ports: [String]? = nil) {
            self.ips = ips
            self.frequency = frequency
            self.ports = ports
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var frequency: Int64?
        public var ips: [String]?
        public var ports: [String]?

        public init(frequency: Int64? = nil, ips: [String]? = nil, ports: [String]? = nil) {
            self.frequency = frequency
            self.ips = ips
            self.ports = ports
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List.Success
        public var result: [Cloudflare.CloudforceOnePortScanApiScanConfig]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CloudforceOnePortScanApiScanConfig]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List.Success,
            result: [Cloudflare.CloudforceOnePortScanApiScanConfig]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create.Success
        public var result: Cloudflare.CloudforceOnePortScanApiScanConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOnePortScanApiScanConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create.Success,
            result: Cloudflare.CloudforceOnePortScanApiScanConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update.Success
        public var result: Cloudflare.CloudforceOnePortScanApiScanConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOnePortScanApiScanConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update.Success,
            result: Cloudflare.CloudforceOnePortScanApiScanConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var messages: [String]
        public var result: JSON
        public var success: Bool

        public init(errors: [String], messages: [String], result: JSON, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, configId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetGetBannersReply
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Results: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans.Results.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/scans/results"
        \.configId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetGetBannersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetGetBannersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scans: Scans.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts47.Accounts.CloudforceOne.Scans.Config { get }
            var results: CloudflareContracts47.Accounts.CloudforceOne.Scans.Results { get }
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Scans: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var brandProtection: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection { get }
            var collections: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections { get }
            var credentialMonitor: CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor { get }
            var events: CloudflareContracts4.Accounts.CloudforceOne.V2.Events { get }
            var priorityIntelligence: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence { get }
            var requests: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests { get }
            var search: CloudflareContracts4.Accounts.CloudforceOne.V2.Search { get }
            var threatSignals: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals { get }
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias BrandProtection = CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias Collections = CloudflareContracts3.Accounts.CloudforceOne.V2.Collections
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias CredentialMonitor = CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias Events = CloudflareContracts4.Accounts.CloudforceOne.V2.Events
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias PriorityIntelligence = CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias Requests = CloudflareContracts4.Accounts.CloudforceOne.V2.Requests
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias Search = CloudflareContracts4.Accounts.CloudforceOne.V2.Search
}

extension CloudflareContracts47.Accounts.CloudforceOne.V2 {
    public typealias ThreatSignals = CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals
}

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudforceOne: CloudforceOne.Interface, Sendable {
        public protocol Interface {
            var banner: CloudflareContracts47.Accounts.CloudforceOne.Banner { get }
            var binary: CloudflareContracts47.Accounts.CloudforceOne.Binary { get }
            var events: CloudflareContracts47.Accounts.CloudforceOne.Events { get }
            var requests: CloudflareContracts47.Accounts.CloudforceOne.Requests { get }
            var rules: CloudflareContracts47.Accounts.CloudforceOne.Rules { get }
            var scans: CloudflareContracts47.Accounts.CloudforceOne.Scans { get }
            var v2: CloudflareContracts47.Accounts.CloudforceOne.V2 { get }
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne: HTTP.Interface {}
