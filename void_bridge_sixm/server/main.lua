if not (json and json.encode and json.decode and PerformHttpRequest and GetInvokingResource) then
 print('[VOID] Required server runtime capabilities missing');return
end
CreateThread(function()
 local tick=0
 while true do
  if Void.connected() then
   if tick%4==0 then Void.pulse() elseif Void.healthy then Void.flush() end
   tick=tick+1
  end
  Wait(4000)
 end
end)
