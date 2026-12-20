Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807507;
	b=sf0dSTHBiJpBH9pIW9Ild1R5YOKCcwUtIdASsg55v4g92/YPherX6rIf0pxIosIEuuI3
	 BR0tRFMHwuVyKDLGo/vtdxiJ+WKiwgQ6LVUt9Ow3NUC3UzvFV/1QUw6PDvU4tMLJlJ43Q
	 yiyZ33szLwJxBcKv0Ibq3XBVN1MhE4nwvUr+d0iprJslgdTIZ04oBSLDZoFgUOtN93Ijq
	 YDg/KlP8l3dTYILm4/9QQJDAKmXxDQVCuISKLNILYUcNd75UEVmVRxmJkIZY2UDLnt7mL
	 M7tPx8pyiEKRNZL4xV2CaN3g+OFuvc3RQAByehriI1NaojNyLujVwZ8fUJCw1x/vd7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=nRKxEjk8zuci8vI6xggt4Jhyah3LWpLAUkEa6lzfEIs=;
	b=lm40MV/6zWogPyh42libZ5/hEBFQmLq2V+btP6Bn0rngbP19TMDEjnsOKxLYUnBwinxR
	 p9nBORE+IyIUkdLfBHODxtTz8OmNm5/UP0cwNZPxlmS6cfijRMvsxnDjCQiV0U0som5YJ
	 EJk+NvXGQk2fakz2EJ6Xic+x3gZ+gwcsbfovUIG9B9SGB9f3IUDSOk5f0PONrNIeM3iWc
	 Z64+VVksJobHlK/wZ07Tp5LT58mnuO5IM+MdCKFNU2vy0jZc/wvAlvLmxbTnFGBnHl0Zs
	 KUhTHNs6OFdesVmrxvPSPnZLK+epCvhhFrJQ8/9fO0n3qMMC4UQ74ZQ5IFRYwIXSrRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hUcmz8B/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8575F606A31A
	for <syzbot@lists.linux.dev>; Sun, 20 Dec 2026 22:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUcmz8B/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2187F1F000D9;
	Sun, 20 Dec 2026 22:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807507;
	bh=nRKxEjk8zuci8vI6xggt4Jhyah3LWpLAUkEa6lzfEIs=;
	h=From:To:Cc:Subject:Date;
	b=hUcmz8B/lkrnGV2SAaq9ThV5Cz9n6jVM91zPwZGUg77Rk+4SzovrvwDteaX0tMW41
	 Z6Ck6gVu4OTCRBHByAyP8L8P2UlM0QOkjGQUoIYUfq8TAyAVmqnd7dNPtXhyDU+zBW
	 ZVx4e0TnidnU914C8bn+HpzaW/X04zEaSEoN3cGTTPbab6afFWek2+m0IGX0I0Jr4q
	 qMBxTGfXdo2Jn07e5e50Pa7wO60jhdvI1DeMrg5O1ovGjp90uF3kfUP6bXybq+Ll/w
	 D49Uh+LPrZm/0BdUEqgFATWoxv5UsJ0rO6NVJ/6RjMgtCQ5F72gDrfQOoLmFdM24B/
	 eea5N6kiaRfMg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] bpf: Keep strided bounds consistent in reg_bounds_sync()
Message-ID: <6831584b-e422-483f-a194-97718c1c7f86@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Sun, 20 Dec 2026 22:58:27 +0000 (UTC)

The BPF verifier tracks linear congruence bounds (base and step) on scalar
registers alongside 64-bit intervals (r64), 32-bit intervals (r32), and
known bits (var_off). Previously, reg_bounds_sync() called
__update_bounds_from_step() only once at the end, after synchronizing r64,
r32, and var_off. When a conditional jump such as a 32-bit refinement
across multiple 2^32 windows or a BPF_JSET refinement leaves r32 or var_off
disjoint from base + step * k while r64 remains wider than U32_MAX or not
re-synced against var_off, simulate_both_branches_taken() fails to detect
the empty intersection and does not prune the dead branch. Exploring that
dead branch through a subsequent ALU instruction can shrink r64 or re-sync
bounds and collapse r64 or r32 to an empty interval, triggering a "verifier
bug: REG INVARIANTS VIOLATION (alu): range bounds violation" warning in
reg_bounds_sanity_check().

Factor the three-domain synchronization into __reg_bounds_sync() with early
range_bounds_violation() checks, and guard __update_reg64_bounds() against
an empty r64 before querying reg_umin() and reg_umax() so empty bounds are
never overwritten by ___mark_reg_known(). Update reg_bounds_sync() to
alternate __update_bounds_from_step() and __reg_bounds_sync() for up to two
iterations when step > 1, propagating step-snapped r64 bounds back into r32
and var_off so inconsistent branches are pruned immediately. If
__reg_bounds_sync() collapses the register to a constant, intersect it with
the incoming base and step so an off-stride singleton collapses r64.

