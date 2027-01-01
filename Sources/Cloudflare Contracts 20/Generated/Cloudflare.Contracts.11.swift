public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateDatabaseSignature: CreateDatabaseSignature.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "hyperdrive/integrationsOperations/planetScale/createDatabaseSignature"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(
            HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create.coder),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature {
    public enum Reply {}
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create.Success
        public var result: Cloudflare.HyperdriveHyperdriveDatabaseSignatureResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveDatabaseSignatureResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create.Success,
            result: Cloudflare.HyperdriveHyperdriveDatabaseSignatureResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PlanetScale: PlanetScale.Interface, Sendable {
        public protocol Interface {
            var createDatabaseSignature: CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature { get }
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Hyperdrive {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntegrationsOperations: IntegrationsOperations.Interface, Sendable {
        public protocol Interface {
            var planetScale: CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale { get }
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bind: Bind.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "hyperdrive/mtls/bind"
        HTTP.Body.json(CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var mtlsCertificateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(enabled: Bool, mtlsCertificateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.enabled = enabled
            self.mtlsCertificateId = mtlsCertificateId
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind {
    public enum Reply {}
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create.Success
        public var result: Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create.Success,
            result: Cloudflare.HyperdriveHyperdriveMtlsCertificateBindingResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mtls: Mtls.Interface, Sendable {
        public protocol Interface {
            var bind: CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind { get }
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Mtls: HTTP.Interface {}

extension CloudflareContracts20.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hyperdrive: Hyperdrive.Interface, Sendable {
        public protocol Interface {
            var configs: CloudflareContracts20.Accounts.Hyperdrive.Configs { get }
            var integrationsOperations: CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations { get }
            var mtls: CloudflareContracts20.Accounts.Hyperdrive.Mtls { get }
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive: HTTP.Interface {}
