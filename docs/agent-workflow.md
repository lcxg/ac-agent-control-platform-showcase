# Agent Workflow

## 需求分析 Agent
负责将网吧空调控制需求拆分为门店、区域、网关、设备、PC、规则、任务等模块。

## 后端开发 Agent
负责生成 Spring Boot / RuoYi 模块、Controller、Service、Mapper、DTO、VO 和任务调度逻辑。

## 前端开发 Agent
负责生成 Vue 管理页面，包括网关管理、设备管理、任务日志、PC 管理、规则管理。

## 设备驱动 Agent
负责分析 MIIO、Modbus、485、红外空调伴侣等设备协议，并封装统一控制接口。

## 日志诊断 Agent
负责分析 stdout、stderr、exitCode、设备状态回读失败、签名失败、任务失败等问题。
