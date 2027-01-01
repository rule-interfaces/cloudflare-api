public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    public enum AccessAppResponse: Hashable, Sendable, JSON.Coded {
        indirect case endUserApplication(Cloudflare.AccessAppResponse.EndUserApplication)
        indirect case selfHostedApplication(Cloudflare.AccessAppResponse.SelfHostedApplication)
        indirect case saaSApplication(Cloudflare.AccessAppResponse.SaaSApplication)
        indirect case browserSshApplication(Cloudflare.AccessAppResponse.BrowserSshApplication)
        indirect case browserVncApplication(Cloudflare.AccessAppResponse.BrowserVncApplication)
        indirect case appLauncherApplication(Cloudflare.AccessAppResponse.AppLauncherApplication)
        indirect case deviceEnrollmentPermissionsApplication(Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication)
        indirect case browserIsolationPermissionsApplication(Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication)
        indirect case gatewayIdentityProxyEndpointApplication(Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication)
        indirect case bookmarkApplication(Cloudflare.AccessAppResponse.BookmarkApplication)
        indirect case infrastructureApplication(Cloudflare.AccessAppResponse.InfrastructureApplication)
        indirect case browserRdpApplication(Cloudflare.AccessAppResponse.BrowserRdpApplication)
        indirect case mcpServerApplication(Cloudflare.AccessAppResponse.McpServerApplication)
        indirect case mcpServerPortalApplication(Cloudflare.AccessAppResponse.McpServerPortalApplication)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.EndUserApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.EndUserApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.EndUserApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case accessEndUserPublicDestination(Cloudflare.AccessEndUserPublicDestination)
        indirect case accessEndUserWorkerDestination(Cloudflare.AccessEndUserWorkerDestination)
        indirect case accessEndUserPreviewWorkerDestination(Cloudflare.AccessEndUserPreviewWorkerDestination)
        indirect case accessEndUserAllWorkersDestination(Cloudflare.AccessEndUserAllWorkersDestination)
        indirect case accessEndUserAllPreviewWorkersDestination(Cloudflare.AccessEndUserAllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.EndUserApplication {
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

extension Cloudflare.AccessAppResponse.SelfHostedApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination.L4Protocol {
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

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination.L4Protocol? = nil,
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

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.SelfHostedApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.SelfHostedApplication {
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

extension Cloudflare.AccessAppResponse.SaaSApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.SaaSApplication.SaasApp {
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

extension Cloudflare.AccessAppResponse.SaaSApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.SaaSApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.SaaSApplication {
    public enum SaasApp: Hashable, Sendable, JSON.Coded {
        indirect case accessSamlSaasApp(Cloudflare.AccessSamlSaasApp)
        indirect case accessOidcSaasApp(Cloudflare.AccessOidcSaasApp)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.SaaSApplication {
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

extension Cloudflare.AccessAppResponse.BrowserSshApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination.L4Protocol {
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

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination.L4Protocol? = nil,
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

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.BrowserSshApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.BrowserSshApplication {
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

extension Cloudflare.AccessAppResponse.BrowserVncApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination.L4Protocol {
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

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination.L4Protocol? = nil,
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

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.BrowserVncApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.BrowserVncApplication {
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

extension Cloudflare.AccessAppResponse.AppLauncherApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.AppLauncherApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.AppLauncherApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.AppLauncherApplication {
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

extension Cloudflare.AccessAppResponse.AppLauncherApplication {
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

extension Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication {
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

extension Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication {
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

extension Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication {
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

extension Cloudflare.AccessAppResponse.BookmarkApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.BookmarkApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.BookmarkApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BookmarkApplication {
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

extension Cloudflare.AccessAppResponse.InfrastructureApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.InfrastructureApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.InfrastructureApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.InfrastructureApplication {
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

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination.L4Protocol {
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

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination.L4Protocol? = nil,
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

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.BrowserRdpApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.BrowserRdpApplication {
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

extension Cloudflare.AccessAppResponse.McpServerApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination.L4Protocol {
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

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .viaMcpServerPortalDestination(try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination.L4Protocol? = nil,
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

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.McpServerApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppResponse.McpServerApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.McpServerApplication {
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

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.AssertionAlg {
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

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination.L4Protocol {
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

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination {
    public enum L4Protocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewWorker = "preview_worker"
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allWorkers = "all_workers"
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides {
    public enum Behavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public let behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior
        public var pathPattern: String

        public init(pathPattern: String) {
            self.pathPattern = pathPattern
            self.behavior = .`public`
        }

        private init(behavior: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides.Behavior, pathPattern: String) {
            self.behavior = behavior
            self.pathPattern = pathPattern
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allPreviewWorkers = "all_preview_workers"
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("worker") {
                    return .workerDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preview_worker") {
                    return .previewWorkerDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_workers") {
                    return .allWorkersDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("all_preview_workers") {
                    return .allPreviewWorkersDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .privateDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    return .viaMcpServerPortalDestination(try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.ViaMcpServerPortalDestination.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.coder.json(value)
                case .privateDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination.coder.json(value)
                case .viaMcpServerPortalDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.ViaMcpServerPortalDestination.coder.json(value)
                case .workerDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.coder.json(value)
                case .previewWorkerDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.coder.json(value)
                case .allWorkersDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.coder.json(value)
                case .allPreviewWorkersDestination(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDestination: Hashable, Sendable, JSON.Coded {
        public var overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.Overrides]?
        public var type: String?
        public var uri: String?

        public init(overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination.Overrides]? = nil, type: String? = nil, uri: String? = nil) {
            self.overrides = overrides
            self.type = type
            self.uri = uri
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateDestination: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var hostname: String?
        public var l4Protocol: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination.L4Protocol?
        public var portRange: String?
        public var type: String?
        public var vnetId: String?

        public init(
            cidr: String? = nil,
            hostname: String? = nil,
            l4Protocol: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination.L4Protocol? = nil,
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

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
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

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .worker
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkerDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.TypeValue
        public var workerId: String
        public var overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides]?

        public init(workerId: String, overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides]? = nil) {
            self.workerId = workerId
            self.overrides = overrides
            self.type = .previewWorker
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.TypeValue,
            workerId: String,
            overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination.Overrides]?
        ) {
            self.type = type
            self.workerId = workerId
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllPreviewWorkersDestination: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.TypeValue
        public var overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides]?

        public init(overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides]? = nil) {
            self.overrides = overrides
            self.type = .allPreviewWorkers
        }

        private init(
            type: Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.TypeValue,
            overrides: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination.Overrides]?
        ) {
            self.type = type
            self.overrides = overrides
        }
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication.TypeValue {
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

extension Cloudflare.AccessAppResponse.McpServerPortalApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication {
    public enum Destinations: Hashable, Sendable, JSON.Coded {
        indirect case publicDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PublicDestination)
        indirect case privateDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PrivateDestination)
        indirect case viaMcpServerPortalDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.ViaMcpServerPortalDestination)
        indirect case workerDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.WorkerDestination)
        indirect case previewWorkerDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.PreviewWorkerDestination)
        indirect case allWorkersDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllWorkersDestination)
        indirect case allPreviewWorkersDestination(Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations.AllPreviewWorkersDestination)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppResponse.McpServerPortalApplication {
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

extension Cloudflare.AccessAppResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["type", "oauth_configuration", "user_populations"]) {
                    return .endUserApplication(try Cloudflare.AccessAppResponse.EndUserApplication.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["target_criteria", "type", "domain"]) {
                    return .browserRdpApplication(try Cloudflare.AccessAppResponse.BrowserRdpApplication.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .selfHostedApplication(try Cloudflare.AccessAppResponse.SelfHostedApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .browserSshApplication(try Cloudflare.AccessAppResponse.BrowserSshApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) { return .browserVncApplication(try Cloudflare.AccessAppResponse.BrowserVncApplication.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type", "target_criteria"]) {
                    return .infrastructureApplication(try Cloudflare.AccessAppResponse.InfrastructureApplication.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .appLauncherApplication(try Cloudflare.AccessAppResponse.AppLauncherApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .deviceEnrollmentPermissionsApplication(try Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .browserIsolationPermissionsApplication(try Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .gatewayIdentityProxyEndpointApplication(try Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .mcpServerApplication(try Cloudflare.AccessAppResponse.McpServerApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) { return .mcpServerPortalApplication(try Cloudflare.AccessAppResponse.McpServerPortalApplication.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .saaSApplication(try Cloudflare.AccessAppResponse.SaaSApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .bookmarkApplication(try Cloudflare.AccessAppResponse.BookmarkApplication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .endUserApplication(let value): try Cloudflare.AccessAppResponse.EndUserApplication.coder.json(value)
                case .selfHostedApplication(let value): try Cloudflare.AccessAppResponse.SelfHostedApplication.coder.json(value)
                case .saaSApplication(let value): try Cloudflare.AccessAppResponse.SaaSApplication.coder.json(value)
                case .browserSshApplication(let value): try Cloudflare.AccessAppResponse.BrowserSshApplication.coder.json(value)
                case .browserVncApplication(let value): try Cloudflare.AccessAppResponse.BrowserVncApplication.coder.json(value)
                case .appLauncherApplication(let value): try Cloudflare.AccessAppResponse.AppLauncherApplication.coder.json(value)
                case .deviceEnrollmentPermissionsApplication(let value): try Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.coder.json(value)
                case .browserIsolationPermissionsApplication(let value): try Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.coder.json(value)
                case .gatewayIdentityProxyEndpointApplication(let value): try Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.coder.json(value)
                case .bookmarkApplication(let value): try Cloudflare.AccessAppResponse.BookmarkApplication.coder.json(value)
                case .infrastructureApplication(let value): try Cloudflare.AccessAppResponse.InfrastructureApplication.coder.json(value)
                case .browserRdpApplication(let value): try Cloudflare.AccessAppResponse.BrowserRdpApplication.coder.json(value)
                case .mcpServerApplication(let value): try Cloudflare.AccessAppResponse.McpServerApplication.coder.json(value)
                case .mcpServerPortalApplication(let value): try Cloudflare.AccessAppResponse.McpServerPortalApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserApplication: Hashable, Sendable, JSON.Coded {
        public var oauthConfiguration: Cloudflare.AccessEndUserOauthConfiguration
        public var type: Cloudflare.AccessAppResponse.EndUserApplication.TypeValue
        public var userPopulations: [String]
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.EndUserApplication.Destinations]?
        public var domain: String?
        public var name: String?
        public var selfHostedDomains: [String]?

        public init(
            oauthConfiguration: Cloudflare.AccessEndUserOauthConfiguration,
            type: Cloudflare.AccessAppResponse.EndUserApplication.TypeValue,
            userPopulations: [String],
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.EndUserApplication.Destinations]? = nil,
            domain: String? = nil,
            name: String? = nil,
            selfHostedDomains: [String]? = nil
        ) {
            self.oauthConfiguration = oauthConfiguration
            self.type = type
            self.userPopulations = userPopulations
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.allowedIdps = allowedIdps
            self.destinations = destinations
            self.domain = domain
            self.name = name
            self.selfHostedDomains = selfHostedDomains
        }
    }
}

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfHostedApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Cloudflare.AccessAppResponse.SelfHostedApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppResponse.SelfHostedApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations]?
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
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        @inline(never)
        public init(
            domain: String,
            type: Cloudflare.AccessAppResponse.SelfHostedApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.SelfHostedApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.SelfHostedApplication.Destinations]? = nil,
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
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaaSApplication: Hashable, Sendable, JSON.Coded {
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppResponse.SaaSApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customPages: [String]?
        public var logoUrl: String?
        public var name: String?
        public var saasApp: Cloudflare.AccessAppResponse.SaaSApplication.SaasApp?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var tags: [String]?
        public var type: Cloudflare.AccessAppResponse.SaaSApplication.TypeValue?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.SaaSApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customPages: [String]? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            saasApp: Cloudflare.AccessAppResponse.SaaSApplication.SaasApp? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            tags: [String]? = nil,
            type: Cloudflare.AccessAppResponse.SaaSApplication.TypeValue? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserSshApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Cloudflare.AccessAppResponse.BrowserSshApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppResponse.BrowserSshApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations]?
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
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        @inline(never)
        public init(
            domain: String,
            type: Cloudflare.AccessAppResponse.BrowserSshApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.BrowserSshApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.BrowserSshApplication.Destinations]? = nil,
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
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserVncApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Cloudflare.AccessAppResponse.BrowserVncApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppResponse.BrowserVncApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations]?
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
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        @inline(never)
        public init(
            domain: String,
            type: Cloudflare.AccessAppResponse.BrowserVncApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.BrowserVncApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.BrowserVncApplication.Destinations]? = nil,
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
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppLauncherApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.AppLauncherApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppResponse.AppLauncherApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var appLauncherLogoUrl: String?
        public var bgColor: String?
        public var footerLinks: [Cloudflare.AccessAppResponse.AppLauncherApplication.FooterLinks]?
        public var headerBgColor: String?
        public var landingPageDesign: Cloudflare.AccessLandingPageDesign?
        public var skipAppLauncherLoginPage: Bool?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            type: Cloudflare.AccessAppResponse.AppLauncherApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.AppLauncherApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            appLauncherLogoUrl: String? = nil,
            bgColor: String? = nil,
            footerLinks: [Cloudflare.AccessAppResponse.AppLauncherApplication.FooterLinks]? = nil,
            headerBgColor: String? = nil,
            landingPageDesign: Cloudflare.AccessLandingPageDesign? = nil,
            skipAppLauncherLoginPage: Bool? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceEnrollmentPermissionsApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            type: Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.DeviceEnrollmentPermissionsApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserIsolationPermissionsApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            type: Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.BrowserIsolationPermissionsApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayIdentityProxyEndpointApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            type: Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.GatewayIdentityProxyEndpointApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookmarkApplication: Hashable, Sendable, JSON.Coded {
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppResponse.BookmarkApplication.AssertionAlg?
        public var domain: String?
        public var logoUrl: String?
        public var name: String?
        public var tags: [String]?
        public var type: Cloudflare.AccessAppResponse.BookmarkApplication.TypeValue?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.BookmarkApplication.AssertionAlg? = nil,
            domain: String? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            tags: [String]? = nil,
            type: Cloudflare.AccessAppResponse.BookmarkApplication.TypeValue? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfrastructureApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.InfrastructureApplication.TypeValue
        public var targetCriteria: [Cloudflare.AccessTargetCriteriaInfraApp]
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assertionAlg: Cloudflare.AccessAppResponse.InfrastructureApplication.AssertionAlg?
        public var mfaConfig: Cloudflare.AccessInfraMfaConfig?
        public var name: String?
        public var sessionDuration: String?
        public var policies: [Cloudflare.AccessInfraPolicyResp]?

        public init(
            type: Cloudflare.AccessAppResponse.InfrastructureApplication.TypeValue,
            targetCriteria: [Cloudflare.AccessTargetCriteriaInfraApp],
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.InfrastructureApplication.AssertionAlg? = nil,
            mfaConfig: Cloudflare.AccessInfraMfaConfig? = nil,
            name: String? = nil,
            sessionDuration: String? = nil,
            policies: [Cloudflare.AccessInfraPolicyResp]? = nil
        ) {
            self.type = type
            self.targetCriteria = targetCriteria
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.assertionAlg = assertionAlg
            self.mfaConfig = mfaConfig
            self.name = name
            self.sessionDuration = sessionDuration
            self.policies = policies
        }
    }
}

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserRdpApplication: Hashable, Sendable, JSON.Coded {
        public var targetCriteria: [Cloudflare.AccessTargetCriteriaSelfHostedApp]
        public var domain: String
        public var type: Cloudflare.AccessAppResponse.BrowserRdpApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowAuthenticateViaWarp: Bool?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessAppResponse.BrowserRdpApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations]?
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
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        @inline(never)
        public init(
            targetCriteria: [Cloudflare.AccessTargetCriteriaSelfHostedApp],
            domain: String,
            type: Cloudflare.AccessAppResponse.BrowserRdpApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowAuthenticateViaWarp: Bool? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.BrowserRdpApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.BrowserRdpApplication.Destinations]? = nil,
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
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.targetCriteria = targetCriteria
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.McpServerApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowAuthenticateViaWarp: Bool?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppResponse.McpServerApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations]?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var name: String?
        public var oauthConfiguration: Cloudflare.AccessOauthConfiguration?
        public var optionsPreflightBypass: Bool?
        public var sameSiteCookieAttribute: String?
        public var scimConfig: Cloudflare.AccessScimConfig?
        public var sessionDuration: String?
        public var tags: [String]?
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            type: Cloudflare.AccessAppResponse.McpServerApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowAuthenticateViaWarp: Bool? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.McpServerApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.McpServerApplication.Destinations]? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            oauthConfiguration: Cloudflare.AccessOauthConfiguration? = nil,
            optionsPreflightBypass: Bool? = nil,
            sameSiteCookieAttribute: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig? = nil,
            sessionDuration: String? = nil,
            tags: [String]? = nil,
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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

extension Cloudflare.AccessAppResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerPortalApplication: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.AccessAppResponse.McpServerPortalApplication.TypeValue
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowAuthenticateViaWarp: Bool?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessAppResponse.McpServerPortalApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var customNonIdentityDenyUrl: String?
        public var customPages: [String]?
        public var destinations: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations]?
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
        public var policies: [Cloudflare.AccessAppPolicyResponse]?

        public init(
            type: Cloudflare.AccessAppResponse.McpServerPortalApplication.TypeValue,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowAuthenticateViaWarp: Bool? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessAppResponse.McpServerPortalApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            customNonIdentityDenyUrl: String? = nil,
            customPages: [String]? = nil,
            destinations: [Cloudflare.AccessAppResponse.McpServerPortalApplication.Destinations]? = nil,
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
            policies: [Cloudflare.AccessAppPolicyResponse]? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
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
