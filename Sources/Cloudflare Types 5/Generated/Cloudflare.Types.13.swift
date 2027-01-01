public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersExportsReconciliationInfo: Hashable, Sendable, JSON.Coded {
        public var `class`: String
        public var message: String
        public var scenario: Cloudflare.WorkersExportsReconciliationInfo.Scenario
        public var namespaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var referencingScripts: [String]?

        public init(
            class: String,
            message: String,
            scenario: Cloudflare.WorkersExportsReconciliationInfo.Scenario,
            namespaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            referencingScripts: [String]? = nil
        ) {
            self.`class` = `class`
            self.message = message
            self.scenario = scenario
            self.namespaceId = namespaceId
            self.referencingScripts = referencingScripts
        }
    }
}

extension Cloudflare.WorkersExportsReconciliationInfo.Scenario {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code_class_not_in_exports": .codeClassNotInExports
            case "provisioned_class_missing_from_config": .provisionedClassMissingFromConfig
            case "config_export_not_in_code": .configExportNotInCode
            case "config_references_nonexistent_class": .configReferencesNonexistentClass
            case "orphaned_provisioned_namespace": .orphanedProvisionedNamespace
            case "storage_type_mismatch": .storageTypeMismatch
            case "free_tier_requires_sqlite": .freeTierRequiresSqlite
            case "invalid_export": .invalidExport
            case "tombstone_delete_class_still_in_code": .tombstoneDeleteClassStillInCode
            case "tombstone_delete_blocked_by_external_bindings": .tombstoneDeleteBlockedByExternalBindings
            case "tombstone_renamed_to_occupied": .tombstoneRenamedToOccupied
            case "transferred_pending_not_found": .transferredPendingNotFound
            case "transferred_target_missing": .transferredTargetMissing
            case "transferred_target_mismatch": .transferredTargetMismatch
            case "phase_one_transfer_source_missing": .phaseOneTransferSourceMissing
            case "phase_one_transfer_source_namespace_missing": .phaseOneTransferSourceNamespaceMissing
            case "phase_one_transfer_target_class_provisioned": .phaseOneTransferTargetClassProvisioned
            case "phase_one_transfer_after_commit_mismatch": .phaseOneTransferAfterCommitMismatch
            case "phase_one_transfer_duplicate": .phaseOneTransferDuplicate
            case "phase_one_transfer_target_in_dispatch_namespace": .phaseOneTransferTargetInDispatchNamespace
            case "phase_one_transfer_source_in_dispatch_namespace": .phaseOneTransferSourceInDispatchNamespace
            case "transferred_source_in_dispatch_namespace": .transferredSourceInDispatchNamespace
            case "transferred_target_in_dispatch_namespace": .transferredTargetInDispatchNamespace
            case "container_undeclared_reference": .containerUndeclaredReference
            case "container_class_not_durable_object": .containerClassNotDurableObject
            case "container_wiring_inconsistent": .containerWiringInconsistent
            case "container_multiple_durable_objects": .containerMultipleDurableObjects
            case "transfer_container_parity_mismatch": .transferContainerParityMismatch
            case "transfer_container_parity_mismatch_on_commit": .transferContainerParityMismatchOnCommit
            case "tombstone_class_still_in_code": .tombstoneClassStillInCode
            case "stale_tombstone": .staleTombstone
            case "transfer_receive_already_applied": .transferReceiveAlreadyApplied
            case "transfer_receive_cleanup_complete": .transferReceiveCleanupComplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .codeClassNotInExports: "code_class_not_in_exports"
        case .provisionedClassMissingFromConfig: "provisioned_class_missing_from_config"
        case .configExportNotInCode: "config_export_not_in_code"
        case .configReferencesNonexistentClass: "config_references_nonexistent_class"
        case .orphanedProvisionedNamespace: "orphaned_provisioned_namespace"
        case .storageTypeMismatch: "storage_type_mismatch"
        case .freeTierRequiresSqlite: "free_tier_requires_sqlite"
        case .invalidExport: "invalid_export"
        case .tombstoneDeleteClassStillInCode: "tombstone_delete_class_still_in_code"
        case .tombstoneDeleteBlockedByExternalBindings: "tombstone_delete_blocked_by_external_bindings"
        case .tombstoneRenamedToOccupied: "tombstone_renamed_to_occupied"
        case .transferredPendingNotFound: "transferred_pending_not_found"
        case .transferredTargetMissing: "transferred_target_missing"
        case .transferredTargetMismatch: "transferred_target_mismatch"
        case .phaseOneTransferSourceMissing: "phase_one_transfer_source_missing"
        case .phaseOneTransferSourceNamespaceMissing: "phase_one_transfer_source_namespace_missing"
        case .phaseOneTransferTargetClassProvisioned: "phase_one_transfer_target_class_provisioned"
        case .phaseOneTransferAfterCommitMismatch: "phase_one_transfer_after_commit_mismatch"
        case .phaseOneTransferDuplicate: "phase_one_transfer_duplicate"
        case .phaseOneTransferTargetInDispatchNamespace: "phase_one_transfer_target_in_dispatch_namespace"
        case .phaseOneTransferSourceInDispatchNamespace: "phase_one_transfer_source_in_dispatch_namespace"
        case .transferredSourceInDispatchNamespace: "transferred_source_in_dispatch_namespace"
        case .transferredTargetInDispatchNamespace: "transferred_target_in_dispatch_namespace"
        case .containerUndeclaredReference: "container_undeclared_reference"
        case .containerClassNotDurableObject: "container_class_not_durable_object"
        case .containerWiringInconsistent: "container_wiring_inconsistent"
        case .containerMultipleDurableObjects: "container_multiple_durable_objects"
        case .transferContainerParityMismatch: "transfer_container_parity_mismatch"
        case .transferContainerParityMismatchOnCommit: "transfer_container_parity_mismatch_on_commit"
        case .tombstoneClassStillInCode: "tombstone_class_still_in_code"
        case .staleTombstone: "stale_tombstone"
        case .transferReceiveAlreadyApplied: "transfer_receive_already_applied"
        case .transferReceiveCleanupComplete: "transfer_receive_cleanup_complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersExportsReconciliationInfo {
    public enum Scenario: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeClassNotInExports
        case provisionedClassMissingFromConfig
        case configExportNotInCode
        case configReferencesNonexistentClass
        case orphanedProvisionedNamespace
        case storageTypeMismatch
        case freeTierRequiresSqlite
        case invalidExport
        case tombstoneDeleteClassStillInCode
        case tombstoneDeleteBlockedByExternalBindings
        case tombstoneRenamedToOccupied
        case transferredPendingNotFound
        case transferredTargetMissing
        case transferredTargetMismatch
        case phaseOneTransferSourceMissing
        case phaseOneTransferSourceNamespaceMissing
        case phaseOneTransferTargetClassProvisioned
        case phaseOneTransferAfterCommitMismatch
        case phaseOneTransferDuplicate
        case phaseOneTransferTargetInDispatchNamespace
        case phaseOneTransferSourceInDispatchNamespace
        case transferredSourceInDispatchNamespace
        case transferredTargetInDispatchNamespace
        case containerUndeclaredReference
        case containerClassNotDurableObject
        case containerWiringInconsistent
        case containerMultipleDurableObjects
        case transferContainerParityMismatch
        case transferContainerParityMismatchOnCommit
        case tombstoneClassStillInCode
        case staleTombstone
        case transferReceiveAlreadyApplied
        case transferReceiveCleanupComplete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersExportsReconciliationRename: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String

