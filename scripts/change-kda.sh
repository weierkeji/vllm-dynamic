#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: Copyright contributors to the vLLM project

set -eu
f="$WORK/release/vllm/models/glm5next/common/kda.py"
test ! -L "$f"
test -f "$f"
grep -q 'self.tp_rank, self.tp_size = self.kda_pcp_group.rank_in_group, size' "$f"
sed -i '/self.tp_rank, self.tp_size = self.kda_pcp_group.rank_in_group, size/c\
            from mixed_layout import head_rank\
            self.tp_rank = head_rank(size, self.kda_pcp_group.rank_in_group)\
            self.tp_size = size' "$f"
