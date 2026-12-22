-- Keep permission grants local to trusted server scripts.
Void = {platform='sixm', allow={}, registry={}, queue={}, api=GetConvar('void_api','')}
-- Example grants, disabled by default
-- Void.allow.police_events = {['police.arrest']=true,['police.duty']=true}
-- Void.allow.server_status = {['server.status']=true}
-- Void.allow.community_logs = {['community.log']=true}
-- Void.allow.application_approval = {['application.approved']=true}
-- Void.allow.player_log = {['community.log']=true}
-- Void.allow.resource_health = {['community.log']=true}

if not Void.api:match('^https://[%w%.%-]+/v1/nexus/$') then Void.api=nil;error('Set void_api to the trusted HTTPS Nexus base') end
