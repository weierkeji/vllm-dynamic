# vllm-dynamic

在单机 8 张 H200 上研究 GLM-5.3-Flash 的在线 Prefill 并行度切换，比较一组 PCP8+DCP8 和两组 PCP4+DCP4 的双向交接。

实验以 vLLM 0.32.0 的 GLM 适配环境为基础。仓库只发布实验扩展、复核程序和脱敏测量值。运行推理需要另备兼容环境、模型与有权使用的负载。请在隔离且可信的本机环境中使用实验控制接口。

通过 [Pull requests](https://github.com/weierkeji/vllm-dynamic/pulls) 按编号查看基线、逐项优化和汇总。各项以对应的前置分支为基础，保留对照与局限。

## 实验总览

- [逐项结果和审阅入口](RESULTS.md) 包括三种批量、两个方向的恢复时间、迁移与全窗发送、单卡峰值和增量。
- [108 个工况](matrix.csv) 与 [102 组比较](comparisons.csv) 可直接下载分析。各阶段的 [逐卡及逐请求数据](results/) 保留配对、异常和对照标识。
- [运行要求](RUN.md) 说明在线脚本使用的环境。只复核历史数据可在 Python 3.12 虚拟环境中执行 `.venv/bin/python -B summary.py --check`。

审阅时可沿主线从 [#1](https://github.com/weierkeji/vllm-dynamic/pull/1) 读至 [#13](https://github.com/weierkeji/vllm-dynamic/pull/13)，再读 [#15](https://github.com/weierkeji/vllm-dynamic/pull/15) 至 [#18](https://github.com/weierkeji/vllm-dynamic/pull/18)。[#14](https://github.com/weierkeji/vllm-dynamic/pull/14) 从 #13 独立分出，只作整批延后清理的对照。