If the bounds do not converge within two iterations or none of the
candidate values (r64.base, r64.base + r64.size, or base) simultaneously
satisfies r64, r32, var_off, and base + step * k, reset the stride with
reg_step_reset() so an undetected wide-range dead branch cannot later
collapse r64 or r32 in check_alu_op(). Add regression tests in
tools/testing/selftests/bpf/progs/verifier_bounds_step.c for multi-window
JMP32 and JSET refinements on strided registers.

Fixes: 0892ef2a7ef3 ("bpf: Representation for intervals with steps")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0b46b371ad54412a6e9a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0b46b371ad54412a6e9a
Link: https://syzkaller.appspot.com/ai_job?id=d6a7270e-db96-418f-adcb-bc3295b1124d
To: "Andrii Nakryiko" <andrii@kernel.org>
To: "Alexei Starovoitov" <ast@kernel.org>
To: <bpf@vger.kernel.org>
To: "Daniel Borkmann" <daniel@iogearbox.net>
To: "Eduard Zingerman" <eddyz87@gmail.com>
To: <linux-kselftest@vger.kernel.org>
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
To: "Shuah Khan" <shuah@kernel.org>
Cc: "Emil Tsalapatis" <emil@etsalapatis.com>
Cc: "Ihor Solodrai" <ihor.solodrai@linux.dev>
Cc: "John Fastabend" <john.fastabend@gmail.com>
Cc: "Jiri Olsa" <jolsa@kernel.org>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>
Cc: "Song Liu" <song@kernel.org>
Cc: "Yonghong Song" <yonghong.song@linux.dev>

---
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 85fec1f38..856cf05ea 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -2290,6 +2290,8 @@ static void __update_reg64_bounds(struct bpf_reg_state *reg)
 	bool umin_in_tnum;
 
 	cnum64_intersect_with(&reg->r64, cnum64_from_tnum(reg->var_off));
+	if (cnum64_is_empty(reg->r64))
+		return;
 
 	/* Check if u64 and tnum overlap in a single value */
 	tnum_next = tnum_step(reg->var_off, reg_umin(reg));
@@ -2372,16 +2374,17 @@ static void __update_bounds_from_step(struct bpf_reg_state *reg)
 
 static bool range_bounds_violation(struct bpf_reg_state *reg);
 
-static void reg_bounds_sync(struct bpf_reg_state *reg)
+static void __reg_bounds_sync(struct bpf_reg_state *reg)
 {
-	/* If the input reg_state is invalid, we can exit early */
-	if (range_bounds_violation(reg))
-		return;
 	/* We might have learned new bounds from the var_off. */
 	__update_reg_bounds(reg);
+	if (range_bounds_violation(reg))
+		return;
 	/* We might have learned something about the sign bit. */
 	__reg_deduce_bounds(reg);
 	__reg_deduce_bounds(reg);
+	if (range_bounds_violation(reg))
+		return;
 	/* We might have learned some bits from the bounds. */
 	__reg_bound_offset(reg);
 	/* Intersecting with the old var_off might have improved our bounds
@@ -2389,15 +2392,89 @@ static void reg_bounds_sync(struct bpf_reg_state *reg)
 	 * then new var_off is (0; 0x7f...fc) which improves our umax.
 	 */
 	__update_reg_bounds(reg);
+}
+
+static bool cnum64_eq(struct cnum64 a, struct cnum64 b)
+{
+	return a.base == b.base && a.size == b.size;
+}
+
+static bool cnum32_eq(struct cnum32 a, struct cnum32 b)
+{
+	return a.base == b.base && a.size == b.size;
+}
+
+static bool reg_is_step_witness(const struct bpf_reg_state *reg, u64 val)
+{
+	return cnum64_contains(reg->r64, val) &&
+	       cnum32_contains(reg->r32, (u32)val) &&
+	       (val & ~reg->var_off.mask) == reg->var_off.value &&
+	       imod((s64)val, reg->step) == reg->base;
+}
+
+static bool reg_has_step_witness(const struct bpf_reg_state *reg)
+{
+	return reg_is_step_witness(reg, reg->r64.base) ||
+	       reg_is_step_witness(reg, reg->r64.base + reg->r64.size) ||
+	       reg_is_step_witness(reg, reg->base);
+}
+
+static void reg_bounds_sync(struct bpf_reg_state *reg)
+{
+	struct cnum64 prev_r64;
+	struct cnum32 prev_r32;
+	u16 base = reg->base;
+	u16 step = reg->step;
+	int i;
+
+	/* If the input reg_state is invalid, we can exit early */
+	if (range_bounds_violation(reg))
+		return;
+
+	__reg_bounds_sync(reg);
+
+	for (i = 0; i < 2; i++) {
+		if (range_bounds_violation(reg))
+			return;
+		if (reg->step <= 1) {
+			if (step > 1)
+				reg->r64 = cnum64_intersect_linear(reg->r64, base, step);
+			return;
+		}
+		prev_r64 = reg->r64;
+		prev_r32 = reg->r32;
+		__update_bounds_from_step(reg);
+		if (range_bounds_violation(reg))
+			return;
+		if (cnum64_eq(reg->r64, prev_r64) && cnum32_eq(reg->r32, prev_r32))
+			break;
+		prev_r64 = reg->r64;
+		prev_r32 = reg->r32;
+		__reg_bounds_sync(reg);
+		if (cnum64_eq(reg->r64, prev_r64) && cnum32_eq(reg->r32, prev_r32))
+			break;
+	}
+
+	if (range_bounds_violation(reg))
+		return;
+	if (reg->step <= 1) {
+		if (step > 1)
+			reg->r64 = cnum64_intersect_linear(reg->r64, base, step);
+		return;
+	}
+
 	/*
-	 * Both tnum and base+step define a sequence of points,
-	 * potentially w/o intersection, or intersecting after N
-	 * tnum_step()'s, where N can be large. On the other hand,
-	 * step+base *must* be in sync with r64 in order for
-	 * array traversal logic starting at reg_smin() to be sound.
-	 * Hence, place this as a final step in the reg_bounds_sync().
+	 * Both tnum/r32 and base+step define sequences of points that may
+	 * intersect only after arbitrarily many steps, or have an empty
+	 * intersection when r64 spans multiple 2^32 windows. Keep base+step
+	 * only if bounds converged (so reg_smin() stays on base + step * k
+	 * for btf_struct_access()) and at least one candidate value is a
+	 * concrete witness in all four domains (r64, r32, var_off, base+step);
+	 * otherwise drop the stride so an undetected dead branch cannot later
+	 * collapse r64 or r32 during check_alu_op().
 	 */
-	__update_bounds_from_step(reg);
+	if (i == 2 || !reg_has_step_witness(reg))
+		reg_step_reset(reg);
 }
 
 static bool const_tnum_range_mismatch(struct bpf_reg_state *reg)
