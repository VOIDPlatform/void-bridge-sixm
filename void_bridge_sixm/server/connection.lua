local token = GetConvar('void_pair_code','')
local key=GetResourceKvpString('void_key')
local last=GetResourceKvpString('void_last_code')
local exchanging=false
if token==last then token='' end
function Void.request(path,data,done)
 if not Void.api then return done(503) end
 local header={['Content-Type']='application/json'}
 if path~='pair' then
  if not key or token~='' then return done(503) end
  header.Authorization='Bearer '..key
 end
 local settled=false
 local function finish(code,raw)
  if settled then return end
  settled=true
  if code==401 and path~='pair' then key=nil; DeleteResourceKvp('void_key') end
  if code~=200 and code~=204 then print('[VOID] '..path..' returned '..tostring(code)) end
  done(code,raw)
 end
 SetTimeout(12000,function() finish(0) end)
 PerformHttpRequest(Void.api..path,finish,'POST',json.encode(data),header,{followLocation=false})
end
function Void.connected()
 if token=='' then return key~=nil end
 if exchanging then return false end
 exchanging=true
 Void.request('pair',{platform=Void.platform,code=token},function(code,raw)
  exchanging=false
  if code==401 then exchanging=true; print('[VOID] Renew the pairing code and restart the bridge') end
  if code~=200 then return end
  local ok,v=pcall(json.decode,raw)
  if ok and type(v)=='table' and type(v.key)=='string' and v.key:match('^vnx_%x+$') and #v.key==68 then
   key=v.key; SetResourceKvp('void_key',key); SetResourceKvp('void_last_code',token); token=''
   print('[VOID] Paired. Remove the used pairing code from server.cfg.')
  end
 end)
 return false
end
