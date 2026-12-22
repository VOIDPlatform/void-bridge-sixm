## Getting started

Use a private test community. You need owner access, a trusted server with server-side Lua and HTTPS, and VOID Nexus pairing support. These are preview resources. SixM testing used Lua 5.4 with simulated game functions. Native SixM and FXServer acceptance is pending.

### Installing and pairing

1. Open Server Settings → Game Servers · VOID Nexus → Connect server. Select the matching platform. Use telemetry only unless posting events. One active binding is supported. Rotation replaces prior credentials and clears routes.
2. From Releases extract the bridge into resources. Keep the exact folder name below. For the public package, copy the HTTPS Nexus base shown in VOID 0.14 into private server.cfg. Verify the host before sharing a pairing code. Never use setr or sets.
3. Issue a five-minute code, substitute both placeholders and start only the matching resource.

~~~cfg
set void_api "HTTPS_BASE_ENDING_IN_/v1/nexus/"
set void_pair_code "ONE_USE_CODE"
ensure void_bridge_sixm
~~~

For FiveM replace the last line with **ensure void-bridge**. Remove the code after pairing. Protect server KVP backups as credentials. Confirm a fresh heartbeat in Overview. Revoke from Overview if compromised. Notify players about telemetry before enabling it.

### SixM permissions and script events

Start dependent resources after the bridge. In config.lua grant only the named server resource and event. For example, Void.allow.player_log = {['community.log']=true}. Restart the bridge and dependent scripts. Wait for discovery, then approve the event in Script integrations and route to a private channel with everyone's view denied. Try a template such as {summary}. Reapprove after a version or channel access change.

~~~lua
local b=exports['void_bridge_sixm']
if b:RegisterIntegration({name='Health',version='1.0',events={'community.log'}}) then
  b:SendEvent('community.log',{summary='Health monitor started'})
end
~~~

RegisterIntegration returns a local grant result. SendEvent returns queue admission only. At most 32 pending events and four attempts. Resource shutdown discards queued events. No persistent spool. Use nonempty strings up to 120 bytes without control characters or @. Do not submit secrets.

| Event | Required fields |
|---|---|
| community.log or server.status | summary |
| police.arrest | officer, suspect, reason, department |
| police.duty | officer, department, status |
| application.approved | account, reference |

### FiveM permissions and logging

Set Config.AllowedScripts.health = true for a trusted resource named health. Use exports['void-bridge']:TriggerVoidEvent('health','Started') on the server. This submits a short summary to the activity log. Keep event names within 60 and summaries within 180 characters. Player names are opt-in. Structured SixM routes are separate.

### HTTP reference and error handling

POST JSON to the configured Nexus base. Pair via pair with platform (sixm or fivem) and code. Store the returned key privately. Use Authorization Bearer with that key on heartbeat and events. Heartbeat requires integer playerCount and accepts resources (name and state) and players (id and name). Use the bridge for integration discovery and event identifiers. Heartbeats expire after 45 seconds.

On 401 renew pairing. For 403 check event scope, route and heartbeat. For 422 check field types. On 429 back off and reduce event volume. Check outbound HTTPS and resource startup if no heartbeat appears. Confirm actual routed delivery by reading the staff channel. Activity history is bounded and transient.

### Workflow limits

Webhooks, automations, role synchronisation, whitelisting and remote action execution are unavailable in this release. Application events only report decisions already verified by your adapter. Never use them as access grants.