diff --git a/tools/testing/selftests/bpf/progs/verifier_bounds_step.c b/tools/testing/selftests/bpf/progs/verifier_bounds_step.c
index d824a5d48..05de400cb 100644
--- a/tools/testing/selftests/bpf/progs/verifier_bounds_step.c
+++ b/tools/testing/selftests/bpf/progs/verifier_bounds_step.c
@@ -541,4 +541,93 @@ l_out_%=:						\
 	: __clobber_all);
 }
 
+/*
+ * Multi-2^32 JMP32 equality refinement with a non-power-of-two stride
+ * (step=426+513) where no value in the range satisfies both w0 == 0x76
+ * and x == 426 (mod 513). Must prune the dead branch (or reset step for
+ * wider ranges) rather than triggering REG INVARIANTS VIOLATION on ALU64.
+ */
+SEC("socket")
+__success __log_level(2)
+__naked void step_jmp32_multi_window_non_pow2(void)
+{
+	asm volatile ("					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 0xffffff;					\
+	r0 *= 513;					\
+	r0 += -87;					\
+	if w0 != 0x76 goto l_wide_%=;			\
+	r0 += -513;					\
+l_wide_%=:						\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 0x3ffffff;				\
+	r0 *= 513;					\
+	r0 += -87;					\
+	if w0 != 0x76 goto l_out_%=;			\
+	r0 += -513;					\
+l_out_%=:						\
+	r0 = 0;						\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+/*
+ * Multi-2^32 JMP32 equality refinement with a power-of-two stride and
+ * non-zero base (step=4+16). __reg_bound_offset() only captures the low
+ * 2 zero bits in var_off, so w0 == 8 is not ruled out by tnum alone.
+ */
+SEC("socket")
+__success __log_level(2)
+__naked void step_jmp32_multi_window_pow2_nonzero_base(void)
+{
+	asm volatile ("					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 0x3fffffff;				\
+	r0 *= 16;					\
+	r0 += 4;					\
+	if w0 != 8 goto l_wide_%=;			\
+	r0 += -16;					\
+l_wide_%=:						\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 0x7fffffff;				\
+	r0 *= 16;					\
+	r0 += 4;					\
+	if w0 != 8 goto l_out_%=;			\
+	r0 += -16;					\
+l_out_%=:						\
+	r0 = 0;						\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+/*
+ * 64-bit JSET single-bit refinement narrows var_off to bit 1 == 1 on a
+ * register with {0, 513} (step=0+513). Must detect the empty intersection
+ * with var_off immediately instead of leaving r64=[513, 513] with bit 1
+ * set in var_off and crashing on the subsequent ALU64 op.
+ */
+SEC("socket")
+__success __log_level(2)
+__naked void step_jset_disjoint_from_line(void)
+{
+	asm volatile ("					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 1;					\
+	r0 *= 513;					\
+	if r0 & 2 goto l_dead_%=;			\
+	goto l_out_%=;					\
+l_dead_%=:						\
+	r0 += 0;					\
+l_out_%=:						\
+	r0 = 0;						\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
