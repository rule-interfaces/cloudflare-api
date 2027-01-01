public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_6
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    public enum AccessAppRequest: Hashable, Sendable, JSON.Coded {
        indirect case endUserApplication(Cloudflare.AccessAppRequest.EndUserApplication)
        indirect case selfHostedApplication(Cloudflare.AccessAppRequest.SelfHostedApplication)
        indirect case saaSApplication(Cloudflare.AccessAppRequest.SaaSApplication)
        indirect case browserSshApplication(Cloudflare.AccessAppRequest.BrowserSshApplication)
        indirect case browserVncApplication(Cloudflare.AccessAppRequest.BrowserVncApplication)
        indirect case appLauncherApplication(Cloudflare.AccessAppRequest.AppLauncherApplication)
        indirect case deviceEnrollmentPermissionsApplication(Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication)
        indirect case browserIsolationPermissionsApplication(Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication)
        indirect case gatewayIdentityProxyEndpointApplication(Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication)
        indirect case bookmarkApplication(Cloudflare.AccessAppRequest.BookmarkApplication)
        indirect case infrastructureApplication(Cloudflare.AccessAppRequest.InfrastructureApplication)
        indirect case browserRdpApplication(Cloudflare.AccessAppRequest.BrowserRdpApplication)
        indirect case mcpServerApplication(Cloudflare.AccessAppRequest.McpServerApplication)
        indirect case mcpServerPortalApplication(Cloudflare.AccessAppRequest.McpServerPortalApplication)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.EndUserApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") { return .accessEndUserWorkerDestination(try Cloudflare.AccessEndUserWorkerDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .accessEndUserPreviewWorkerDestination(try Cloudflare.AccessEndUserPreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") { return .accessEndUserAllWorkersDestination(try Cloudflare.AccessEndUserAllWorkersDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .accessEndUserAllPreviewWorkersDestination(try Cloudflare.AccessEndUserAllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["uri"]) { return .accessEndUserPublicDestination(try Cloudflare.AccessEndUserPublicDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessEndUserPublicDestination(let value): try Cloudflare.AccessEndUserPublicDestination.coder.json(value)
                case .accessEndUserWorkerDestination(let value): try Cloudflare.AccessEndUserWorkerDestination.coder.json(value)
                case .accessEndUserPreviewWorkerDestination(let value): try Cloudflare.AccessEndUserPreviewWorkerDestination.coder.json(value)
                case .accessEndUserAllWorkersDestination(let value): try Cloudflare.AccessEndUserAllWorkersDestination.coder.json(value)
                case .accessEndUserAllPreviewWorkersDestination(let value): try Cloudflare.AccessEndUserAllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.EndUserApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.EndUserApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case accessEndUserPublicDestination(Cloudflare.AccessEndUserPublicDestination)
        indirect case accessEndUserWorkerDestination(Cloudflare.AccessEndUserWorkerDestination)
        indirect case accessEndUserPreviewWorkerDestination(Cloudflare.AccessEndUserPreviewWorkerDestination)
        indirect case accessEndUserAllWorkersDestination(Cloudflare.AccessEndUserAllWorkersDestination)
        indirect case accessEndUserAllPreviewWorkersDestination(Cloudflare.AccessEndUserAllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.EndUserApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination.L4Protocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination.L4Protocol? = nil,
            portRange: String? = nil,
            type: String? = nil,
            vnetId: String? = nil
        ) {
            self.cidr = cidr
            self.hostname = hostname
            self.l4Protocol = l4Protocol
            self.portRange = portRange
            self.type = type
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViaMcpServerPortalDestination: Hashable, Sendable, JSON.Coded {
        public var mcpServerId: String?
        public var type: String?

        public init(mcpServerId: String? = nil, type: String? = nil) {
            self.mcpServerId = mcpServerId
            self.type = type
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SelfHostedApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.SelfHostedApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.SaasApp {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .accessSamlSaasApp(try Cloudflare.AccessSamlSaasApp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .accessOidcSaasApp(try Cloudflare.AccessOidcSaasApp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessSamlSaasApp(let value): try Cloudflare.AccessSamlSaasApp.coder.json(value)
                case .accessOidcSaasApp(let value): try Cloudflare.AccessOidcSaasApp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication {
    public enum SaasApp: Hashable, Sendable, JSON.Coded {
        indirect case accessSamlSaasApp(Cloudflare.AccessSamlSaasApp)
        indirect case accessOidcSaasApp(Cloudflare.AccessOidcSaasApp)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.SaaSApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.SaaSApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination.L4Protocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination.L4Protocol? = nil,
            portRange: String? = nil,
            type: String? = nil,
            vnetId: String? = nil
        ) {
            self.cidr = cidr
            self.hostname = hostname
            self.l4Protocol = l4Protocol
            self.portRange = portRange
            self.type = type
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViaMcpServerPortalDestination: Hashable, Sendable, JSON.Coded {
        public var mcpServerId: String?
        public var type: String?

        public init(mcpServerId: String? = nil, type: String? = nil) {
            self.mcpServerId = mcpServerId
            self.type = type
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserSshApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.BrowserSshApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination.L4Protocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination.L4Protocol? = nil,
            portRange: String? = nil,
            type: String? = nil,
            vnetId: String? = nil
        ) {
            self.cidr = cidr
            self.hostname = hostname
            self.l4Protocol = l4Protocol
            self.portRange = portRange
            self.type = type
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViaMcpServerPortalDestination: Hashable, Sendable, JSON.Coded {
        public var mcpServerId: String?
        public var type: String?

        public init(mcpServerId: String? = nil, type: String? = nil) {
            self.mcpServerId = mcpServerId
            self.type = type
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserVncApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.BrowserVncApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FooterLinks: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String

        public init(name: String, url: String) {
            self.name = name
            self.url = url
        }
    }
}

extension Cloudflare.AccessAppRequest.AppLauncherApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.AppLauncherApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BookmarkApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.BookmarkApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.InfrastructureApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.InfrastructureApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.InfrastructureApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.InfrastructureApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination.L4Protocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination.L4Protocol? = nil,
            portRange: String? = nil,
            type: String? = nil,
            vnetId: String? = nil
        ) {
            self.cidr = cidr
            self.hostname = hostname
            self.l4Protocol = l4Protocol
            self.portRange = portRange
            self.type = type
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViaMcpServerPortalDestination: Hashable, Sendable, JSON.Coded {
        public var mcpServerId: String?
        public var type: String?

        public init(mcpServerId: String? = nil, type: String? = nil) {
            self.mcpServerId = mcpServerId
            self.type = type
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.BrowserRdpApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination.L4Protocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination.L4Protocol? = nil,
            portRange: String? = nil,
            type: String? = nil,
            vnetId: String? = nil
        ) {
            self.cidr = cidr
            self.hostname = hostname
            self.l4Protocol = l4Protocol
            self.portRange = portRange
            self.type = type
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViaMcpServerPortalDestination: Hashable, Sendable, JSON.Coded {
        public var mcpServerId: String?
        public var type: String?

        public init(mcpServerId: String? = nil, type: String? = nil) {
            self.mcpServerId = mcpServerId
            self.type = type
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppRequest.McpServerApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.McpServerApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination.L4Protocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    return .viaMcpServerPortalDestination(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination.L4Protocol? = nil,
            portRange: String? = nil,
            type: String? = nil,
            vnetId: String? = nil
        ) {
            self.cidr = cidr
            self.hostname = hostname
            self.l4Protocol = l4Protocol
            self.portRange = portRange
            self.type = type
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViaMcpServerPortalDestination: Hashable, Sendable, JSON.Coded {
        public var mcpServerId: String?
        public var type: String?

        public init(mcpServerId: String? = nil, type: String? = nil) {
            self.mcpServerId = mcpServerId
            self.type = type
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self_hosted": .selfHosted
            case "end_user": .endUser
            case "saas": .saas
            case "ssh": .ssh
            case "vnc": .vnc
            case "app_launcher": .appLauncher
            case "warp": .warp
            case "biso": .biso
            case "bookmark": .bookmark
            case "dash_sso": .dashSso
            case "infrastructure": .infrastructure
            case "rdp": .rdp
            case "mcp": .mcp
            case "mcp_portal": .mcpPortal
            case "proxy_endpoint": .proxyEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfHosted: "self_hosted"
        case .endUser: "end_user"
        case .saas: "saas"
        case .ssh: "ssh"
        case .vnc: "vnc"
        case .appLauncher: "app_launcher"
        case .warp: "warp"
        case .biso: "biso"
        case .bookmark: "bookmark"
        case .dashSso: "dash_sso"
        case .infrastructure: "infrastructure"
        case .rdp: "rdp"
        case .mcp: "mcp"
        case .mcpPortal: "mcp_portal"
        case .proxyEndpoint: "proxy_endpoint"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    return .accessAppPolicyRequest(try Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest.coder.parse(json: json))
                }
                if json.isObject { return .accessAppPolicyLink(try Cloudflare.AccessAppPolicyLink.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyLink(let value): try Cloudflare.AccessAppPolicyLink.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAppPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var id: String?
        public var precedence: Int64?
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            id: String? = nil,
            precedence: Int64? = nil,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.id = id
            self.precedence = precedence
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfHosted
        case endUser
        case saas
        case ssh
        case vnc
        case appLauncher
        case warp
        case biso
        case bookmark
        case dashSso
        case infrastructure
        case rdp
        case mcp
        case mcpPortal
        case proxyEndpoint
        case other(String)
    }
}

extension Cloudflare.AccessAppRequest.McpServerPortalApplication {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyLink(Cloudflare.AccessAppPolicyLink)
        indirect case text(String)
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies.AccessAppPolicyRequest)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["type", "oauth_configuration", "user_populations"]) {
                    return .endUserApplication(try Cloudflare.AccessAppRequest.EndUserApplication.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["target_criteria", "type", "domain"]) {
                    return .browserRdpApplication(try Cloudflare.AccessAppRequest.BrowserRdpApplication.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .selfHostedApplication(try Cloudflare.AccessAppRequest.SelfHostedApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .browserSshApplication(try Cloudflare.AccessAppRequest.BrowserSshApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) { return .browserVncApplication(try Cloudflare.AccessAppRequest.BrowserVncApplication.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type", "target_criteria"]) {
                    return .infrastructureApplication(try Cloudflare.AccessAppRequest.InfrastructureApplication.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .appLauncherApplication(try Cloudflare.AccessAppRequest.AppLauncherApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .deviceEnrollmentPermissionsApplication(try Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .browserIsolationPermissionsApplication(try Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .gatewayIdentityProxyEndpointApplication(try Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .mcpServerApplication(try Cloudflare.AccessAppRequest.McpServerApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) { return .mcpServerPortalApplication(try Cloudflare.AccessAppRequest.McpServerPortalApplication.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .saaSApplication(try Cloudflare.AccessAppRequest.SaaSApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .bookmarkApplication(try Cloudflare.AccessAppRequest.BookmarkApplication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .endUserApplication(let value): try Cloudflare.AccessAppRequest.EndUserApplication.coder.json(value)
                case .selfHostedApplication(let value): try Cloudflare.AccessAppRequest.SelfHostedApplication.coder.json(value)
                case .saaSApplication(let value): try Cloudflare.AccessAppRequest.SaaSApplication.coder.json(value)
                case .browserSshApplication(let value): try Cloudflare.AccessAppRequest.BrowserSshApplication.coder.json(value)
                case .browserVncApplication(let value): try Cloudflare.AccessAppRequest.BrowserVncApplication.coder.json(value)
                case .appLauncherApplication(let value): try Cloudflare.AccessAppRequest.AppLauncherApplication.coder.json(value)
                case .deviceEnrollmentPermissionsApplication(let value): try Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.coder.json(value)
                case .browserIsolationPermissionsApplication(let value): try Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.coder.json(value)
                case .gatewayIdentityProxyEndpointApplication(let value): try Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.coder.json(value)
                case .bookmarkApplication(let value): try Cloudflare.AccessAppRequest.BookmarkApplication.coder.json(value)
                case .infrastructureApplication(let value): try Cloudflare.AccessAppRequest.InfrastructureApplication.coder.json(value)
                case .browserRdpApplication(let value): try Cloudflare.AccessAppRequest.BrowserRdpApplication.coder.json(value)
                case .mcpServerApplication(let value): try Cloudflare.AccessAppRequest.McpServerApplication.coder.json(value)
                case .mcpServerPortalApplication(let value): try Cloudflare.AccessAppRequest.McpServerPortalApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserApplication: Hashable, Sendable, JSON.Coded {
        public var oauthConfiguration: Cloudflare.AccessEndUserOauthConfiguration
        public var type: Cloudflare.AccessAppRequest.EndUserApplication.TypeValue
        public var userPopulations: [String]
        public var allowedIdps: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.EndUserApplication.Destinations]?
        public var domain: String?
        public var name: String?
        public var selfHostedDomains: [String]?

        public init(
            oauthConfiguration: Cloudflare.AccessEndUserOauthConfiguration,
            type: Cloudflare.AccessAppRequest.EndUserApplication.TypeValue,
            userPopulations: [String],
            allowedIdps: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.EndUserApplication.Destinations]? = nil,
            domain: String? = nil,
            name: String? = nil,
            selfHostedDomains: [String]? = nil
        ) {
            self.oauthConfiguration = oauthConfiguration
            self.type = type
            self.userPopulations = userPopulations
            self.allowedIdps = allowedIdps
            self.destinations = destinations
            self.domain = domain
            self.name = name
            self.selfHostedDomains = selfHostedDomains
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfHostedApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Cloudflare.AccessAppRequest.SelfHostedApplication.TypeValue
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppRequest.SelfHostedApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations]?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var pathCookieAttribute: Bool?
        public var readServiceTokensFromHeader: String?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var selfHostedDomains: [String]?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var tags: [String]?
        public var useClientlessIsolationAppLauncherUrl: Bool?
        public var policies: [Cloudflare.AccessAppRequest.SelfHostedApplication.Policies]?

        @inline(never)
        public init(
            domain: String,
            type: Cloudflare.AccessAppRequest.SelfHostedApplication.TypeValue,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.SelfHostedApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.SelfHostedApplication.Destinations]? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            pathCookieAttribute: Bool? = nil,
            readServiceTokensFromHeader: String? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            selfHostedDomains: [String]? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            tags: [String]? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil,
            policies: [Cloudflare.AccessAppRequest.SelfHostedApplication.Policies]? = nil
        ) {
            self.domain = domain
            self.type = type
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.destinations = destinations
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.mfaConfig = mfaConfig
            self.name = name
            self.oauthConfiguration = oauthConfiguration
            self.optionsPreflightBypass = optionsPreflightBypass
            self.pathCookieAttribute = pathCookieAttribute
            self.readServiceTokensFromHeader = readServiceTokensFromHeader
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.scimConfig = scimConfig
            self.selfHostedDomains = selfHostedDomains
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.tags = tags
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaaSApplication: Hashable, Sendable, JSON.Coded {
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppRequest.SaaSApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customPages: [String]?
        public var logoUrl: String?
        public var name: String?
        public var saasApp: Cloudflare.AccessAppRequest.SaaSApplication.SaasApp?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var tags: [String]?
        public var type: Cloudflare.AccessAppRequest.SaaSApplication.TypeValue?
        public var policies: [Cloudflare.AccessAppRequest.SaaSApplication.Policies]?

        public init(
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.SaaSApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customPages: [String]? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            saasApp: Cloudflare.AccessAppRequest.SaaSApplication.SaasApp? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            tags: [String]? = nil,
            type: Cloudflare.AccessAppRequest.SaaSApplication.TypeValue? = nil,
            policies: [Cloudflare.AccessAppRequest.SaaSApplication.Policies]? = nil
        ) {
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customPages = customPages
            self.logoUrl = logoUrl
            self.name = name
            self.saasApp = saasApp
            self.scimConfig = scimConfig
            self.tags = tags
            self.type = type
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserSshApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Cloudflare.AccessAppRequest.BrowserSshApplication.TypeValue
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppRequest.BrowserSshApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations]?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var pathCookieAttribute: Bool?
        public var readServiceTokensFromHeader: String?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var selfHostedDomains: [String]?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var tags: [String]?
        public var useClientlessIsolationAppLauncherUrl: Bool?
        public var policies: [Cloudflare.AccessAppRequest.BrowserSshApplication.Policies]?

        @inline(never)
        public init(
            domain: String,
            type: Cloudflare.AccessAppRequest.BrowserSshApplication.TypeValue,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.BrowserSshApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.BrowserSshApplication.Destinations]? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            pathCookieAttribute: Bool? = nil,
            readServiceTokensFromHeader: String? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            selfHostedDomains: [String]? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            tags: [String]? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil,
            policies: [Cloudflare.AccessAppRequest.BrowserSshApplication.Policies]? = nil
        ) {
            self.domain = domain
            self.type = type
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.destinations = destinations
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.mfaConfig = mfaConfig
            self.name = name
            self.oauthConfiguration = oauthConfiguration
            self.optionsPreflightBypass = optionsPreflightBypass
            self.pathCookieAttribute = pathCookieAttribute
            self.readServiceTokensFromHeader = readServiceTokensFromHeader
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.scimConfig = scimConfig
            self.selfHostedDomains = selfHostedDomains
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.tags = tags
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserVncApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Cloudflare.AccessAppRequest.BrowserVncApplication.TypeValue
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppRequest.BrowserVncApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations]?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var pathCookieAttribute: Bool?
        public var readServiceTokensFromHeader: String?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var selfHostedDomains: [String]?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var tags: [String]?
        public var useClientlessIsolationAppLauncherUrl: Bool?
        public var policies: [Cloudflare.AccessAppRequest.BrowserVncApplication.Policies]?

        @inline(never)
        public init(
            domain: String,
            type: Cloudflare.AccessAppRequest.BrowserVncApplication.TypeValue,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.BrowserVncApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.BrowserVncApplication.Destinations]? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            pathCookieAttribute: Bool? = nil,
            readServiceTokensFromHeader: String? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            selfHostedDomains: [String]? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            tags: [String]? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil,
            policies: [Cloudflare.AccessAppRequest.BrowserVncApplication.Policies]? = nil
        ) {
            self.domain = domain
            self.type = type
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.destinations = destinations
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.mfaConfig = mfaConfig
            self.name = name
            self.oauthConfiguration = oauthConfiguration
            self.optionsPreflightBypass = optionsPreflightBypass
            self.pathCookieAttribute = pathCookieAttribute
            self.readServiceTokensFromHeader = readServiceTokensFromHeader
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.scimConfig = scimConfig
            self.selfHostedDomains = selfHostedDomains
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.tags = tags
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppLauncherApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.AppLauncherApplication.TypeValue
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppRequest.AppLauncherApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var appLauncherLogoUrl: String?
        public var bgColor: String?
        public var footerLinks: [Cloudflare.AccessAppRequest.AppLauncherApplication.FooterLinks]?
        public var headerBgColor: String?
        public var landingPageDesign: Cloudflare.AccessLandingPageDesign?
        public var skipAppLauncherLoginPage: Bool?
        public var policies: [Cloudflare.AccessAppRequest.AppLauncherApplication.Policies]?

        public init(
            type: Cloudflare.AccessAppRequest.AppLauncherApplication.TypeValue,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.AppLauncherApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            appLauncherLogoUrl: String? = nil,
            bgColor: String? = nil,
            footerLinks: [Cloudflare.AccessAppRequest.AppLauncherApplication.FooterLinks]? = nil,
            headerBgColor: String? = nil,
            landingPageDesign: Cloudflare.AccessLandingPageDesign? = nil,
            skipAppLauncherLoginPage: Bool? = nil,
            policies: [Cloudflare.AccessAppRequest.AppLauncherApplication.Policies]? = nil
        ) {
            self.type = type
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
            self.appLauncherLogoUrl = appLauncherLogoUrl
            self.bgColor = bgColor
            self.footerLinks = footerLinks
            self.headerBgColor = headerBgColor
            self.landingPageDesign = landingPageDesign
            self.skipAppLauncherLoginPage = skipAppLauncherLoginPage
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceEnrollmentPermissionsApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.TypeValue
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies]?

        public init(
            type: Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.TypeValue,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessAppRequest.DeviceEnrollmentPermissionsApplication.Policies]? = nil
        ) {
            self.type = type
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserIsolationPermissionsApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.TypeValue
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies]?

        public init(
            type: Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.TypeValue,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessAppRequest.BrowserIsolationPermissionsApplication.Policies]? = nil
        ) {
            self.type = type
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayIdentityProxyEndpointApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.TypeValue
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies]?

        public init(
            type: Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.TypeValue,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessAppRequest.GatewayIdentityProxyEndpointApplication.Policies]? = nil
        ) {
            self.type = type
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookmarkApplication: Hashable, Sendable, JSON.Coded {
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppRequest.BookmarkApplication.AssertionAlg?
        public var domain: String?
        public var logoUrl: String?
        public var name: String?
        public var tags: [String]?
        public var type: Cloudflare.AccessAppRequest.BookmarkApplication.TypeValue?
        public var policies: [Cloudflare.AccessAppRequest.BookmarkApplication.Policies]?

        public init(
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.BookmarkApplication.AssertionAlg? = nil,
            domain: String? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            tags: [String]? = nil,
            type: Cloudflare.AccessAppRequest.BookmarkApplication.TypeValue? = nil,
            policies: [Cloudflare.AccessAppRequest.BookmarkApplication.Policies]? = nil
        ) {
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.domain = domain
            self.logoUrl = logoUrl
            self.name = name
            self.tags = tags
            self.type = type
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfrastructureApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.InfrastructureApplication.TypeValue
        public var targetCriteria: [Cloudflare.AccessTargetCriteriaInfraApp]
        public var assertionAlg: Cloudflare.AccessAppRequest.InfrastructureApplication.AssertionAlg?
        public var mfaConfig: Cloudflare.AccessInfraMfaConfig?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessInfraPolicyReq]?

        public init(
            type: Cloudflare.AccessAppRequest.InfrastructureApplication.TypeValue,
            targetCriteria: [Cloudflare.AccessTargetCriteriaInfraApp],
            assertionAlg: Cloudflare.AccessAppRequest.InfrastructureApplication.AssertionAlg? = nil,
            mfaConfig: Cloudflare.AccessInfraMfaConfig? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessInfraPolicyReq]? = nil
        ) {
            self.type = type
            self.targetCriteria = targetCriteria
            self.assertionAlg = assertionAlg
            self.mfaConfig = mfaConfig
            self.name = name
            self.sessionDuration = sessionDuration
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserRdpApplication: Hashable, Sendable, JSON.Coded {
        public var targetCriteria: [Cloudflare.AccessTargetCriteriaSelfHostedApp]
        public var domain: String
        public var type: Cloudflare.AccessAppRequest.BrowserRdpApplication.TypeValue
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppRequest.BrowserRdpApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations]?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var pathCookieAttribute: Bool?
        public var readServiceTokensFromHeader: String?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var selfHostedDomains: [String]?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var tags: [String]?
        public var useClientlessIsolationAppLauncherUrl: Bool?
        public var policies: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies]?

        @inline(never)
        public init(
            targetCriteria: [Cloudflare.AccessTargetCriteriaSelfHostedApp],
            domain: String,
            type: Cloudflare.AccessAppRequest.BrowserRdpApplication.TypeValue,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.BrowserRdpApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Destinations]? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            pathCookieAttribute: Bool? = nil,
            readServiceTokensFromHeader: String? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            selfHostedDomains: [String]? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            tags: [String]? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil,
            policies: [Cloudflare.AccessAppRequest.BrowserRdpApplication.Policies]? = nil
        ) {
            self.targetCriteria = targetCriteria
            self.domain = domain
            self.type = type
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.destinations = destinations
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.mfaConfig = mfaConfig
            self.name = name
            self.oauthConfiguration = oauthConfiguration
            self.optionsPreflightBypass = optionsPreflightBypass
            self.pathCookieAttribute = pathCookieAttribute
            self.readServiceTokensFromHeader = readServiceTokensFromHeader
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.scimConfig = scimConfig
            self.selfHostedDomains = selfHostedDomains
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.tags = tags
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.McpServerApplication.TypeValue
        public var allowAuthenticateViaWarp: Bool?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppRequest.McpServerApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations]?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var sessionDuration: String?
        public var tags: [String]?
        public var policies: [Cloudflare.AccessAppRequest.McpServerApplication.Policies]?

        public init(
            type: Cloudflare.AccessAppRequest.McpServerApplication.TypeValue,
            allowAuthenticateViaWarp: Bool? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.McpServerApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.McpServerApplication.Destinations]? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            sessionDuration: String? = nil,
            tags: [String]? = nil,
            policies: [Cloudflare.AccessAppRequest.McpServerApplication.Policies]? = nil
        ) {
            self.type = type
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.destinations = destinations
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.name = name
            self.oauthConfiguration = oauthConfiguration
            self.optionsPreflightBypass = optionsPreflightBypass
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.scimConfig = scimConfig
            self.sessionDuration = sessionDuration
            self.tags = tags
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerPortalApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppRequest.McpServerPortalApplication.TypeValue
        public var allowAuthenticateViaWarp: Bool?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppRequest.McpServerPortalApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations]?
        public var domain: String?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var sessionDuration: String?
        public var tags: [String]?
        public var policies: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies]?

        public init(
            type: Cloudflare.AccessAppRequest.McpServerPortalApplication.TypeValue,
            allowAuthenticateViaWarp: Bool? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppRequest.McpServerPortalApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Destinations]? = nil,
            domain: String? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            sessionDuration: String? = nil,
            tags: [String]? = nil,
            policies: [Cloudflare.AccessAppRequest.McpServerPortalApplication.Policies]? = nil
        ) {
            self.type = type
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.customNonIdentityDenyUrl = customNonIdentityDenyUrl
            self.customPages = customPages
            self.destinations = destinations
            self.domain = domain
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.name = name
            self.oauthConfiguration = oauthConfiguration
            self.optionsPreflightBypass = optionsPreflightBypass
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.scimConfig = scimConfig
            self.sessionDuration = sessionDuration
            self.tags = tags
            self.policies = policies
        }
    }
}
