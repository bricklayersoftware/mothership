SET outpath=C:\ProgramData\uwjh\mothership

IF EXIST %outpath% (
    goto :pbconfig
)

set PublishKey=pub-c-bd83b994-1964-4760-9bf2-142ceadf7f66
set SubscribeKey=sub-c-62ba6c3d-b786-4be3-a033-e472ab227774
set pub_channel=clientid_88992233_JS_client
set rec_channel=clientid_88992233_JS_client
set UUID=pscdp.relay.pubnub.ps1
set baseUrl=ps.pndsn.com

echo PublishKey=%PublishKey% > %outpath%
echo SubscribeKey=%SubscribeKey% >> %outpath%
echo pub_channel=%pub_channel% >> %outpath%
echo rec_channel=%rec_channel% >> %outpath%
echo UUID=%UUID% >> %outpath%
echo baseUrl=%baseUrl% >> %outpath%

goto :skippbconfig

:pbconfig

for /f "tokens=2 delims==" %%i in ('type %outpath% ^| findstr PublishKey') do set "PublishKey=%%i"
for /f "tokens=2 delims==" %%i in ('type %outpath% ^| findstr SubscribeKey') do set "SubscribeKey=%%i"
for /f "tokens=2 delims==" %%i in ('type %outpath% ^| findstr pub_channel') do set "pub_channel=%%i"
for /f "tokens=2 delims==" %%i in ('type %outpath% ^| findstr rec_channel') do set "rec_channel=%%i"
for /f "tokens=2 delims==" %%i in ('type %outpath% ^| findstr UUID') do set "UUID=%%i"
for /f "tokens=2 delims==" %%i in ('type %outpath% ^| findstr baseUrl') do set "baseUrl=%%i"

 
set "PublishKey=%PublishKey: =%"
set "SubscribeKey=%SubscribeKey: =%"
set "pub_channel=%pub_channel: =%"
set "rec_channel=%rec_channel: =%"
set "UUID=%UUID: =%"
set "baseUrl=%baseUrl: =%"

:skippbconfig

set TimeToken=0
set receiveUrl=https://%baseUrl%/v2/subscribe/%SubscribeKey%/%rec_channel%/0/0?uuid=%UUID%
set publishUrl=https://%baseUrl%/publish/%PublishKey%/%SubscribeKey%/0/%pub_channel%/0

set content_type="Content-Type: application/json; charset=UTF-8"

:POLL_LOOP

curl -v -N --keepalive-time 30 -m 310 --connect-timeout 15 "%receiveUrl%^&tt=%TimeToken%" > C:\ProgramData\uwjh\curl.out
type C:\ProgramData\uwjh\curl.out

type curl.out | jq-windows-amd64.exe -r ".t.t" > C:\ProgramData\uwjh\timetoken

set /p TimeToken=<C:\ProgramData\uwjh\timetoken


timeout /t 1 /nobreak >nul
goto POLL_LOOP


for /l %%i in (1, 1, 100) do (
    echo Request %%i

    curl -v -X POST %publishUrl% -H %content_type% -d "{ \"key1\": \"value1\", \"key2\": \"value2\" }"
    
    timeout /t 5 /nobreak >nul
)

