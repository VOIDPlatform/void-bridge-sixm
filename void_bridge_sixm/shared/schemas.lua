Void.schema={
 ['police.arrest']={'officer','suspect','reason','department'},
 ['police.duty']={'officer','department','status'},
 ['community.log']={'summary'}, ['server.status']={'summary'},
 ['application.approved']={'account','reference'}
}
function Void.valid(s)
 return type(s)=='string' and #s<=120 and s:find('%S')~=nil and not s:find('[%c@]')
end
