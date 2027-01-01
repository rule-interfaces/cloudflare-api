public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_40
public import Cloudflare_Contracts_41
public import Cloudflare_Contracts_42
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Cloudflare.Path.Zone.Ruleset {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public var rules: Cloudflare.Path.Zone.Ruleset.Rules { .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Zone.Ruleset.Rules {
    public func create(
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        position: CloudflareContracts40.Zones.Rulesets.Rules.Request.Create.Position? = nil,
        action: CloudflareContracts40.Zones.Rulesets.Rules.Request.Create.Action? = nil,
        actionParameters: CloudflareContracts40.Zones.Rulesets.Rules.Request.Create.ActionParameters? = nil,
        categories: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
        expression: String? = nil,
        id: String? = nil,
        logging: Cloudflare.RulesetsRuleLogging? = nil,
        ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Rules.Reply.Create {
        try await self.contract.zones.rulesets.rules.create(
            zoneId: self.zoneId,
            rulesetId: self.rulesetId,
            CloudflareContracts40.Zones.Rulesets.Rules.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts40.Zones.Rulesets.Rules.Request.Create(
                lastUpdated: lastUpdated,
                version: version,
                position: position,
                action: action,
                actionParameters: actionParameters,
                categories: categories,
                description: description,
                enabled: enabled,
                exposedCredentialCheck: exposedCredentialCheck,
                expression: expression,
                id: id,
                logging: logging,
                ratelimit: ratelimit,
                ref: ref
            )
        )
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public var versions: Cloudflare.Path.Zone.Ruleset.Versions { .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Zone.Ruleset.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Versions.Reply.List {
        try await self.contract.zones.rulesets.versions.list(zoneId: self.zoneId, rulesetId: self.rulesetId)
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.Ruleset.Rule { .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.Ruleset.Rule {
    public func update(
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        position: CloudflareContracts40.Zones.Rulesets.Rules.Request.Update.Position? = nil,
        action: CloudflareContracts40.Zones.Rulesets.Rules.Request.Update.Action? = nil,
        actionParameters: CloudflareContracts40.Zones.Rulesets.Rules.Request.Update.ActionParameters? = nil,
        categories: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
        expression: String? = nil,
        id: String? = nil,
        logging: Cloudflare.RulesetsRuleLogging? = nil,
        ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Rules.Reply.Update {
        try await self.contract.zones.rulesets.rules.update(
            zoneId: self.zoneId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts40.Zones.Rulesets.Rules.Request.UpdateQuery(dryRun: dryRun),
            CloudflareContracts40.Zones.Rulesets.Rules.Request.Update(
                lastUpdated: lastUpdated,
                version: version,
                position: position,
                action: action,
                actionParameters: actionParameters,
                categories: categories,
                description: description,
                enabled: enabled,
                exposedCredentialCheck: exposedCredentialCheck,
                expression: expression,
                id: id,
                logging: logging,
                ratelimit: ratelimit,
                ref: ref
            )
        )
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Rules.Reply.Delete {
        try await self.contract.zones.rulesets.rules.delete(
            zoneId: self.zoneId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts40.Zones.Rulesets.Rules.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public struct RulesetVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Zone.Ruleset {
    public func rulesetVersion(_ rulesetVersion: String) -> Cloudflare.Path.Zone.Ruleset.RulesetVersion {
        .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId, rulesetVersion: rulesetVersion)
    }
}

extension Cloudflare.Path.Zone.Ruleset.RulesetVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Versions.Reply.Get {
        try await self.contract.zones.rulesets.versions.get(zoneId: self.zoneId, rulesetId: self.rulesetId, rulesetVersion: self.rulesetVersion)
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.zones.rulesets.versions.delete(
            zoneId: self.zoneId,
            rulesetId: self.rulesetId,
            rulesetVersion: self.rulesetVersion,
            CloudflareContracts40.Zones.Rulesets.Versions.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Zone.Ruleset.RulesetVersion {
    public struct ByTag: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Zone.Ruleset.RulesetVersion {
    public var byTag: Cloudflare.Path.Zone.Ruleset.RulesetVersion.ByTag { .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId, rulesetVersion: rulesetVersion) }
}

extension Cloudflare.Path.Zone.Ruleset.RulesetVersion {
    public struct RuleTag: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
        package let rulesetVersion: String
        package let ruleTag: String
    }
}

extension Cloudflare.Path.Zone.Ruleset.RulesetVersion {
    public func ruleTag(_ ruleTag: String) -> Cloudflare.Path.Zone.Ruleset.RulesetVersion.RuleTag {
        .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId, rulesetVersion: rulesetVersion, ruleTag: ruleTag)
    }
}

extension Cloudflare.Path.Zone.Ruleset.RulesetVersion.RuleTag {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Versions.ByTag.Reply.Get {
        try await self.contract.zones.rulesets.versions.byTag.get(zoneId: self.zoneId, rulesetId: self.rulesetId, rulesetVersion: self.rulesetVersion, ruleTag: self.ruleTag)
    }
}

extension Cloudflare.Path.Zone {
    public struct Setting: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let settingId: String
    }
}

extension Cloudflare.Path.Zone {
    public func setting(_ settingId: String) -> Cloudflare.Path.Zone.Setting { .init(contract: contract, zoneId: zoneId, settingId: settingId) }
}

extension Cloudflare.Path.Zone.Setting {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Reply.Get { try await self.contract.zones.settings.get(zoneId: self.zoneId, settingId: self.settingId) }

    public func update(_ request: Cloudflare.ZonesZoneSettingsSingleRequest) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Reply.UpdateZoneIdSettingId {
        try await self.contract.zones.settings.update(zoneId: self.zoneId, settingId: self.settingId, request)
    }
}

extension Cloudflare.Path.Zone {
    public struct Snippet: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let snippetName: String
    }
}

extension Cloudflare.Path.Zone {
    public func snippet(_ snippetName: String) -> Cloudflare.Path.Zone.Snippet { .init(contract: contract, zoneId: zoneId, snippetName: snippetName) }
}

extension Cloudflare.Path.Zone.Snippet {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.Get {
        try await self.contract.zones.snippets.get(zoneId: self.zoneId, snippetName: self.snippetName)
    }

    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts41.Zones.Snippets.Request.Replace.Values.Metadata>,
        additional: [String: [String]] = [:]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.Replace {
        try await self.contract.zones.snippets.replace(
            zoneId: self.zoneId,
            snippetName: self.snippetName,
            CloudflareContracts41.Zones.Snippets.Request.Replace(metadata: metadata, additional: additional)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.Reply.Delete {
        try await self.contract.zones.snippets.delete(zoneId: self.zoneId, snippetName: self.snippetName)
    }
}

extension Cloudflare.Path.Zone.Snippet {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let snippetName: String
    }
}

extension Cloudflare.Path.Zone.Snippet {
    public var content: Cloudflare.Path.Zone.Snippet.Content { .init(contract: contract, zoneId: zoneId, snippetName: snippetName) }
}

extension Cloudflare.Path.Zone.Snippet.Content {
    public func get() async throws(Cloudflare.Failure) -> [Byte] { try await self.contract.zones.snippets.content.get(zoneId: self.zoneId, snippetName: self.snippetName).body }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts41.Zones.Snippets.Content.Reply.GetHeaders, [Byte]> {
        try await self.contract.zones.snippets.content.get(zoneId: self.zoneId, snippetName: self.snippetName)
    }
}

extension Cloudflare.Path.Zone {
    public struct WaitingRoom: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
    }
}

extension Cloudflare.Path.Zone {
    public func waitingRoom(_ waitingRoomId: String) -> Cloudflare.Path.Zone.WaitingRoom { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId) }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse {
        try await self.contract.zones.waitingRooms.get(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId)
    }

    public func replace(
        host: String,
        name: String,
        newUsersPerMinute: Int64,
        totalActiveUsers: Int64,
        additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Replace.AdditionalRoutes]? = nil,
        cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
        cookieSuffix: String? = nil,
        customPageHtml: String? = nil,
        defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.DefaultTemplateLanguage? = nil,
        description: String? = nil,
        disableSessionRenewal: Bool? = nil,
        enabledOriginCommands: [String]? = nil,
        jsonResponseEnabled: Bool? = nil,
        path: String? = nil,
        queueAll: Bool? = nil,
        queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.QueueingMethod? = nil,
        queueingStatusCode: Int64? = nil,
        sessionDuration: Int64? = nil,
        suspended: Bool? = nil,
        turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileAction? = nil,
        turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse {
        try await self.contract.zones.waitingRooms.replace(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            CloudflareContracts42.Zones.WaitingRooms.Request.Replace(
                host: host,
                name: name,
                newUsersPerMinute: newUsersPerMinute,
                totalActiveUsers: totalActiveUsers,
                additionalRoutes: additionalRoutes,
                cookieAttributes: cookieAttributes,
                cookieSuffix: cookieSuffix,
                customPageHtml: customPageHtml,
                defaultTemplateLanguage: defaultTemplateLanguage,
                description: description,
                disableSessionRenewal: disableSessionRenewal,
                enabledOriginCommands: enabledOriginCommands,
                jsonResponseEnabled: jsonResponseEnabled,
                path: path,
                queueAll: queueAll,
                queueingMethod: queueingMethod,
                queueingStatusCode: queueingStatusCode,
                sessionDuration: sessionDuration,
                suspended: suspended,
                turnstileAction: turnstileAction,
                turnstileMode: turnstileMode
            )
        )
    }

    public func update(
        host: String,
        name: String,
        newUsersPerMinute: Int64,
        totalActiveUsers: Int64,
        additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Update.AdditionalRoutes]? = nil,
        cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
        cookieSuffix: String? = nil,
        customPageHtml: String? = nil,
        defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Update.DefaultTemplateLanguage? = nil,
        description: String? = nil,
        disableSessionRenewal: Bool? = nil,
        enabledOriginCommands: [String]? = nil,
        jsonResponseEnabled: Bool? = nil,
        path: String? = nil,
        queueAll: Bool? = nil,
        queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Update.QueueingMethod? = nil,
        queueingStatusCode: Int64? = nil,
        sessionDuration: Int64? = nil,
        suspended: Bool? = nil,
        turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileAction? = nil,
        turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse {
        try await self.contract.zones.waitingRooms.update(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            CloudflareContracts42.Zones.WaitingRooms.Request.Update(
                host: host,
                name: name,
                newUsersPerMinute: newUsersPerMinute,
                totalActiveUsers: totalActiveUsers,
                additionalRoutes: additionalRoutes,
                cookieAttributes: cookieAttributes,
                cookieSuffix: cookieSuffix,
                customPageHtml: customPageHtml,
                defaultTemplateLanguage: defaultTemplateLanguage,
                description: description,
                disableSessionRenewal: disableSessionRenewal,
                enabledOriginCommands: enabledOriginCommands,
                jsonResponseEnabled: jsonResponseEnabled,
                path: path,
                queueAll: queueAll,
                queueingMethod: queueingMethod,
                queueingStatusCode: queueingStatusCode,
                sessionDuration: sessionDuration,
                suspended: suspended,
                turnstileAction: turnstileAction,
                turnstileMode: turnstileMode
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomWaitingRoomIdResponse {
        try await self.contract.zones.waitingRooms.delete(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId)
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public var events: Cloudflare.Path.Zone.WaitingRoom.Events { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId) }
}

extension Cloudflare.Path.Zone.WaitingRoom.Events {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponseCollection {
        try await self.contract.zones.waitingRooms.events.list(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            CloudflareContracts42.Zones.WaitingRooms.Events.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        eventEndTime: String,
        eventStartTime: String,
        name: String,
        customPageHtml: String? = nil,
        description: String? = nil,
        disableSessionRenewal: Bool? = nil,
        newUsersPerMinute: Int64? = nil,
        prequeueStartTime: String? = nil,
        queueingMethod: String? = nil,
        sessionDuration: Int64? = nil,
        shuffleAtEventStart: Bool? = nil,
        suspended: Bool? = nil,
        totalActiveUsers: Int64? = nil,
        turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileAction? = nil,
        turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse {
        try await self.contract.zones.waitingRooms.events.create(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create(
                eventEndTime: eventEndTime,
                eventStartTime: eventStartTime,
                name: name,
                customPageHtml: customPageHtml,
                description: description,
                disableSessionRenewal: disableSessionRenewal,
                newUsersPerMinute: newUsersPerMinute,
                prequeueStartTime: prequeueStartTime,
                queueingMethod: queueingMethod,
                sessionDuration: sessionDuration,
                shuffleAtEventStart: shuffleAtEventStart,
                suspended: suspended,
                totalActiveUsers: totalActiveUsers,
                turnstileAction: turnstileAction,
                turnstileMode: turnstileMode
            )
        )
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public var rules: Cloudflare.Path.Zone.WaitingRoom.Rules { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId) }
}

extension Cloudflare.Path.Zone.WaitingRoom.Rules {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection {
        try await self.contract.zones.waitingRooms.rules.list(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId)
    }

    public func create(expression: String, description: String? = nil, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection {
        try await self.contract.zones.waitingRooms.rules.create(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create(expression: expression, description: description, enabled: enabled)
        )
    }

    public func replace(_ request: [Cloudflare.WaitingroomCreateRule]) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection {
        try await self.contract.zones.waitingRooms.rules.replace(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId, request)
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public var status: Cloudflare.Path.Zone.WaitingRoom.Status { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId) }
}

extension Cloudflare.Path.Zone.WaitingRoom.Status {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomStatusResponse {
        try await self.contract.zones.waitingRooms.status.get(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId)
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public struct Event: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public func event(_ eventId: String) -> Cloudflare.Path.Zone.WaitingRoom.Event { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId, eventId: eventId) }
}

extension Cloudflare.Path.Zone.WaitingRoom.Event {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse {
        try await self.contract.zones.waitingRooms.events.get(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId, eventId: self.eventId)
    }

    public func replace(
        eventEndTime: String,
        eventStartTime: String,
        name: String,
        customPageHtml: String? = nil,
        description: String? = nil,
        disableSessionRenewal: Bool? = nil,
        newUsersPerMinute: Int64? = nil,
        prequeueStartTime: String? = nil,
        queueingMethod: String? = nil,
        sessionDuration: Int64? = nil,
        shuffleAtEventStart: Bool? = nil,
        suspended: Bool? = nil,
        totalActiveUsers: Int64? = nil,
        turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileAction? = nil,
        turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse {
        try await self.contract.zones.waitingRooms.events.replace(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            eventId: self.eventId,
            CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace(
                eventEndTime: eventEndTime,
                eventStartTime: eventStartTime,
                name: name,
                customPageHtml: customPageHtml,
                description: description,
                disableSessionRenewal: disableSessionRenewal,
                newUsersPerMinute: newUsersPerMinute,
                prequeueStartTime: prequeueStartTime,
                queueingMethod: queueingMethod,
                sessionDuration: sessionDuration,
                shuffleAtEventStart: shuffleAtEventStart,
                suspended: suspended,
                totalActiveUsers: totalActiveUsers,
                turnstileAction: turnstileAction,
                turnstileMode: turnstileMode
            )
        )
    }

    public func update(
        eventEndTime: String,
        eventStartTime: String,
        name: String,
        customPageHtml: String? = nil,
        description: String? = nil,
        disableSessionRenewal: Bool? = nil,
        newUsersPerMinute: Int64? = nil,
        prequeueStartTime: String? = nil,
        queueingMethod: String? = nil,
        sessionDuration: Int64? = nil,
        shuffleAtEventStart: Bool? = nil,
        suspended: Bool? = nil,
        totalActiveUsers: Int64? = nil,
        turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileAction? = nil,
        turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse {
        try await self.contract.zones.waitingRooms.events.update(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            eventId: self.eventId,
            CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update(
                eventEndTime: eventEndTime,
                eventStartTime: eventStartTime,
                name: name,
                customPageHtml: customPageHtml,
                description: description,
                disableSessionRenewal: disableSessionRenewal,
                newUsersPerMinute: newUsersPerMinute,
                prequeueStartTime: prequeueStartTime,
                queueingMethod: queueingMethod,
                sessionDuration: sessionDuration,
                shuffleAtEventStart: shuffleAtEventStart,
                suspended: suspended,
                totalActiveUsers: totalActiveUsers,
                turnstileAction: turnstileAction,
                turnstileMode: turnstileMode
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventIdResponse {
        try await self.contract.zones.waitingRooms.events.delete(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId, eventId: self.eventId)
    }
}

extension Cloudflare.Path.Zone.WaitingRoom.Event {
    public struct Details: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRoom.Event {
    public var details: Cloudflare.Path.Zone.WaitingRoom.Event.Details { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId, eventId: eventId) }
}

extension Cloudflare.Path.Zone.WaitingRoom.Event.Details {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventDetailsResponse {
        try await self.contract.zones.waitingRooms.events.details.get(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId, eventId: self.eventId)
    }
}
