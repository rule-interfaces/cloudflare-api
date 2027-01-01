public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_4
public import Cloudflare_Contracts_18
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Account.Devices {
    public struct Registration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let registrationId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public func registration(_ registrationId: String) -> Cloudflare.Path.Account.Devices.Registration { .init(contract: contract, accountId: accountId, registrationId: registrationId) }
}

extension Cloudflare.Path.Account.Devices.Registration {
    public func get(include: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Registrations.Reply.Get {
        try await self.contract.accounts.devices.registrations.get(
            accountId: self.accountId,
            registrationId: self.registrationId,
            CloudflareContracts18.Accounts.Devices.Registrations.Request.GetQuery(include: include)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeviceReply {
        try await self.contract.accounts.devices.registrations.delete(accountId: self.accountId, registrationId: self.registrationId)
    }
}

extension Cloudflare.Path.Account.Devices.Registration {
    public struct OverrideCodes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let registrationId: String
    }
}

extension Cloudflare.Path.Account.Devices.Registration {
    public var overrideCodes: Cloudflare.Path.Account.Devices.Registration.OverrideCodes { .init(contract: contract, accountId: accountId, registrationId: registrationId) }
}

extension Cloudflare.Path.Account.Devices.Registration.OverrideCodes {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Reply.Get {
        try await self.contract.accounts.devices.registrations.overrideCodes.get(accountId: self.accountId, registrationId: self.registrationId)
    }
}

extension Cloudflare.Path.Account {
    public struct Dex: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dex: Cloudflare.Path.Account.Dex { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex {
    public struct Colos: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var colos: Cloudflare.Path.Account.Dex.Colos { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Colos {
    public func list(
        from: String,
        to: String,
        sortBy: CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Colos.Reply.List {
        try await self.contract.accounts.dex.colos.list(accountId: self.accountId, CloudflareContracts18.Accounts.Dex.Colos.Request.ListQuery(from: from, to: to, sortBy: sortBy))
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Commands: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var commands: Cloudflare.Path.Account.Dex.Commands { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Commands {
    public func get(
        page: Int64,
        perPage: Int64,
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deviceId: String? = nil,
        userEmail: String? = nil,
        commandType: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.CommandType? = nil,
        status: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Reply.Get {
        try await self.contract.accounts.dex.commands.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery(
                page: page,
                perPage: perPage,
                from: from,
                to: to,
                deviceId: deviceId,
                userEmail: userEmail,
                commandType: commandType,
                status: status
            )
        )
    }

    public func create(commands: [CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands]) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Reply.Create {
        try await self.contract.accounts.dex.commands.create(accountId: self.accountId, CloudflareContracts18.Accounts.Dex.Commands.Request.Create(commands: commands))
    }
}

extension Cloudflare.Path.Account.Dex.Commands {
    public struct Devices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.Commands {
    public var devices: Cloudflare.Path.Account.Dex.Commands.Devices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Commands.Devices {
    public func get(page: Int64, perPage: Int64, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Devices.Reply.Get {
        try await self.contract.accounts.dex.commands.devices.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Commands.Devices.Request.GetQuery(page: page, perPage: perPage, search: search)
        )
    }
}

extension Cloudflare.Path.Account.Dex.Commands {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.Commands {
    public var quota: Cloudflare.Path.Account.Dex.Commands.Quota { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Commands.Quota {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get {
        try await self.contract.accounts.dex.commands.quota.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Devices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var devices: Cloudflare.Path.Account.Dex.Devices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Devices {
    public struct DexTests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.Devices {
    public var dexTests: Cloudflare.Path.Account.Dex.Devices.DexTests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Devices.DexTests {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        testName: String? = nil,
        kind: CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery.Kind? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexResponseCollection {
        try await self.contract.accounts.dex.devices.dexTests.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.ListQuery(page: page, perPage: perPage, testName: testName, kind: kind)
        )
    }

    public func create(
        data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData,
        enabled: Bool,
        interval: String,
        name: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]? = nil,
        targeted: Bool? = nil,
        testId: String? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexSingleResponse {
        try await self.contract.accounts.dex.devices.dexTests.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.Create(
                data: data,
                enabled: enabled,
                interval: interval,
                name: name,
                created: created,
                description: description,
                targetPolicies: targetPolicies,
                targeted: targeted,
                testId: testId,
                updated: updated
            )
        )
    }
}

extension Cloudflare.Path.Account.Dex.Devices {
    public struct DexTest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dexTestId: String
    }
}

extension Cloudflare.Path.Account.Dex.Devices {
    public func dexTest(_ dexTestId: String) -> Cloudflare.Path.Account.Dex.Devices.DexTest { .init(contract: contract, accountId: accountId, dexTestId: dexTestId) }
}

extension Cloudflare.Path.Account.Dex.Devices.DexTest {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexSingleResponse {
        try await self.contract.accounts.dex.devices.dexTests.get(accountId: self.accountId, dexTestId: self.dexTestId)
    }

    public func replace(
        data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData,
        enabled: Bool,
        interval: String,
        name: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]? = nil,
        targeted: Bool? = nil,
        testId: String? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexSingleResponse {
        try await self.contract.accounts.dex.devices.dexTests.replace(
            accountId: self.accountId,
            dexTestId: self.dexTestId,
            CloudflareContracts18.Accounts.Dex.Devices.DexTests.Request.Replace(
                data: data,
                enabled: enabled,
                interval: interval,
                name: name,
                created: created,
                description: description,
                targetPolicies: targetPolicies,
                targeted: targeted,
                testId: testId,
                updated: updated
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection {
        try await self.contract.accounts.dex.devices.dexTests.delete(accountId: self.accountId, dexTestId: self.dexTestId)
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct FleetStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var fleetStatus: Cloudflare.Path.Account.Dex.FleetStatus { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.FleetStatus {
    public struct Devices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.FleetStatus {
    public var devices: Cloudflare.Path.Account.Dex.FleetStatus.Devices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.FleetStatus.Devices {
    public func list(
        to: String,
        from: String,
        page: Int64,
        perPage: Int64,
        sortBy: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.SortBy? = nil,
        colo: String? = nil,
        deviceId: String? = nil,
        mode: String? = nil,
        status: String? = nil,
        platform: String? = nil,
        version: String? = nil,
        source: CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery.Source? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringFleetStatusDevicesResponse {
        try await self.contract.accounts.dex.fleetStatus.devices.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.Request.ListQuery(
                to: to,
                from: from,
                page: page,
                perPage: perPage,
                sortBy: sortBy,
                colo: colo,
                deviceId: deviceId,
                mode: mode,
                status: status,
                platform: platform,
                version: version,
                source: source
            )
        )
    }
}

extension Cloudflare.Path.Account.Dex.FleetStatus {
    public struct Live: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.FleetStatus {
    public var live: Cloudflare.Path.Account.Dex.FleetStatus.Live { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.FleetStatus.Live {
    public func get(sinceMinutes: Double) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringFleetStatusLiveResponse {
        try await self.contract.accounts.dex.fleetStatus.live.get(accountId: self.accountId, CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Request.GetQuery(sinceMinutes: sinceMinutes))
    }
}

extension Cloudflare.Path.Account.Dex.FleetStatus {
    public struct OverTime: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.FleetStatus {
    public var overTime: Cloudflare.Path.Account.Dex.FleetStatus.OverTime { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.FleetStatus.OverTime {
    public func get(to: String, from: String, colo: String? = nil, deviceId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringFleetStatusOverTimeResponse {
        try await self.contract.accounts.dex.fleetStatus.overTime.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Request.GetQuery(to: to, from: from, colo: colo, deviceId: deviceId)
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct HttpTests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var httpTests: Cloudflare.Path.Account.Dex.HttpTests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.HttpTests {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testId: String
    }
}

extension Cloudflare.Path.Account.Dex.HttpTests {
    public func callAsFunction(_ testId: String) -> Cloudflare.Path.Account.Dex.HttpTests.Item { .init(contract: contract, accountId: accountId, testId: testId) }
}

extension Cloudflare.Path.Account.Dex.HttpTests.Item {
    public func get(
        from: String,
        to: String,
        interval: CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery.Interval,
        deviceId: [String]? = nil,
        colo: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.HttpTests.Reply.Get {
        try await self.contract.accounts.dex.httpTests.get(
            accountId: self.accountId,
            testId: self.testId,
            CloudflareContracts18.Accounts.Dex.HttpTests.Request.GetQuery(from: from, to: to, interval: interval, deviceId: deviceId, colo: colo)
        )
    }
}

extension Cloudflare.Path.Account.Dex.HttpTests.Item {
    public struct Percentiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testId: String
    }
}

extension Cloudflare.Path.Account.Dex.HttpTests.Item {
    public var percentiles: Cloudflare.Path.Account.Dex.HttpTests.Item.Percentiles { .init(contract: contract, accountId: accountId, testId: testId) }
}

extension Cloudflare.Path.Account.Dex.HttpTests.Item.Percentiles {
    public func get(from: String, to: String, deviceId: [String]? = nil, colo: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Reply.Get {
        try await self.contract.accounts.dex.httpTests.percentiles.get(
            accountId: self.accountId,
            testId: self.testId,
            CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Request.GetQuery(from: from, to: to, deviceId: deviceId, colo: colo)
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Notifications: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var notifications: Cloudflare.Path.Account.Dex.Notifications { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Notifications {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scope: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Scope? = nil,
        status: CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Notifications.Reply.Get {
        try await self.contract.accounts.dex.notifications.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Notifications.Request.GetQuery(page: page, perPage: perPage, search: search, from: from, to: to, scope: scope, status: status)
        )
    }

    public func create(
        message: String,
        title: String,
        registrationIds: [String]? = nil,
        supportUrl: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Notifications.Reply.Create {
        try await self.contract.accounts.dex.notifications.create(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Notifications.Request.Create(message: message, title: title, registrationIds: registrationIds, supportUrl: supportUrl)
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var rules: Cloudflare.Path.Account.Dex.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Rules {
    public func get(
        page: Int64,
        perPage: Int64,
        sortOrder: CloudflareContracts18.Accounts.Dex.Rules.Request.GetAccountIdQuery.SortOrder? = nil,
        sortBy: CloudflareContracts18.Accounts.Dex.Rules.Request.GetAccountIdQuery.SortBy? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Rules.Reply.GetAccountIdQuery {
        try await self.contract.accounts.dex.rules.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Rules.Request.GetAccountIdQuery(page: page, perPage: perPage, sortOrder: sortOrder, sortBy: sortBy, name: name)
        )
    }

    public func create(match: String, name: String, description: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Rules.Reply.Create {
        try await self.contract.accounts.dex.rules.create(accountId: self.accountId, CloudflareContracts18.Accounts.Dex.Rules.Request.Create(match: match, name: name, description: description))
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Tests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var tests: Cloudflare.Path.Account.Dex.Tests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Tests {
    public struct Overview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.Tests {
    public var overview: Cloudflare.Path.Account.Dex.Tests.Overview { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Tests.Overview {
    public func get(
        colo: String? = nil,
        testName: String? = nil,
        deviceId: [String]? = nil,
        registrationId: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        kind: CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery.Kind? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Tests.Overview.Reply.Get {
        try await self.contract.accounts.dex.tests.overview.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Tests.Overview.Request.GetQuery(
                colo: colo,
                testName: testName,
                deviceId: deviceId,
                registrationId: registrationId,
                page: page,
                perPage: perPage,
                kind: kind
            )
        )
    }
}

extension Cloudflare.Path.Account.Dex.Tests {
    public struct UniqueDevices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex.Tests {
    public var uniqueDevices: Cloudflare.Path.Account.Dex.Tests.UniqueDevices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.Tests.UniqueDevices {
    public func get(testName: String? = nil, deviceId: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Reply.Get {
        try await self.contract.accounts.dex.tests.uniqueDevices.get(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Request.GetQuery(testName: testName, deviceId: deviceId)
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct TracerouteTestResults: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var tracerouteTestResults: Cloudflare.Path.Account.Dex.TracerouteTestResults { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex {
    public struct TracerouteTests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var tracerouteTests: Cloudflare.Path.Account.Dex.TracerouteTests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testId: String
    }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests {
    public func callAsFunction(_ testId: String) -> Cloudflare.Path.Account.Dex.TracerouteTests.Item { .init(contract: contract, accountId: accountId, testId: testId) }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item {
    public func get(
        from: String,
        to: String,
        interval: CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery.Interval,
        deviceId: [String]? = nil,
        colo: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTests.Reply.Get {
        try await self.contract.accounts.dex.tracerouteTests.get(
            accountId: self.accountId,
            testId: self.testId,
            CloudflareContracts18.Accounts.Dex.TracerouteTests.Request.GetQuery(from: from, to: to, interval: interval, deviceId: deviceId, colo: colo)
        )
    }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item {
    public struct NetworkPath: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testId: String
    }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item {
    public var networkPath: Cloudflare.Path.Account.Dex.TracerouteTests.Item.NetworkPath { .init(contract: contract, accountId: accountId, testId: testId) }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item.NetworkPath {
    public func get(
        deviceId: String,
        from: String,
        to: String,
        interval: CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery.Interval
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Reply.Get {
        try await self.contract.accounts.dex.tracerouteTests.networkPath.get(
            accountId: self.accountId,
            testId: self.testId,
            CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Request.GetQuery(deviceId: deviceId, from: from, to: to, interval: interval)
        )
    }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item {
    public struct Percentiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testId: String
    }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item {
    public var percentiles: Cloudflare.Path.Account.Dex.TracerouteTests.Item.Percentiles { .init(contract: contract, accountId: accountId, testId: testId) }
}

extension Cloudflare.Path.Account.Dex.TracerouteTests.Item.Percentiles {
    public func get(
        from: String,
        to: String,
        deviceId: [String]? = nil,
        colo: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Reply.Get {
        try await self.contract.accounts.dex.tracerouteTests.percentiles.get(
            accountId: self.accountId,
            testId: self.testId,
            CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Request.GetQuery(from: from, to: to, deviceId: deviceId, colo: colo)
        )
    }
}
