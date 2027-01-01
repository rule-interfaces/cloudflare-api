public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicComponentsSchemasTunnelSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Result
        public let success: Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Result,
            success: Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Success {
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

extension Cloudflare.MagicComponentsSchemasTunnelSingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var interconnect: Cloudflare.MagicInterconnect?

        public init(interconnect: Cloudflare.MagicInterconnect? = nil) {
            self.interconnect = interconnect
        }
    }
}

extension Cloudflare.MagicComponentsSchemasTunnelSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicComponentsSchemasTunnelModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Result
        public let success: Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Result,
            success: Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Success {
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

extension Cloudflare.MagicComponentsSchemasTunnelModifiedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedInterconnect: Cloudflare.MagicInterconnect?

        public init(modified: Bool? = nil, modifiedInterconnect: Cloudflare.MagicInterconnect? = nil) {
            self.modified = modified
            self.modifiedInterconnect = modifiedInterconnect
        }
    }
}

extension Cloudflare.MagicComponentsSchemasTunnelModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerEventsLatestGetSuccess: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var result: Cloudflare.MconnTelemetryCustomerEventsLatestGetResult
        public var errors: [Cloudflare.MconnTelemetryCodedMessage]?
        public var messages: [Cloudflare.MconnTelemetryCodedMessage]?

        public init(
            success: Bool,
            result: Cloudflare.MconnTelemetryCustomerEventsLatestGetResult,
            errors: [Cloudflare.MconnTelemetryCodedMessage]? = nil,
            messages: [Cloudflare.MconnTelemetryCodedMessage]? = nil
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTunnelsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicTunnelsCollectionResponse.Result
        public let success: Cloudflare.MagicTunnelsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicTunnelsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicTunnelsCollectionResponse.Result,
            success: Cloudflare.MagicTunnelsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicTunnelsCollectionResponse.Success {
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

extension Cloudflare.MagicTunnelsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var greTunnels: [Cloudflare.MagicGreTunnel]?

        public init(greTunnels: [Cloudflare.MagicGreTunnel]? = nil) {
            self.greTunnels = greTunnels
        }
    }
}

extension Cloudflare.MagicTunnelsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCreateGreTunnelResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicGreTunnel
        public let success: Cloudflare.MagicCreateGreTunnelResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicGreTunnel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicGreTunnel, success: Cloudflare.MagicCreateGreTunnelResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicCreateGreTunnelResponse.Success {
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

extension Cloudflare.MagicCreateGreTunnelResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicModifiedTunnelsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicModifiedTunnelsCollectionResponse.Result
        public let success: Cloudflare.MagicModifiedTunnelsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicModifiedTunnelsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicModifiedTunnelsCollectionResponse.Result,
            success: Cloudflare.MagicModifiedTunnelsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicModifiedTunnelsCollectionResponse.Success {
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

extension Cloudflare.MagicModifiedTunnelsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedGreTunnels: [Cloudflare.MagicGreTunnel]?

        public init(modified: Bool? = nil, modifiedGreTunnels: [Cloudflare.MagicGreTunnel]? = nil) {
            self.modified = modified
            self.modifiedGreTunnels = modifiedGreTunnels
        }
    }
}

extension Cloudflare.MagicModifiedTunnelsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTunnelSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicTunnelSingleResponse.Result
        public let success: Cloudflare.MagicTunnelSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicTunnelSingleResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicTunnelSingleResponse.Result,
            success: Cloudflare.MagicTunnelSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicTunnelSingleResponse.Success {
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

extension Cloudflare.MagicTunnelSingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var greTunnel: Cloudflare.MagicGreTunnel?

        public init(greTunnel: Cloudflare.MagicGreTunnel? = nil) {
            self.greTunnel = greTunnel
        }
    }
}

extension Cloudflare.MagicTunnelSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTunnelModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicTunnelModifiedResponse.Result
        public let success: Cloudflare.MagicTunnelModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicTunnelModifiedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicTunnelModifiedResponse.Result,
            success: Cloudflare.MagicTunnelModifiedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicTunnelModifiedResponse.Success {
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

extension Cloudflare.MagicTunnelModifiedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedGreTunnel: Cloudflare.MagicGreTunnel?

        public init(modified: Bool? = nil, modifiedGreTunnel: Cloudflare.MagicGreTunnel? = nil) {
            self.modified = modified
            self.modifiedGreTunnel = modifiedGreTunnel
        }
    }
}