        public init(from: String, to: String) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersExportsReconciliationTransferPending: Hashable, Sendable, JSON.Coded {
        public var `class`: String
        public var from: String

        public init(class: String, from: String) {
            self.`class` = `class`
            self.from = from
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersExportsReconciliationTransfer: Hashable, Sendable, JSON.Coded {
        public var `class`: String
        public let phase: Cloudflare.WorkersExportsReconciliationTransfer.Phase
        public var to: String

        public init(class: String, to: String) {
            self.`class` = `class`
            self.to = to
            self.phase = .committed
        }

        private init(class: String, phase: Cloudflare.WorkersExportsReconciliationTransfer.Phase, to: String) {
            self.`class` = `class`
            self.phase = phase
            self.to = to
        }
    }
}

extension Cloudflare.WorkersExportsReconciliationTransfer.Phase {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersExportsReconciliationTransfer {
    public enum Phase: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case committed
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersExportsReconciliationWarning: Hashable, Sendable, JSON.Coded {
        public var `class`: String
        public var message: String
        public var scenario: Cloudflare.WorkersExportsReconciliationWarning.Scenario
        public var namespaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(class: String, message: String, scenario: Cloudflare.WorkersExportsReconciliationWarning.Scenario, namespaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.`class` = `class`
            self.message = message
            self.scenario = scenario
            self.namespaceId = namespaceId
        }
    }
}

extension Cloudflare.WorkersExportsReconciliationWarning.Scenario {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code_class_not_in_exports": .codeClassNotInExports
            case "provisioned_class_missing_from_config": .provisionedClassMissingFromConfig
            case "config_export_not_in_code": .configExportNotInCode
            case "config_references_nonexistent_class": .configReferencesNonexistentClass
            case "orphaned_provisioned_namespace": .orphanedProvisionedNamespace
            case "storage_type_mismatch": .storageTypeMismatch
            case "free_tier_requires_sqlite": .freeTierRequiresSqlite
            case "invalid_export": .invalidExport
            case "tombstone_delete_class_still_in_code": .tombstoneDeleteClassStillInCode
            case "tombstone_delete_blocked_by_external_bindings": .tombstoneDeleteBlockedByExternalBindings
            case "tombstone_renamed_to_occupied": .tombstoneRenamedToOccupied
            case "transferred_pending_not_found": .transferredPendingNotFound
            case "transferred_target_missing": .transferredTargetMissing
            case "transferred_target_mismatch": .transferredTargetMismatch
            case "phase_one_transfer_source_missing": .phaseOneTransferSourceMissing
            case "phase_one_transfer_source_namespace_missing": .phaseOneTransferSourceNamespaceMissing
            case "phase_one_transfer_target_class_provisioned": .phaseOneTransferTargetClassProvisioned
            case "phase_one_transfer_after_commit_mismatch": .phaseOneTransferAfterCommitMismatch
            case "phase_one_transfer_duplicate": .phaseOneTransferDuplicate
            case "phase_one_transfer_target_in_dispatch_namespace": .phaseOneTransferTargetInDispatchNamespace
            case "phase_one_transfer_source_in_dispatch_namespace": .phaseOneTransferSourceInDispatchNamespace
            case "transferred_source_in_dispatch_namespace": .transferredSourceInDispatchNamespace
            case "transferred_target_in_dispatch_namespace": .transferredTargetInDispatchNamespace
            case "container_undeclared_reference": .containerUndeclaredReference
            case "container_class_not_durable_object": .containerClassNotDurableObject
            case "container_wiring_inconsistent": .containerWiringInconsistent
            case "container_multiple_durable_objects": .containerMultipleDurableObjects
            case "transfer_container_parity_mismatch": .transferContainerParityMismatch
            case "transfer_container_parity_mismatch_on_commit": .transferContainerParityMismatchOnCommit
            case "tombstone_class_still_in_code": .tombstoneClassStillInCode
            case "stale_tombstone": .staleTombstone
            case "transfer_receive_already_applied": .transferReceiveAlreadyApplied
            case "transfer_receive_cleanup_complete": .transferReceiveCleanupComplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .codeClassNotInExports: "code_class_not_in_exports"
        case .provisionedClassMissingFromConfig: "provisioned_class_missing_from_config"
        case .configExportNotInCode: "config_export_not_in_code"
        case .configReferencesNonexistentClass: "config_references_nonexistent_class"
        case .orphanedProvisionedNamespace: "orphaned_provisioned_namespace"
        case .storageTypeMismatch: "storage_type_mismatch"
        case .freeTierRequiresSqlite: "free_tier_requires_sqlite"
        case .invalidExport: "invalid_export"
        case .tombstoneDeleteClassStillInCode: "tombstone_delete_class_still_in_code"
        case .tombstoneDeleteBlockedByExternalBindings: "tombstone_delete_blocked_by_external_bindings"
        case .tombstoneRenamedToOccupied: "tombstone_renamed_to_occupied"
        case .transferredPendingNotFound: "transferred_pending_not_found"
        case .transferredTargetMissing: "transferred_target_missing"
        case .transferredTargetMismatch: "transferred_target_mismatch"
        case .phaseOneTransferSourceMissing: "phase_one_transfer_source_missing"
        case .phaseOneTransferSourceNamespaceMissing: "phase_one_transfer_source_namespace_missing"
        case .phaseOneTransferTargetClassProvisioned: "phase_one_transfer_target_class_provisioned"
        case .phaseOneTransferAfterCommitMismatch: "phase_one_transfer_after_commit_mismatch"
        case .phaseOneTransferDuplicate: "phase_one_transfer_duplicate"
        case .phaseOneTransferTargetInDispatchNamespace: "phase_one_transfer_target_in_dispatch_namespace"
        case .phaseOneTransferSourceInDispatchNamespace: "phase_one_transfer_source_in_dispatch_namespace"
        case .transferredSourceInDispatchNamespace: "transferred_source_in_dispatch_namespace"
        case .transferredTargetInDispatchNamespace: "transferred_target_in_dispatch_namespace"
        case .containerUndeclaredReference: "container_undeclared_reference"
        case .containerClassNotDurableObject: "container_class_not_durable_object"
        case .containerWiringInconsistent: "container_wiring_inconsistent"
        case .containerMultipleDurableObjects: "container_multiple_durable_objects"
        case .transferContainerParityMismatch: "transfer_container_parity_mismatch"
        case .transferContainerParityMismatchOnCommit: "transfer_container_parity_mismatch_on_commit"
        case .tombstoneClassStillInCode: "tombstone_class_still_in_code"
        case .staleTombstone: "stale_tombstone"
        case .transferReceiveAlreadyApplied: "transfer_receive_already_applied"
        case .transferReceiveCleanupComplete: "transfer_receive_cleanup_complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersExportsReconciliationWarning {
    public enum Scenario: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeClassNotInExports
        case provisionedClassMissingFromConfig
        case configExportNotInCode
        case configReferencesNonexistentClass
        case orphanedProvisionedNamespace
        case storageTypeMismatch
        case freeTierRequiresSqlite
        case invalidExport
        case tombstoneDeleteClassStillInCode
        case tombstoneDeleteBlockedByExternalBindings
        case tombstoneRenamedToOccupied
        case transferredPendingNotFound
        case transferredTargetMissing
        case transferredTargetMismatch
        case phaseOneTransferSourceMissing
        case phaseOneTransferSourceNamespaceMissing
        case phaseOneTransferTargetClassProvisioned
        case phaseOneTransferAfterCommitMismatch
        case phaseOneTransferDuplicate
        case phaseOneTransferTargetInDispatchNamespace
        case phaseOneTransferSourceInDispatchNamespace
        case transferredSourceInDispatchNamespace
        case transferredTargetInDispatchNamespace
        case containerUndeclaredReference
        case containerClassNotDurableObject
        case containerWiringInconsistent
        case containerMultipleDurableObjects
        case transferContainerParityMismatch
        case transferContainerParityMismatchOnCommit
        case tombstoneClassStillInCode
        case staleTombstone
        case transferReceiveAlreadyApplied
        case transferReceiveCleanupComplete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersMigrationStep: Hashable, Sendable, JSON.Coded {
        public var deletedClasses: [String]?
        public var newClasses: [String]?
        public var newSqliteClasses: [String]?
        public var renamedClasses: [Cloudflare.WorkersMigrationStep.RenamedClasses]?
        public var transferredClasses: [Cloudflare.WorkersMigrationStep.TransferredClasses]?

        public init(
            deletedClasses: [String]? = nil,
            newClasses: [String]? = nil,
            newSqliteClasses: [String]? = nil,
            renamedClasses: [Cloudflare.WorkersMigrationStep.RenamedClasses]? = nil,
            transferredClasses: [Cloudflare.WorkersMigrationStep.TransferredClasses]? = nil
        ) {
            self.deletedClasses = deletedClasses
            self.newClasses = newClasses
            self.newSqliteClasses = newSqliteClasses
            self.renamedClasses = renamedClasses
            self.transferredClasses = transferredClasses
        }
    }
}

extension Cloudflare.WorkersMigrationStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenamedClasses: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var to: String?

        public init(from: String? = nil, to: String? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare.WorkersMigrationStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferredClasses: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var fromScript: String?
        public var to: String?

        public init(from: String? = nil, fromScript: String? = nil, to: String? = nil) {
            self.from = from
            self.fromScript = fromScript
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TunnelActiveAccountRegion: Hashable, Sendable, JSON.Coded {
        public var regionKey: String?

        public init(regionKey: String? = nil) {
            self.regionKey = regionKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelAccountRegion: Hashable, Sendable, JSON.Coded {
        public var regionKey: String

        public init(regionKey: String) {
            self.regionKey = regionKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRoute: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostname: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var matchType: Cloudflare.TunnelHostnameRoute.MatchType?
        public var tunType: Cloudflare.TunnelHostnameRoute.TunType?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tunnelName: String?

        public init(
            comment: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostname: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            matchType: Cloudflare.TunnelHostnameRoute.MatchType? = nil,
            tunType: Cloudflare.TunnelHostnameRoute.TunType? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tunnelName: String? = nil
        ) {
            self.comment = comment
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.hostname = hostname
            self.id = id
            self.matchType = matchType
            self.tunType = tunType
            self.tunnelId = tunnelId
            self.tunnelName = tunnelName
        }
    }
}

extension Cloudflare.TunnelHostnameRoute.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "suffix": .suffix
            case "exact": .exact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suffix: "suffix"
        case .exact: "exact"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelHostnameRoute.TunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cfd_tunnel": .cfdTunnel
            case "warp_connector": .warpConnector
            case "warp": .warp
            case "magic": .magic
            case "ip_sec": .ipSec
            case "gre": .gre
            case "cni": .cni
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cfdTunnel: "cfd_tunnel"
        case .warpConnector: "warp_connector"
        case .warp: "warp"
        case .magic: "magic"
        case .ipSec: "ip_sec"
        case .gre: "gre"
        case .cni: "cni"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelHostnameRoute {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suffix
        case exact
        case other(String)
    }
}

extension Cloudflare.TunnelHostnameRoute {
    public enum TunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cfdTunnel
        case warpConnector
        case warp
        case magic
        case ipSec
        case gre
        case cni
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSubnetCapacity: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var used: Int64?

        public init(total: Int64? = nil, used: Int64? = nil) {
            self.total = total
            self.used = used
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificates: Hashable, Sendable, JSON.Coded {
        public var certificate: String?
        public var csr: String?
        public var expiresOn: String?
        public var hostnames: [String]?
        public var id: String?
        public var requestType: Cloudflare.TlsCertificatesAndHostnamesCertificates.RequestType?
        public var requestedValidity: Int64?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certificate: String? = nil,
            csr: String? = nil,
            expiresOn: String? = nil,
            hostnames: [String]? = nil,
            id: String? = nil,
            requestType: Cloudflare.TlsCertificatesAndHostnamesCertificates.RequestType? = nil,
            requestedValidity: Int64? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certificate = certificate
            self.csr = csr
            self.expiresOn = expiresOn
            self.hostnames = hostnames
            self.id = id
            self.requestType = requestType
            self.requestedValidity = requestedValidity
            self.revokedAt = revokedAt
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificates.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin-rsa": .originRsa
            case "origin-ecc": .originEcc
            case "keyless-certificate": .keylessCertificate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .originRsa: "origin-rsa"
        case .originEcc: "origin-ecc"
        case .keylessCertificate: "keyless-certificate"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificates {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case originRsa
        case originEcc
        case keylessCertificate
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2Org: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.AaaAuditLogAction?
        public var actor: Cloudflare.AaaAuditLogsV2Org.Actor?
        public var id: String?
        public var organization: Cloudflare.Organization?
        public var raw: Cloudflare.AaaAuditLogRaw?
        public var resource: Cloudflare.Resource2?

        public init(
            action: Cloudflare.AaaAuditLogAction? = nil,
            actor: Cloudflare.AaaAuditLogsV2Org.Actor? = nil,
            id: String? = nil,
            organization: Cloudflare.Organization? = nil,
            raw: Cloudflare.AaaAuditLogRaw? = nil,
            resource: Cloudflare.Resource2? = nil
        ) {
            self.action = action
            self.actor = actor
            self.id = id
            self.organization = organization
            self.raw = raw
            self.resource = resource
        }
    }
}

extension Cloudflare.AaaAuditLogsV2Org.Actor.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "api_key": .apiKey
            case "api_token": .apiToken
            case "dash": .dash
            case "oauth": .oauth
            case "origin_ca_key": .originCaKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .apiKey: "api_key"
        case .apiToken: "api_token"
        case .dash: "dash"
        case .oauth: "oauth"
        case .originCaKey: "origin_ca_key"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaAuditLogsV2Org.Actor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare_admin": .cloudflareAdmin
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflareAdmin: "cloudflare_admin"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaAuditLogsV2Org.Actor {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case apiKey
        case apiToken
        case dash
        case oauth
        case originCaKey
        case other(String)
    }
}

extension Cloudflare.AaaAuditLogsV2Org.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflareAdmin
        case system
        case user
        case other(String)
    }
}

extension Cloudflare.AaaAuditLogsV2Org {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var context: Cloudflare.AaaAuditLogsV2Org.Actor.Context?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var id: String?
        public var ipAddress: String?
        public var tokenId: String?
        public var tokenName: String?
        public var type: Cloudflare.AaaAuditLogsV2Org.Actor.TypeValue?

        public init(
            context: Cloudflare.AaaAuditLogsV2Org.Actor.Context? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            id: String? = nil,
            ipAddress: String? = nil,
            tokenId: String? = nil,
            tokenName: String? = nil,
            type: Cloudflare.AaaAuditLogsV2Org.Actor.TypeValue? = nil
        ) {
            self.context = context
            self.email = email
            self.id = id
            self.ipAddress = ipAddress
            self.tokenId = tokenId
            self.tokenName = tokenName
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomTrustStore: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var issuer: String
        public var signature: String
        public var status: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore.Status
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certificate: String,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            issuer: String,
            signature: String,
            status: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore.Status,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certificate = certificate
            self.expiresOn = expiresOn
            self.id = id
            self.issuer = issuer
            self.signature = signature
            self.status = status
            self.uploadedOn = uploadedOn
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "active": .active
            case "pending_deletion": .pendingDeletion
            case "deleted": .deleted
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .active: "active"
        case .pendingDeletion: "pending_deletion"
        case .deleted: "deleted"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case active
        case pendingDeletion
        case deleted
        case expired
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiBandwidthByColo: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var cached: Int64?
        public var uncached: Int64?

        public init(all: Int64? = nil, cached: Int64? = nil, uncached: Int64? = nil) {
            self.all = all
            self.cached = cached
            self.uncached = uncached
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiRequestsByColo: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var cached: Int64?
        public var country: JSON?
        public var httpStatus: JSON?
        public var uncached: Int64?

        public init(all: Int64? = nil, cached: Int64? = nil, country: JSON? = nil, httpStatus: JSON? = nil, uncached: Int64? = nil) {
            self.all = all
            self.cached = cached
            self.country = country
            self.httpStatus = httpStatus
            self.uncached = uncached
        }
    }
}

extension Cloudflare {
    public enum ZoneAnalyticsApiSince: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Cloudflare.ZoneAnalyticsApiSince {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiThreats: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var country: JSON?
        public var type: JSON?

        public init(all: Int64? = nil, country: JSON? = nil, type: JSON? = nil) {
            self.all = all
            self.country = country
            self.type = type
        }
    }
}

extension Cloudflare {
    public enum ZoneAnalyticsApiUntil: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Cloudflare.ZoneAnalyticsApiUntil {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicCustomScan: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var payload: String?

        public init(id: String? = nil, payload: String? = nil) {
            self.id = id
            self.payload = payload
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicStatus2: Hashable, Sendable, JSON.Coded {
        public var modified: String?
        public var value: String?

        public init(modified: String? = nil, value: String? = nil) {
            self.modified = modified
            self.value = value
        }
    }
}
