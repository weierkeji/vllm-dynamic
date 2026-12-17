# vllm-dynamic

在单机 8 张 H200 上研究 GLM-5.3-Flash 的在线 Prefill 并行度切换，比较一组 PCP8+DCP8 和两组 PCP4+DCP4 的双向交接。

实验以 vLLM 0.32.0 的 GLM 适配环境为基础。仓库只发布实验扩展、复核程序和脱敏测量值。运行推理需要另备兼容环境、模型与有权使用的负载。请在隔离且可信的本机环境中使用实验控制接口。

通过 [Pull requests](https://github.com/weierkeji/vllm-dynamic/pulls) 按编号查看基线、逐项优化和汇总。各项以对应的前置分支为基础，保留对照与局限。
