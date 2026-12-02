@echo off
chcp 65001 >nul
echo 开始执行 [ %~nx0 ] & title [ %~nx0 ]
echo.

:: 设置代理服务器
set "http_proxy=socks5h://192.168.1.40:10801"
set "https_proxy=%http_proxy%"
set "HTTP_PROXY=%http_proxy%"
set "HTTPS_PROXY=%http_proxy%"

:: 获取时间戳
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH.mm.ss"') do set "timestamp=%%i"

:任务3
echo 启动任务3

:: 目标目录
set "Source1=E:\01.userData\ZhuoMian\工具存档"
set "TargetDIR3=\\192.168.1.120\e\#000-BakDIR\Github仓库\工具存档"
net use "%TargetDIR3%" "qwe123!!0952**" /user:"administrator" /persistent:no > nul 2>&1

echo ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- 
echo 去除 [ %TargetDIR3% ] 的重复文件...
:: rclone dedupe newest  "%TargetDIR3%" --by-hash --log-level ERROR
echo.

echo ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- 
echo 同步 [ %Source1% ] 到 [ %TargetDIR3% ] 开始...
echo. & echo.
rclone sync "%Source1%"  "%TargetDIR3%\01.latest" ^
    --backup-dir         "%TargetDIR3%\02.history\%timestamp%" ^
    --no-update-dir-modtime ^
    --no-update-modtime ^
    --modify-window 2s ^
    --fast-list ^
    --checksum  ^
    --drive-chunk-size 128M ^
    --transfers 4 ^
    --checkers 4 ^
    --copy-links ^
    --exclude "/.git/**" ^
    --exclude "**/.git/**" ^
    --exclude "mihomo_RunLOG.log" ^
    --exclude "**/360/mihomo_log/**" ^
    --exclude "desktop.ini" ^
    --exclude "mihomo_RunLOG.log" ^
    --timeout 10s ^
    --contimeout 10s ^
    --retries 3 ^
    --low-level-retries 3 ^
    --log-level INFO
echo.
echo 同步 [ %Source1% ] 到 [ %TargetDIR3% ] 完成...
timeout /t 1 > NUL
echo. & echo. & echo.
:: --log-level LogLevel  Log level DEBUG|INFO|NOTICE|ERROR (default NOTICE)


:任务4
echo 启动任务4

:: 目标目录
set "Source1=E:\01.userData\ZhuoMian\工具存档"
set "TargetDIR4=E:\01.userData\ZhuoMian\10.同步盘\OneDrive_个人\wutongskype@live.com\OneDrive\06.Github仓库\工具存档"
:: net use "%TargetDIR4%" "qwe123!!0952**" /user:"administrator" /persistent:no > nul 2>&1

:: echo ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- 
:: echo 去除 [ %TargetDIR4% ] 的重复文件...
:: rclone dedupe newest  "%TargetDIR4%" --by-hash --log-level ERROR
:: echo.

echo ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- 
echo 同步 [ %Source1% ] 到 [ %TargetDIR4% ] 开始...
echo. & echo.
rclone sync "%Source1%"  "%TargetDIR4%\01.latest" ^
    --backup-dir         "%TargetDIR4%\02.history\%timestamp%" ^
    --no-update-dir-modtime ^
    --no-update-modtime ^
    --modify-window 2s ^
    --fast-list ^
    --checksum  ^
    --drive-chunk-size 128M ^
    --transfers 4 ^
    --checkers 4 ^
    --copy-links ^
    --exclude "/.git/**" ^
    --exclude "**/.git/**" ^
    --exclude "desktop.ini" ^
    --exclude "mihomo_RunLOG.log" ^
    --exclude "**/360/mihomo_log/**" ^
    --exclude "**/360/#core_and_data/ASN.mmdb" ^
    --exclude "**/360/#core_and_data/cache.db" ^
    --exclude "**/360/#core_and_data/geoip.dat" ^
    --exclude "**/360/#core_and_data/geoip.metadb" ^
    --exclude "**/360/#core_and_data/geosite.dat" ^
    --exclude "**/360/#core_and_data/#mihomo.exe" ^
    --timeout 10s ^
    --contimeout 10s ^
    --retries 3 ^
    --low-level-retries 3 ^
    --log-level INFO
echo.
echo 同步 [ %Source1% ] 到 [ %TargetDIR4% ] 完成...
timeout /t 1 > NUL
echo. & echo. & echo.
:: --log-level LogLevel  Log level DEBUG|INFO|NOTICE|ERROR (default NOTICE)



