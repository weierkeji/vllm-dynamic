# SPDX-License-Identifier: Apache-2.0
import importlib


class SwitchProbe:
    def switch_op(self, op, **kwargs):
        import agentops

        return importlib.reload(agentops).action(self, op, **kwargs)
