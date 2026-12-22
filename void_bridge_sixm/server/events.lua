local serial=GetResourceKvpInt('void_sequence') or 0
local busy=false
exports('SendEvent',function(name,data)
 local caller=GetInvokingResource()
 local registered=Void.registry[caller]
 if not registered or not Void.grant(caller,name) or type(data)~='table' or #Void.queue>=32 then return false end
 local found=false
 for _,k in ipairs(registered.events) do if k==name then found=true end end
 if not found then return false end
 local clean={}
 for _,field in ipairs(Void.schema[name]) do
  if not Void.valid(data[field]) then return false end
  clean[field]=data[field]
 end
 serial=serial+1; SetResourceKvpInt('void_sequence',serial)
 table.insert(Void.queue,{event=name,data=clean,id=tostring(serial),resource=caller,version=registered.version})
 return true
end)
function Void.flush()
 if busy or #Void.queue==0 then return end
 local entry=Void.queue[1]
 local registered=Void.registry[entry.resource]
 local current=false
 if registered then for _,event in ipairs(registered.events) do if event==entry.event and registered.version==entry.version then current=true end end end
 if not current or not Void.grant(entry.resource,entry.event) then table.remove(Void.queue,1);return end
 busy=true
 Void.request('events',{event=entry.event,data=entry.data,id=entry.id,resource=entry.resource},function(status)
  busy=false
  if Void.queue[1]~=entry then return end
  entry.retries=(entry.retries or 0)+1
  if status==401 then Void.queue={};return end
  if entry.retries>=4 or (status>0 and status<500 and status~=429) then table.remove(Void.queue,1) end
 end)
end