echo 所有任务都已完成, 10秒后退出脚本...
timeout /t 10 > NUL
exit
:: ---------- 脚本结束分割线 ---------- 脚本结束分割线 ---------- 脚本结束分割线 ---------- 脚本结束分割线 ----------


    --exclude "mihomo_RunLOG.log" ^ 排除特定文件
    --exclude "/.git/**" ^
    --exclude "**/.git/**" ^
    --exclude "desktop.ini" ^
























:: --dedupe-mode interactive        - 如上所示，具有交互性。
:: --dedupe-mode skip               - 删除相同的文件，然后跳过剩余的所有内容。
:: --dedupe-mode first              - 删除重复文件，保留第一个文件。
:: --dedupe-mode newest             - 删除相同文件，保留最新文件。
:: --dedupe-mode oldest             - 删除相同文件，保留最旧的文件。
:: --dedupe-mode largest            - 删除相同的文件，然后保留最大的文件。
:: --dedupe-mode smallest           - 删除相同的文件，然后保留最小的文件。
:: --dedupe-mode rename             - 删除相同文件，然后将剩余文件重命名为不同的名称。
:: --dedupe-mode list               - 仅列出重复的目录和文件，不做任何更改。

:任务1
echo 启动任务1

:: 目标目录
set "Source1=E:\01.userData\ZhuoMian\工具存档"
set "TargetDIR1=GD-MiaoSKY-YG:\Github仓库\工具存档"

echo ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- 
echo 去除 [ %TargetDIR1% ] 的重复文件...
:: rclone dedupe newest  "%TargetDIR1%" --by-hash --log-level ERROR
echo.

echo 同步 [ %Source1% ] 到 [ %TargetDIR1% ] 开始...
echo. & echo.
rclone sync "%Source1%"  "%TargetDIR1%\01.latest" ^
    --backup-dir         "%TargetDIR1%\02.history\%timestamp%" ^
    --no-update-dir-modtime ^
    --no-update-modtime ^
    --modify-window 2s ^
    --fast-list ^
    --checksum  ^
    --drive-chunk-size 16M ^
    --transfers 4 ^
    --checkers 4 ^
    --copy-links ^
    --exclude ".git/**" ^
    --exclude "**/.git/**" ^
    --exclude "/排除特定文件1_位于根目录中的" ^
    --exclude "**/排除特定文件2_位于子目录中的" ^
    --exclude "*.log 排除某种特定文件类型" ^
    --exclude "desktop.ini" ^
    --timeout 120s ^
    --contimeout 120s ^
    --retries 5 ^
    --low-level-retries 5 ^
    --log-level INFO
echo.
echo 同步 [ %Source1% ] 到 [ %TargetDIR1% ] 完成...
timeout /t 1 > NUL
echo. & echo. & echo.
:: --log-level LogLevel  Log level DEBUG|INFO|NOTICE|ERROR (default NOTICE)




:任务2
echo 启动任务2

:: 目标目录
set "Source1=E:\01.userData\ZhuoMian\工具存档"
set "TargetDIR2=OD-LiveSkype:\06.Github仓库\工具存档"

echo ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- 
echo 去除 [ %TargetDIR2% ] 的重复文件...
:: rclone dedupe newest  "%TargetDIR2%" --by-hash --log-level ERROR
echo.

echo 同步 [ %Source1% ] 到 [ %TargetDIR2% ] 开始...
echo. & echo.
rclone sync "%Source1%"  "%TargetDIR2%\01.latest" ^
    --backup-dir         "%TargetDIR2%\02.history\%timestamp%" ^
    --no-update-dir-modtime ^
    --no-update-modtime ^
    --modify-window 2s ^
    --fast-list ^
    --checksum  ^
    --drive-chunk-size 16M ^
    --transfers 4 ^
    --checkers 4 ^
    --copy-links ^
    --exclude ".git/**" ^
    --exclude "**/.git/**" ^
    --exclude "/排除特定文件1_位于根目录中的" ^
    --exclude "**/排除特定文件2_位于子目录中的" ^
    --exclude "*.log 排除某种特定文件类型" ^
    --exclude "desktop.ini" ^
    --timeout 120s ^
    --contimeout 120s ^
    --retries 5 ^
    --low-level-retries 5 ^
    --log-level INFO
echo.
echo 同步 [ %Source1% ] 到 [ %TargetDIR2% ] 完成...
timeout /t 1 > NUL
echo. & echo. & echo.
:: --log-level LogLevel  Log level DEBUG|INFO|NOTICE|ERROR (default NOTICE)