extension Cloudflare.MagicTunnelModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTunnelDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicTunnelDeletedResponse.Result
        public let success: Cloudflare.MagicTunnelDeletedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicTunnelDeletedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicTunnelDeletedResponse.Result,
            success: Cloudflare.MagicTunnelDeletedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicTunnelDeletedResponse.Success {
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

extension Cloudflare.MagicTunnelDeletedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?
        public var deletedGreTunnel: Cloudflare.MagicGreTunnel?

        public init(deleted: Bool? = nil, deletedGreTunnel: Cloudflare.MagicGreTunnel? = nil) {
            self.deleted = deleted
            self.deletedGreTunnel = deletedGreTunnel
        }
    }
}

extension Cloudflare.MagicTunnelDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSchemasTunnelsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSchemasTunnelsCollectionResponse.Result
        public let success: Cloudflare.MagicSchemasTunnelsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSchemasTunnelsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicSchemasTunnelsCollectionResponse.Result,
            success: Cloudflare.MagicSchemasTunnelsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSchemasTunnelsCollectionResponse.Success {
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

extension Cloudflare.MagicSchemasTunnelsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ipsecTunnels: [Cloudflare.MagicIpsecTunnel]?

        public init(ipsecTunnels: [Cloudflare.MagicIpsecTunnel]? = nil) {
            self.ipsecTunnels = ipsecTunnels
        }
    }
}

extension Cloudflare.MagicSchemasTunnelsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSchemasCreateIpsecTunnelResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicIpsecTunnel
        public let success: Cloudflare.MagicSchemasCreateIpsecTunnelResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicIpsecTunnel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicIpsecTunnel, success: Cloudflare.MagicSchemasCreateIpsecTunnelResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSchemasCreateIpsecTunnelResponse.Success {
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

extension Cloudflare.MagicSchemasCreateIpsecTunnelResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSchemasModifiedTunnelsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Result
        public let success: Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Result,
            success: Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Success {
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

extension Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedIpsecTunnels: [Cloudflare.MagicIpsecTunnel]?

        public init(modified: Bool? = nil, modifiedIpsecTunnels: [Cloudflare.MagicIpsecTunnel]? = nil) {
            self.modified = modified
            self.modifiedIpsecTunnels = modifiedIpsecTunnels
        }
    }
}

extension Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSchemasTunnelSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSchemasTunnelSingleResponse.Result
        public let success: Cloudflare.MagicSchemasTunnelSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSchemasTunnelSingleResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicSchemasTunnelSingleResponse.Result,
            success: Cloudflare.MagicSchemasTunnelSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSchemasTunnelSingleResponse.Success {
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

extension Cloudflare.MagicSchemasTunnelSingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ipsecTunnel: Cloudflare.MagicIpsecTunnel?

        public init(ipsecTunnel: Cloudflare.MagicIpsecTunnel? = nil) {
            self.ipsecTunnel = ipsecTunnel
        }
    }
}

extension Cloudflare.MagicSchemasTunnelSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSchemasTunnelModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSchemasTunnelModifiedResponse.Result
        public let success: Cloudflare.MagicSchemasTunnelModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSchemasTunnelModifiedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicSchemasTunnelModifiedResponse.Result,
            success: Cloudflare.MagicSchemasTunnelModifiedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSchemasTunnelModifiedResponse.Success {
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

extension Cloudflare.MagicSchemasTunnelModifiedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedIpsecTunnel: Cloudflare.MagicIpsecTunnel?

        public init(modified: Bool? = nil, modifiedIpsecTunnel: Cloudflare.MagicIpsecTunnel? = nil) {
            self.modified = modified
            self.modifiedIpsecTunnel = modifiedIpsecTunnel
        }
    }
}

extension Cloudflare.MagicSchemasTunnelModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSchemasTunnelDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSchemasTunnelDeletedResponse.Result
        public let success: Cloudflare.MagicSchemasTunnelDeletedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSchemasTunnelDeletedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicSchemasTunnelDeletedResponse.Result,
            success: Cloudflare.MagicSchemasTunnelDeletedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSchemasTunnelDeletedResponse.Success {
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

extension Cloudflare.MagicSchemasTunnelDeletedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?
        public var deletedIpsecTunnel: Cloudflare.MagicIpsecTunnel?

        public init(deleted: Bool? = nil, deletedIpsecTunnel: Cloudflare.MagicIpsecTunnel? = nil) {
            self.deleted = deleted
            self.deletedIpsecTunnel = deletedIpsecTunnel
        }
    }
}

extension Cloudflare.MagicSchemasTunnelDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
