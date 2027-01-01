public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_18
import Cloudflare_Contracts_19
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_5
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Dex {
    public struct WarpChangeEvents: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public var warpChangeEvents: Cloudflare.Path.Account.Dex.WarpChangeEvents { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dex.WarpChangeEvents {
    public func list(
        page: Int64,
        perPage: Int64,
        from: String,
        to: String,
        type: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.TypeValue? = nil,
        toggle: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.Toggle? = nil,
        configName: String? = nil,
        accountName: String? = nil,
        sortOrder: CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery.SortOrder? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Reply.List {
        try await self.contract.accounts.dex.warpChangeEvents.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Dex.WarpChangeEvents.Request.ListQuery(
                page: page,
                perPage: perPage,
                from: from,
                to: to,
                type: type,
                toggle: toggle,
                configName: configName,
                accountName: accountName,
                sortOrder: sortOrder
            )
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Command: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let commandId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public func command(_ commandId: String) -> Cloudflare.Path.Account.Dex.Command { .init(contract: contract, accountId: accountId, commandId: commandId) }
}

extension Cloudflare.Path.Account.Dex.Command {
    public struct Downloads: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let commandId: String
    }
}

extension Cloudflare.Path.Account.Dex.Command {
    public var downloads: Cloudflare.Path.Account.Dex.Command.Downloads { .init(contract: contract, accountId: accountId, commandId: commandId) }
}

extension Cloudflare.Path.Account.Dex.Command {
    public struct Filename: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let commandId: String
        package let filename: String
    }
}

extension Cloudflare.Path.Account.Dex.Command {
    public func filename(_ filename: String) -> Cloudflare.Path.Account.Dex.Command.Filename { .init(contract: contract, accountId: accountId, commandId: commandId, filename: filename) }
}

extension Cloudflare.Path.Account.Dex.Command.Filename {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.dex.commands.downloads.get(accountId: self.accountId, commandId: self.commandId, filename: self.filename).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply.GetHeaders, [Byte]> {
        try await self.contract.accounts.dex.commands.downloads.get(accountId: self.accountId, commandId: self.commandId, filename: self.filename)
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Device: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public func device(_ deviceId: String) -> Cloudflare.Path.Account.Dex.Device { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Dex.Device {
    public struct FleetStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Dex.Device {
    public var fleetStatus: Cloudflare.Path.Account.Dex.Device.FleetStatus { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Dex.Device.FleetStatus {
    public struct Live: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Dex.Device.FleetStatus {
    public var live: Cloudflare.Path.Account.Dex.Device.FleetStatus.Live { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Dex.Device.FleetStatus.Live {
    public func get(sinceMinutes: Double, timeNow: String? = nil, colo: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DigitalExperienceMonitoringDevice {
        try await self.contract.accounts.dex.devices.fleetStatus.live.get(
            accountId: self.accountId,
            deviceId: self.deviceId,
            CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Request.GetQuery(sinceMinutes: sinceMinutes, timeNow: timeNow, colo: colo)
        )
    }
}

extension Cloudflare.Path.Account.Dex.Device.FleetStatus {
    public struct OverTime: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Dex.Device.FleetStatus {
    public var overTime: Cloudflare.Path.Account.Dex.Device.FleetStatus.OverTime { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Dex.Device.FleetStatus.OverTime {
    public func get(
        from: String,
        to: String,
        interval: CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery.Interval,
        colo: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Reply.Get {
        try await self.contract.accounts.dex.devices.fleetStatus.overTime.get(
            accountId: self.accountId,
            deviceId: self.deviceId,
            CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Request.GetQuery(from: from, to: to, interval: interval, colo: colo)
        )
    }
}

extension Cloudflare.Path.Account.Dex.Device {
    public struct Isps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Dex.Device {
    public var isps: Cloudflare.Path.Account.Dex.Device.Isps { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Dex.Device.Isps {
    public func get(
        perPage: Int64,
        page: Int64? = nil,
        cursor: String? = nil,
        sortOrder: CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery.SortOrder? = nil,
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Devices.Isps.Reply.Get {
        try await self.contract.accounts.dex.devices.isps.get(
            accountId: self.accountId,
            deviceId: self.deviceId,
            CloudflareContracts18.Accounts.Dex.Devices.Isps.Request.GetQuery(perPage: perPage, page: page, cursor: cursor, sortOrder: sortOrder, from: from, to: to)
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Notification: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let notificationId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public func notification(_ notificationId: String) -> Cloudflare.Path.Account.Dex.Notification { .init(contract: contract, accountId: accountId, notificationId: notificationId) }
}

extension Cloudflare.Path.Account.Dex.Notification {
    public struct Outcomes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let notificationId: String
    }
}

extension Cloudflare.Path.Account.Dex.Notification {
    public var outcomes: Cloudflare.Path.Account.Dex.Notification.Outcomes { .init(contract: contract, accountId: accountId, notificationId: notificationId) }
}

extension Cloudflare.Path.Account.Dex.Notification.Outcomes {
    public func get(
        perPage: Int64? = nil,
        cursor: String? = nil,
        outcome: CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery.Outcome? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Reply.Get {
        try await self.contract.accounts.dex.notifications.outcomes.get(
            accountId: self.accountId,
            notificationId: self.notificationId,
            CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Request.GetQuery(perPage: perPage, cursor: cursor, outcome: outcome)
        )
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Dex.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Dex.Rule {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Rules.Reply.GetAccountIdRuleId {
        try await self.contract.accounts.dex.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func update(description: String? = nil, match: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Rules.Reply.Update {
        try await self.contract.accounts.dex.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts18.Accounts.Dex.Rules.Request.Update(description: description, match: match, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Rules.Reply.Delete {
        try await self.contract.accounts.dex.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Dex {
    public struct TestResult: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testResultId: String
    }
}

extension Cloudflare.Path.Account.Dex {
    public func testResult(_ testResultId: String) -> Cloudflare.Path.Account.Dex.TestResult { .init(contract: contract, accountId: accountId, testResultId: testResultId) }
}

extension Cloudflare.Path.Account.Dex.TestResult {
    public struct NetworkPath: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let testResultId: String
    }
}

extension Cloudflare.Path.Account.Dex.TestResult {
    public var networkPath: Cloudflare.Path.Account.Dex.TestResult.NetworkPath { .init(contract: contract, accountId: accountId, testResultId: testResultId) }
}

extension Cloudflare.Path.Account.Dex.TestResult.NetworkPath {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Reply.Get {
        try await self.contract.accounts.dex.tracerouteTestResults.networkPath.get(accountId: self.accountId, testResultId: self.testResultId)
    }
}

extension Cloudflare.Path.Account {
    public struct Diagnostics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var diagnostics: Cloudflare.Path.Account.Diagnostics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Diagnostics {
    public struct EndpointHealthchecks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Diagnostics {
    public var endpointHealthchecks: Cloudflare.Path.Account.Diagnostics.EndpointHealthchecks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Diagnostics.EndpointHealthchecks {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseCollection {
        try await self.contract.accounts.diagnostics.endpointHealthchecks.list(accountId: self.accountId)
    }

    public func create(endpoint: String, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseSingle {
        try await self.contract.accounts.diagnostics.endpointHealthchecks.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Create(endpoint: endpoint, name: name)
        )
    }
}

extension Cloudflare.Path.Account.Diagnostics {
    public struct Traceroute: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Diagnostics {
    public var traceroute: Cloudflare.Path.Account.Diagnostics.Traceroute { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Diagnostics.Traceroute {
    public func create(
        targets: [String],
        colos: [String]? = nil,
        options: Cloudflare.MagicTransitOptions? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitTracerouteResponseCollection {
        try await self.contract.accounts.diagnostics.traceroute.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Diagnostics.Traceroute.Request.Create(targets: targets, colos: colos, options: options)
        )
    }
}

extension Cloudflare.Path.Account.Diagnostics {
    public struct EndpointHealthcheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Diagnostics {
    public func endpointHealthcheck(_ id: String) -> Cloudflare.Path.Account.Diagnostics.EndpointHealthcheck { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Diagnostics.EndpointHealthcheck {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseSingle {
        try await self.contract.accounts.diagnostics.endpointHealthchecks.get(accountId: self.accountId, id: self.id)
    }

    public func replace(endpoint: String, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitEndpointHealthCheckResponseSingle {
        try await self.contract.accounts.diagnostics.endpointHealthchecks.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Request.Replace(endpoint: endpoint, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicTransitApiResponseCommon {
        try await self.contract.accounts.diagnostics.endpointHealthchecks.delete(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account {
    public struct Dlp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dlp: Cloudflare.Path.Account.Dlp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp {
    public struct CustomPromptTopics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var customPromptTopics: Cloudflare.Path.Account.Dlp.CustomPromptTopics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.CustomPromptTopics {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.List {
        try await self.contract.accounts.dlp.customPromptTopics.list(accountId: self.accountId)
    }

    public func create(
        enabled: Bool,
        name: String,
        topic: String,
        description: String? = nil,
        profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Create {
        try await self.contract.accounts.dlp.customPromptTopics.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request.Create(enabled: enabled, name: name, topic: topic, description: description, profileId: profileId)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.CustomPromptTopics {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.CustomPromptTopics {
    public func callAsFunction(_ entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.CustomPromptTopics.Item {
        .init(contract: contract, accountId: accountId, entryId: entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.CustomPromptTopics.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Get {
        try await self.contract.accounts.dlp.customPromptTopics.get(accountId: self.accountId, entryId: self.entryId)
    }

    public func replace(enabled: Bool, name: String, topic: String, description: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Replace {
        try await self.contract.accounts.dlp.customPromptTopics.replace(
            accountId: self.accountId,
            entryId: self.entryId,
            CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Request.Replace(enabled: enabled, name: name, topic: topic, description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Reply.Delete {
        try await self.contract.accounts.dlp.customPromptTopics.delete(accountId: self.accountId, entryId: self.entryId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct DataClasses: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var dataClasses: Cloudflare.Path.Account.Dlp.DataClasses { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.DataClasses {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataClasses.Reply.List {
        try await self.contract.accounts.dlp.dataClasses.list(accountId: self.accountId)
    }

    public func create(
        dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        expression: String,
        name: String,
        sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef],
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataClasses.Reply.Create {
        try await self.contract.accounts.dlp.dataClasses.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.DataClasses.Request.Create(dataTags: dataTags, expression: expression, name: name, sensitivityLevels: sensitivityLevels, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct DataTagCategories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var dataTagCategories: Cloudflare.Path.Account.Dlp.DataTagCategories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.DataTagCategories {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.List {
        try await self.contract.accounts.dlp.dataTagCategories.list(accountId: self.accountId)
    }

    public func create(
        name: String,
        description: String? = nil,
        tags: [Cloudflare.DlpNewDataTag]? = nil,
        templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Create {
        try await self.contract.accounts.dlp.dataTagCategories.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request.Create(name: name, description: description, tags: tags, templateId: templateId)
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct DataTagCategoryTemplates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var dataTagCategoryTemplates: Cloudflare.Path.Account.Dlp.DataTagCategoryTemplates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.DataTagCategoryTemplates {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.List {
        try await self.contract.accounts.dlp.dataTagCategoryTemplates.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var datasets: Cloudflare.Path.Account.Dlp.Datasets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Datasets {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Reply.List { try await self.contract.accounts.dlp.datasets.list(accountId: self.accountId) }

    public func create(
        name: String,
        caseSensitive: Bool? = nil,
        description: String? = nil,
        encodingVersion: Int32? = nil,
        secret: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Reply.Create {
        try await self.contract.accounts.dlp.datasets.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Datasets.Request.Create(name: name, caseSensitive: caseSensitive, description: description, encodingVersion: encodingVersion, secret: secret)
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct DocumentFingerprints: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var documentFingerprints: Cloudflare.Path.Account.Dlp.DocumentFingerprints { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.DocumentFingerprints {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.List {
        try await self.contract.accounts.dlp.documentFingerprints.list(accountId: self.accountId)
    }

    public func create(matchPercent: Int32, name: String, description: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Create {
        try await self.contract.accounts.dlp.documentFingerprints.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Create(matchPercent: matchPercent, name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Email: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var email: Cloudflare.Path.Account.Dlp.Email { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Email {
    public struct AccountMapping: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Email {
    public var accountMapping: Cloudflare.Path.Account.Dlp.Email.AccountMapping { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Email.AccountMapping {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Reply.Get {
        try await self.contract.accounts.dlp.email.accountMapping.get(accountId: self.accountId)
    }

    public func create(authRequirements: Cloudflare.DlpAddinAuth) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Reply.Create {
        try await self.contract.accounts.dlp.email.accountMapping.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Request.Create(authRequirements: authRequirements)
        )
    }
}
