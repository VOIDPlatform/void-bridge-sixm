function Void.pulse()
 local resources,integrations={},{}
 for i=0,math.min(GetNumResources(),200)-1 do
  local name=GetResourceByFindIndex(i)
  if name then resources[#resources+1]={name=name,state=GetResourceState(name)} end
 end
 for _,entry in pairs(Void.registry) do integrations[#integrations+1]=entry end
 local players=GetPlayers()
 if type(players)~='table' then print('[VOID] Player API unavailable');return end
 Void.request('heartbeat',{playerCount=#players,resources=resources,integrations=integrations},function(status)
  Void.healthy=status==200
 end)
end
