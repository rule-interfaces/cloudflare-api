public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySingleResponse3: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewaySingleResponse3.Success
        public var result: Cloudflare.ZeroTrustGatewayLocations?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayLocations? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewaySingleResponse3.Success,
            result: Cloudflare.ZeroTrustGatewayLocations?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySingleResponse3.Success {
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

extension Cloudflare.ZeroTrustGatewaySingleResponse3 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerSnapshotsLatestGetSuccess: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var result: Cloudflare.MconnTelemetryCustomerSnapshotsLatestGetResult
        public var errors: [Cloudflare.MconnTelemetryCodedMessage]?
        public var messages: [Cloudflare.MconnTelemetryCodedMessage]?

        public init(
            success: Bool,
            result: Cloudflare.MconnTelemetryCustomerSnapshotsLatestGetResult,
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
    public struct ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse.Success
        public var result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResult

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResult
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse.Success,
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse.Success
        public var result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse.Success,
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
