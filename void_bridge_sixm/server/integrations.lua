exports('RegisterIntegration',function(spec)
 local source=GetInvokingResource()
 if not source or not Void.allow[source] or type(spec)~='table' or not Void.valid(spec.name) or not Void.valid(spec.version) then return false end
 if type(spec.events)~='table' or #spec.events<1 or #spec.events>8 then return false end
 local events={}
 for _,event in ipairs(spec.events) do
  if not Void.grant(source,event) then return false end
  events[#events+1]=event
 end
 local n=0
 for _ in pairs(Void.registry) do n=n+1 end
 if n>=20 and not Void.registry[source] then return false end
 Void.registry[source]={name=spec.name,resource=source,version=spec.version,events=events}
 return true
end)
AddEventHandler('onResourceStop',function(name) Void.registry[name]=nil; for i=#Void.queue,1,-1 do if Void.queue[i].resource==name then table.remove(Void.queue,i) end end end)
