function Void.grant(resource,event)
 return type(resource)=='string' and Void.schema[event]~=nil and Void.allow[resource]~=nil and Void.allow[resource][event]==true
end
