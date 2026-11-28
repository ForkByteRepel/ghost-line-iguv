-- NOX HUB | Bootstrap with executor compatibility and clear errors
local compile=loadstring or load
assert(type(compile)=="function","NOX HUB: this executor does not provide loadstring/load.")
local send=request or http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request)
assert(type(send)=="function","NOX HUB: this executor does not support HTTP requests with headers.")
local ok,res=pcall(send,{Url="https://nox-hub-loader.pages.dev/nox",Method="GET",Headers={["X-Nox-Loader"]="nox-loader-v1"}})
assert(ok and type(res)=="table","NOX HUB: loader HTTP request failed: "..tostring(res))
local status=tonumber(res.StatusCode or res.status_code or res.Status or res.status)
local code=res.Body or res.body
assert(status==200 and type(code)=="string" and #code>0,"NOX HUB: could not download the loader. HTTP "..tostring(status))
local chunk,why=compile(code,"NOX HUB loader")
assert(type(chunk)=="function","NOX HUB: loader compilation failed: "..tostring(why))
return chunk(...)
