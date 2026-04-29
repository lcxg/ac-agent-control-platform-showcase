# API Flow

## Gateway Init

POST /open/ac/gateway/init

用于网关首次初始化，提交 gatewayCode、initToken、gatewayName、versionNo、localIp、macAddress。

## Gateway Heartbeat

POST /open/ac/gateway/heartbeat

用于网关周期性上报在线状态。

## Pull Tasks

POST /open/ac/gateway/tasks/pull

网关拉取待执行任务。

## Report Task Result

POST /open/ac/gateway/tasks/report

网关回写任务执行结果，包括 success、resultMessage、stdout、stderr、exitCode 和状态回读结果。
