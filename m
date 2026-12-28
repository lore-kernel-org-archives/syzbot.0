Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488128;
	b=E6HT18YjjRWHyqTdfR48j0QfvwISHrj5w8tFncHtRxFAFDFh4bOWx3iuwGpc1GQvs3QT
	 zjTHYT1j3VZF6dJ5K1V3t5eBS8DX54zZIzmt2WKyYugIJO4frzv+2UWC9OjmYQlb0hsDx
	 HPjN4XsdfMUpTNXfArgMoGDiC/LMTfnaOlyc8npyYTtXvZDUSpUekf82F6rtPP/ju8mkE
	 P2wsU1stwPruCz2VpcPD04S2N7J2XUO0/Mh6d0vYNl+X96nEWCI4x+nb/R5DfUrJ9tqRQ
	 xeREAQHbF7hhGVwX3jRQKvf6MBtVBgHNHTqaSYWjRoG4do2GaUthSK3YmK8dd/Fx6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Uu+m7NBxtX6LX9QEKoDaaQJvHF3QiBFFud87hus7lYA=;
	b=XxY98iPJXcOQe1f0P2illFZdl+PcOvZHSr8oS/X/F1vZl28xRhGQlmF1fGPLvZBBWT5N
	 Y9/g+bice1gV9rXb8E1n+dDNe5x/r/APTnu3YYxn1iPx3gXuMxJ5PYFr9m2eLnVkjrE4f
	 h3HhS0WeHP7dfBOLKtyLQEJTMGQ8I+YmUMC+jQGPB4VnEkB7c+kKv0s2aQ+9ARZjBZKFE
	 bsEMSofhIIYGN5dhCwi5FVQ6s6EP9TIcnM8cMyXBHa2X52x+WpJPWS1xA487slSn0jDYy
	 L++UZOKluNGEWdFEJbHAPyaj8VAg5PitBv2ZQTQdh9rDs1X7n/hrlUTdQT8a6Sfw+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6AoVtGY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1184F606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 20:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6AoVtGY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AC5191F000D9;
	Mon, 28 Dec 2026 20:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488127;
	bh=Uu+m7NBxtX6LX9QEKoDaaQJvHF3QiBFFud87hus7lYA=;
	h=From:To:Cc:Subject:Date;
	b=G6AoVtGYAKEcJnTkCEFBztO5NkLx8f8eHR+FDhsH+RrBIGbx+sCe6EBtGvwT3uJCS
	 mpBS9V1peyjT05e5GqWkPFEFBQeK5M0gDjStbggTDVB4gxzW5iwI160FpYU7UmafOr
	 HSQAyHq1JUB5tD+OzT/+hs5jsJYSIxa1VDfYQlUgFqhKzN7/wRYfVUigIbUWIPBB2r
	 kVAbn5GsgBe2a1Q9TT/6AZMmQRj0d9piEL8nRGrbCb/+98JOYX+tzLHFr95nSXul3A
	 uXjVATt8BS5zu1PGGmhk9jacrwdX2J43xMdvZQB56xpXuaSBcoBnKWApyIn8wi8eu6
	 KuljfBXocsF5w==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v11] net/sched: taprio: avoid hrtimer stalls in advance_sched()
Message-ID: <66f3970a-21b1-4cec-aa88-54b06003bbb1@mail.kernel.org>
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
Date: Mon, 28 Dec 2026 20:02:07 +0000 (UTC)

In taprio software mode (when full offload and txtime-assist are not
enabled), schedule advancement is driven in software by an hrtimer running
advance_sched(). The minimum allowed duration for schedule entries is
bounded only by length_to_duration(q, ETH_ZLEN). For high link speeds or
small picos_per_byte, this allows entry intervals or cycle_time to be
configured to extremely small values.

When entry intervals or cycle_time are shorter than the time required to
execute the timer callback, the newly calculated expiration time is in the
past. Consequently, the hrtimer subsystem repeatedly and immediately
re-invokes advance_sched() in hardirq context, starving the CPU and
triggering RCU stalls.

Keep existing accepted schedule semantics unchanged and handle overdue
timers directly in advance_sched() instead of adding a fixed minimum
interval floor. Factor out taprio_start_first_entry(),
taprio_advance_one_entry(), and taprio_set_entry_state() so schedule
initialization, single-step advancement, and pending schedule switches all
compute gate close times, end_time, and budgets consistently. Guard
advance_sched() against !oper, an empty entry list, or non-positive
cycle_time by returning HRTIMER_NORESTART. Also return false in
should_change_schedules() when !oper, treat entry->end_time >=
oper->cycle_end_time as a cycle restart in should_restart_cycle(), and
clamp first->end_time to cycle in setup_first_end_time().

After the initial step, sample now with taprio_get_time(q). If end_time is
not after now, call taprio_fast_forward_sched(), which switches to an admin
schedule whose base time has arrived, calls taprio_sync_sched_to_time() to
advance full cycles via div64_u64() and locate the entry ending after now,
re-syncs once if should_change_schedules() triggers, and updates the entry
state. Re-sample now after that schedule-size- and overdue-time-scaled
work; if end_time is still not after now, call taprio_advance_to_future(),
which uses taprio_sync_sched_bounded() to scan at most
TAPRIO_MAX_BOUNDED_STEPS (16) entries starting from the previous entry
offset when applicable (or the start of the cycle). If no entry ends after
now within that bound or the cycle ends, it advances directly to the first
entry of the next cycle (starting at the current cycle_end_time, which is
already after now), and re-syncs the new schedule with
taprio_sync_sched_bounded() if should_change_schedules() triggers before
updating the entry state. Publish q->current_entry via rcu_assign_pointer()
and arm q->advance_timer via hrtimer_set_expires() together under
q->current_entry_lock so the published entry state and timer expiry remain
coherent.

Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+14c6ac6811273526cfa5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=14c6ac6811273526cfa5
Link: https://syzkaller.appspot.com/ai_job?id=615487fa-4d00-4df9-b1b7-2175461bd76c
To: "David S. Miller" <davem@davemloft.net>
To: "Eric Dumazet" <edumazet@google.com>
To: "Jamal Hadi Salim" <jhs@mojatatu.com>
To: "Jiri Pirko" <jiri@resnulli.us>
To: "Jakub Kicinski" <kuba@kernel.org>
To: <netdev@vger.kernel.org>
To: "Paolo Abeni" <pabeni@redhat.com>
To: "Vinicius Costa Gomes" <vinicius.gomes@intel.com>
Cc: "Simon Horman" <horms@kernel.org>
Cc: <linux-kernel@vger.kernel.org>

---
v11:
- Removed the 10 us software-mode minimum interval floor
(TAPRIO_MIN_SW_INTERVAL_NS and taprio_min_interval()) to preserve existing
accepted schedule semantics.
- Removed unrelated changes to parse_taprio_schedule(), packet
txtime/validation paths, offload and tc helper signatures, taprio_change()
staging/rollback, and taprio_destroy().
- Replaced the pre-fast-forward 32-step loop in advance_sched() with
taprio_fast_forward_sched() followed by a re-sampled check and bounded
fallback (taprio_advance_to_future() and taprio_sync_sched_bounded(),
capped at TAPRIO_MAX_BOUNDED_STEPS = 16) that advances to the start of the
next cycle to ensure a future expiry.
- Factored out taprio_start_first_entry(), moved taprio_set_entry_state()
from taprio_sync_sched_to_time() into taprio_fast_forward_sched(), and
propagated cur_start across helpers so published entry state stays coherent
with the rearm expiry.
- Extended the advance_sched() guard to also return HRTIMER_NORESTART when
oper->entries is empty or oper->cycle_time <= 0.

v10:
- Removed the post-fast-forward entry advance step, fallback
schedule-switch check, and expiration time clamping from advance_sched().
- Updated the commit message to reflect the simplified fast-forward path
and remove claims of guaranteed CPU progress, packet service, or a future
timer deadline at requeue.
https://lore.kernel.org/all/63944aed-bb99-44dd-932b-f1e9195c9c45@mail.kernel.org/T/

v9:
- Simplified the late-expiration fallback path in advance_sched() to check for a pending schedule change before a single clamp-and-state-update step, removing the redundant second clamp block.
- Updated the commit description to remove claims about performing only a single schedule scan during fast-forward and unconditionally preventing immediate hrtimer re-invocation or interrupt loops.
https://lore.kernel.org/all/df96cce6-0703-48d8-97cc-3e384f57560c@mail.kernel.org/T/

v8:
- Narrow the commit description regarding future timer expiry guarantees.
- Factor out schedule synchronization into taprio_sync_sched_to_time() and re-check expiration against current time in the fallback path.
- Add error checking for netdev_set_num_tc() and roll back offload and traffic classes on error in taprio_change().
- Use qopt_tc_map_to_queue_mask() when mqprio is configured instead of querying device queue mapping.
https://lore.kernel.org/all/6cd197ad-5fe2-4a2d-abd6-6a9903ac14d8@mail.kernel.org/T/

v7:
- In advance_sched(), removed loops around and inside taprio_fast_forward_sched() to bound entry list scanning to a single pass.
- In advance_sched(), guaranteed strictly future timer rearming by clamping expiration to taprio_min_interval() ahead of current time if fast-forwarding still produces a past timestamp.
- In taprio_change(), deferred modifying netdev traffic classes until after offload setup succeeds, avoiding netdev state rollback on error.
- Passed num_tc explicitly to taprio_calculate_gate_durations() and taprio_update_queue_max_sdu(), and passed mqprio to taprio_enable_offload().
- In taprio_destroy(), only reset netdev traffic classes if a schedule was active.
- Fixed should_restart_cycle() to check if end_time is greater than or equal to cycle_end_time.
https://lore.kernel.org/all/dab7733a-1093-4eca-a7a7-3b62f5bd05a7@mail.kernel.org/T/

v6:
- Factor out entry gate close time and budget calculation into taprio_set_entry_state().
- Correctly compute entry start and end times on initial run and schedule switch in advance_sched().
- Loop taprio_fast_forward_sched() when expiry is in the past and remove the artificial interval clamp.
- Set advance_timer expiration under current_entry_lock in advance_sched().
- Save and restore previous netdev traffic class configuration on error in taprio_change() instead of calling netdev_reset_tc().
https://lore.kernel.org/all/bead33e5-6249-40fb-aaaf-58117e6ee7b8@mail.kernel.org/T/

v5:
- Factored out schedule fast-forward logic into taprio_fast_forward_sched().
- Clarified commit description regarding fast-forward scanning of the effective list and narrowed 10 us interval claims to steady-state operation.
- Staged max_sdu and fp configurations in taprio_change() to avoid premature state mutation before commit.
- Restored flags, clockid, and tk_offset on rollback if setup fails during initial configuration in taprio_change().
- Adjusted boundary time comparisons in find_entry_to_transmit(), is_valid_interval(), and get_packet_txtime().
https://lore.kernel.org/all/9e73068d-a591-4830-a002-b08d999679fb@mail.kernel.org/T/

v4:
- Unified effective schedule derivation in parse_taprio_schedule() by dropping out-of-bounds entries, truncating boundary-straddling entries, and padding trailing entries, ensuring all consumers operate on the identical schedule.
- Moved entry interval validation to parse_taprio_schedule() to validate effective post-truncation intervals against taprio_min_interval().
- Added bounded catch-up advancement (up to 32 entries) and fast-forward cycle calculation in advance_sched() to bound interrupt latency.
- Enforced strictly future hrtimer expiration in advance_sched() by clamping end_time to at least taprio_min_interval() ahead of the current time.
- Added cleanup logic to reset netdev traffic classes in taprio_change() if an error occurs after netdev_set_num_tc().
- Added safety checks for NULL oper in should_change_schedules() and advance_sched().
- Updated curr_intv_start boundary check in find_entry_to_transmit().
https://lore.kernel.org/all/e048bbcd-a352-43e2-bef2-a08c12b27099@mail.kernel.org/T/

v3:
- Ensure schedule entries truncated by an explicit cycle_time meet min_duration in parse_taprio_schedule()
- Clamp first entry end_time to cycle_time in setup_first_end_time()
- Parse and validate schedule before applying netdev traffic class configuration in taprio_change()
- Reject schedules with no entries in parse_taprio_schedule()
- Update commit message to detail the serviceability guarantee, cycle truncation handling, and offload mode arithmetic
https://lore.kernel.org/all/5a7fa927-7ed9-4c7b-82b8-97cb8fdadfc9@mail.kernel.org/T/

v2:
- Enforce a minimum interval of 10 us (TAPRIO_MIN_SW_INTERVAL_NS) in software mode instead of comparing cycle_time against the sum of intervals.
- Add taprio_min_interval() helper to determine the minimum interval based on offload and txtime-assist flags.
- Use taprio_min_interval() in fill_sched_entry() and parse_taprio_schedule().
https://lore.kernel.org/all/edd30c9e-6673-42a0-ab07-b7fb2bb67795@mail.kernel.org/T/

v1:
https://lore.kernel.org/all/3527dbf1-ab94-4184-8405-8552799efb71@mail.kernel.org/T/
---
diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 39ac5b97a..62d870ab8 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -876,7 +876,7 @@ static bool should_restart_cycle(const struct sched_gate_list *oper,
 	if (list_is_last(&entry->list, &oper->entries))
 		return true;
 
-	if (ktime_compare(entry->end_time, oper->cycle_end_time) == 0)
+	if (ktime_compare(entry->end_time, oper->cycle_end_time) >= 0)
 		return true;
 
 	return false;
@@ -888,7 +888,7 @@ static bool should_change_schedules(const struct sched_gate_list *admin,
 {
 	ktime_t next_base_time, extension_time;
 
-	if (!admin)
+	if (!admin || !oper)
 		return false;
 
 	next_base_time = sched_base_time(admin);
@@ -916,6 +916,304 @@ static bool should_change_schedules(const struct sched_gate_list *admin,
 	return false;
 }
 
+#define TAPRIO_MAX_BOUNDED_STEPS 16
+
+static void taprio_set_entry_state(struct taprio_sched *q,
+				   struct sched_gate_list *oper,
+				   struct sched_entry *next,
+				   ktime_t cur_start,
+				   ktime_t end_time,
+				   int num_tc)
+{
+	int tc;
+
+	for (tc = 0; tc < num_tc; tc++) {
+		if (next->gate_duration[tc] == oper->cycle_time)
+			next->gate_close_time[tc] = KTIME_MAX;
+		else
+			next->gate_close_time[tc] = ktime_add_ns(cur_start,
+								 next->gate_duration[tc]);
+	}
+
+	next->end_time = end_time;
+	taprio_set_budgets(q, oper, next);
+}
+
+static void taprio_start_first_entry(struct sched_gate_list *oper,
+				     struct sched_entry **p_next,
+				     ktime_t *p_cur_start,
+				     ktime_t *p_end_time)
+{
+	ktime_t cur_start, end_time;
+	struct sched_entry *next;
+
+	if (!oper->cycle_end_time)
+		oper->cycle_end_time = ktime_add_ns(sched_base_time(oper),
+						    oper->cycle_time);
+	cur_start = ktime_sub_ns(oper->cycle_end_time, oper->cycle_time);
+	next = list_first_entry(&oper->entries, struct sched_entry, list);
+	end_time = ktime_add_ns(cur_start, next->interval);
+	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
+
+	*p_next = next;
+	*p_cur_start = cur_start;
+	*p_end_time = end_time;
+}
+
+static void taprio_advance_one_entry(struct taprio_sched *q,
+				     struct sched_gate_list **p_oper,
+				     struct sched_gate_list **p_admin,
+				     struct sched_entry *entry,
+				     struct sched_entry **p_next,
+				     ktime_t *p_cur_start,
+				     ktime_t *p_end_time,
+				     int num_tc)
+{
+	struct sched_gate_list *admin = *p_admin;
+	struct sched_gate_list *oper = *p_oper;
+	ktime_t cur_start, end_time;
+	struct sched_entry *next;
+
+	if (!oper->cycle_end_time)
+		oper->cycle_end_time = ktime_add_ns(sched_base_time(oper),
+						    oper->cycle_time);
+
+	if (should_restart_cycle(oper, entry)) {
+		next = list_first_entry(&oper->entries, struct sched_entry,
+					list);
+		oper->cycle_end_time = ktime_add_ns(oper->cycle_end_time,
+						    oper->cycle_time);
+	} else {
+		next = list_next_entry(entry, list);
+	}
+
+	cur_start = entry->end_time;
+	end_time = ktime_add_ns(cur_start, next->interval);
+	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
+
+	if (should_change_schedules(admin, oper, end_time)) {
+		switch_schedules(q, &admin, &oper);
+		taprio_start_first_entry(oper, &next, &cur_start, &end_time);
+		*p_admin = admin;
+		*p_oper = oper;
+	}
+
+	taprio_set_entry_state(q, oper, next, cur_start, end_time, num_tc);
+
+	*p_next = next;
+	*p_cur_start = cur_start;
+	*p_end_time = end_time;
+}
+
+static void taprio_sync_sched_to_time(struct sched_gate_list *sched,
+				      ktime_t now,
+				      struct sched_entry **p_next,
+				      ktime_t *p_cur_start,
+				      ktime_t *p_end_time)
+{
+	ktime_t base = sched_base_time(sched);
+	struct sched_entry *entry, *next;
+	ktime_t cur_start, end_time;
+
+	if (ktime_compare(now, base) < 0) {
+		cur_start = base;
+		sched->cycle_end_time = ktime_add_ns(base, sched->cycle_time);
+		next = list_first_entry(&sched->entries, struct sched_entry,
+					list);
+		end_time = ktime_add_ns(cur_start, next->interval);
+		end_time = min_t(ktime_t, end_time, sched->cycle_end_time);
+	} else {
+		u64 cycles = div64_u64(ktime_sub_ns(now, base),
+				       sched->cycle_time);
+
+		cur_start = ktime_add_ns(base, cycles * sched->cycle_time);
+		sched->cycle_end_time = ktime_add_ns(cur_start,
+						     sched->cycle_time);
+		next = list_last_entry(&sched->entries, struct sched_entry,
+				       list);
+		end_time = sched->cycle_end_time;
+
+		list_for_each_entry(entry, &sched->entries, list) {
+			ktime_t cur_end = ktime_add_ns(cur_start,
+						       entry->interval);
+
+			if (list_is_last(&entry->list, &sched->entries))
+				cur_end = sched->cycle_end_time;
+			else
+				cur_end = min_t(ktime_t, cur_end,
+						sched->cycle_end_time);
+
+			if (ktime_after(cur_end, now)) {
+				next = entry;
+				end_time = cur_end;
+				break;
+			}
+			cur_start = cur_end;
+		}
+	}
+
+	*p_next = next;
+	*p_cur_start = cur_start;
+	*p_end_time = end_time;
+}
+
+static void taprio_fast_forward_sched(struct taprio_sched *q,
+				      struct sched_gate_list **p_oper,
+				      struct sched_gate_list **p_admin,
+				      struct sched_entry **p_next,
+				      ktime_t *p_cur_start,
+				      ktime_t *p_end_time,
+				      ktime_t now,
+				      int num_tc)
+{
+	struct sched_gate_list *admin = *p_admin;
+	struct sched_gate_list *oper = *p_oper;
+	ktime_t cur_start, end_time;
+	struct sched_entry *next;
+
+	if (admin && ktime_compare(sched_base_time(admin), now) <= 0)
+		switch_schedules(q, &admin, &oper);
+
+	taprio_sync_sched_to_time(oper, now, &next, &cur_start, &end_time);
+
+	if (should_change_schedules(admin, oper, end_time)) {
+		switch_schedules(q, &admin, &oper);
+		taprio_sync_sched_to_time(oper, now, &next, &cur_start,
+					  &end_time);
+	}
+
+	taprio_set_entry_state(q, oper, next, cur_start, end_time, num_tc);
+
+	*p_oper = oper;
+	*p_admin = admin;
+	*p_next = next;
+	*p_cur_start = cur_start;
+	*p_end_time = end_time;
+}
+
+static void taprio_sync_sched_bounded(struct sched_gate_list *sched,
+				      ktime_t now,
+				      struct sched_entry *prev_entry,
+				      ktime_t prev_rel_start,
+				      struct sched_entry **p_next,
+				      ktime_t *p_cur_start,
+				      ktime_t *p_end_time)
+{
+	ktime_t cycle_start, cur_start, cur_end;
+	ktime_t base = sched_base_time(sched);
+	struct sched_entry *entry;
+	u64 cycles;
+	int step;
+
+	if (ktime_compare(now, base) < 0) {
+		cur_start = base;
+		sched->cycle_end_time = ktime_add_ns(base, sched->cycle_time);
+		entry = list_first_entry(&sched->entries, struct sched_entry,
+					 list);
+		cur_end = ktime_add_ns(cur_start, entry->interval);
+		cur_end = min_t(ktime_t, cur_end, sched->cycle_end_time);
+		*p_next = entry;
+		*p_cur_start = cur_start;
+		*p_end_time = cur_end;
+		return;
+	}
+
+	cycles = div64_u64(ktime_sub_ns(now, base), sched->cycle_time);
+	cycle_start = ktime_add_ns(base, cycles * sched->cycle_time);
+	sched->cycle_end_time = ktime_add_ns(cycle_start, sched->cycle_time);
+
+	if (prev_entry && prev_rel_start >= 0 &&
+	    ktime_sub_ns(now, cycle_start) >= prev_rel_start) {
+		entry = prev_entry;
+		cur_start = ktime_add_ns(cycle_start, prev_rel_start);
+	} else {
+		entry = list_first_entry(&sched->entries, struct sched_entry,
+					 list);
+		cur_start = cycle_start;
+	}
+
+	for (step = 0; step < TAPRIO_MAX_BOUNDED_STEPS; step++) {
+		if (list_is_last(&entry->list, &sched->entries))
+			cur_end = sched->cycle_end_time;
+		else
+			cur_end = min_t(ktime_t,
+					ktime_add_ns(cur_start,
+						     entry->interval),
+					sched->cycle_end_time);
+
+		if (ktime_after(cur_end, now)) {
+			*p_next = entry;
+			*p_cur_start = cur_start;
+			*p_end_time = cur_end;
+			return;
+		}
+
+		if (list_is_last(&entry->list, &sched->entries) ||
+		    ktime_compare(cur_end, sched->cycle_end_time) >= 0)
+			break;
+
+		cur_start = cur_end;
+		entry = list_next_entry(entry, list);
+	}
+
+	cur_start = sched->cycle_end_time;
+	sched->cycle_end_time = ktime_add_ns(cur_start, sched->cycle_time);
+	entry = list_first_entry(&sched->entries, struct sched_entry, list);
+	if (list_is_last(&entry->list, &sched->entries))
+		cur_end = sched->cycle_end_time;
+	else
+		cur_end = min_t(ktime_t,
+				ktime_add_ns(cur_start, entry->interval),
+				sched->cycle_end_time);
+
+	*p_next = entry;
+	*p_cur_start = cur_start;
+	*p_end_time = cur_end;
+}
+
+static void taprio_advance_to_future(struct taprio_sched *q,
+				     struct sched_gate_list **p_oper,
+				     struct sched_gate_list **p_admin,
+				     struct sched_entry **p_next,
+				     ktime_t *p_cur_start,
+				     ktime_t *p_end_time,
+				     ktime_t now,
+				     int num_tc)
+{
+	ktime_t prev_cycle_start, prev_rel_start;
+	struct sched_gate_list *admin = *p_admin;
+	struct sched_entry *prev_entry = *p_next;
+	struct sched_gate_list *oper = *p_oper;
+	ktime_t cur_start, end_time;
+	struct sched_entry *next;
+
+	prev_cycle_start = ktime_sub_ns(oper->cycle_end_time, oper->cycle_time);
+	prev_rel_start = ktime_sub_ns(*p_cur_start, prev_cycle_start);
+
+	if (admin && ktime_compare(sched_base_time(admin), now) <= 0) {
+		switch_schedules(q, &admin, &oper);
+		prev_entry = NULL;
+		prev_rel_start = 0;
+	}
+
+	taprio_sync_sched_bounded(oper, now, prev_entry, prev_rel_start,
+				  &next, &cur_start, &end_time);
+
+	if (should_change_schedules(admin, oper, end_time)) {
+		switch_schedules(q, &admin, &oper);
+		taprio_sync_sched_bounded(oper, now, NULL, 0,
+					  &next, &cur_start, &end_time);
+	}
+
+	taprio_set_entry_state(q, oper, next, cur_start, end_time, num_tc);
+
+	*p_oper = oper;
+	*p_admin = admin;
+	*p_next = next;
+	*p_cur_start = cur_start;
+	*p_end_time = end_time;
+}
+
 static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 {
 	struct taprio_sched *q = container_of(timer, struct taprio_sched,
@@ -924,9 +1222,8 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	struct sched_gate_list *oper, *admin;
 	int num_tc = netdev_get_num_tc(dev);
 	struct sched_entry *entry, *next;
+	ktime_t cur_start, end_time, now;
 	struct Qdisc *sch = q->root;
-	ktime_t end_time;
-	int tc;
 
 	spin_lock(&q->current_entry_lock);
 	entry = rcu_dereference_protected(q->current_entry,
@@ -939,6 +1236,12 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	if (!oper)
 		switch_schedules(q, &admin, &oper);
 
+	if (unlikely(!oper || list_empty(&oper->entries) ||
+		     oper->cycle_time <= 0)) {
+		spin_unlock(&q->current_entry_lock);
+		return HRTIMER_NORESTART;
+	}
+
 	/* This can happen in two cases: 1. this is the very first run
 	 * of this function (i.e. we weren't running any schedule
 	 * previously); 2. The previous schedule just ended. The first
@@ -946,49 +1249,34 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	 * schedule initialization.
 	 */
 	if (unlikely(!entry || entry->end_time == oper->base_time)) {
-		next = list_first_entry(&oper->entries, struct sched_entry,
-					list);
-		end_time = next->end_time;
-		goto first_run;
-	}
-
-	if (should_restart_cycle(oper, entry)) {
-		next = list_first_entry(&oper->entries, struct sched_entry,
-					list);
-		oper->cycle_end_time = ktime_add_ns(oper->cycle_end_time,
-						    oper->cycle_time);
+		taprio_start_first_entry(oper, &next, &cur_start, &end_time);
+		if (should_change_schedules(admin, oper, end_time)) {
+			switch_schedules(q, &admin, &oper);
+			taprio_start_first_entry(oper, &next, &cur_start,
+						 &end_time);
+		}
+		taprio_set_entry_state(q, oper, next, cur_start, end_time,
+				       num_tc);
 	} else {
-		next = list_next_entry(entry, list);
+		taprio_advance_one_entry(q, &oper, &admin, entry, &next,
+					 &cur_start, &end_time, num_tc);
 	}
 
-	end_time = ktime_add_ns(entry->end_time, next->interval);
-	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
-
-	for (tc = 0; tc < num_tc; tc++) {
-		if (next->gate_duration[tc] == oper->cycle_time)
-			next->gate_close_time[tc] = KTIME_MAX;
-		else
-			next->gate_close_time[tc] = ktime_add_ns(entry->end_time,
-								 next->gate_duration[tc]);
-	}
+	now = taprio_get_time(q);
+	if (unlikely(!ktime_after(end_time, now))) {
+		taprio_fast_forward_sched(q, &oper, &admin, &next, &cur_start,
+					  &end_time, now, num_tc);
 
-	if (should_change_schedules(admin, oper, end_time)) {
-		switch_schedules(q, &admin, &oper);
-		/* After changing schedules, the next entry is the first one
-		 * in the new schedule, with a pre-calculated end_time.
-		 */
-		next = list_first_entry(&oper->entries, struct sched_entry, list);
-		end_time = next->end_time;
+		now = taprio_get_time(q);
+		if (unlikely(!ktime_after(end_time, now)))
+			taprio_advance_to_future(q, &oper, &admin, &next,
+						 &cur_start, &end_time, now,
+						 num_tc);
 	}
 
-	next->end_time = end_time;
-	taprio_set_budgets(q, oper, next);
-
-first_run:
 	rcu_assign_pointer(q->current_entry, next);
-	spin_unlock(&q->current_entry_lock);
-
 	hrtimer_set_expires(&q->advance_timer, end_time);
+	spin_unlock(&q->current_entry_lock);
 
 	rcu_read_lock();
 	__netif_schedule(sch);
@@ -1256,7 +1544,7 @@ static void setup_first_end_time(struct taprio_sched *q,
 	/* FIXME: find a better place to do this */
 	sched->cycle_end_time = ktime_add_ns(base, cycle);
 
-	first->end_time = ktime_add_ns(base, first->interval);
+	first->end_time = ktime_add_ns(base, min_t(s64, first->interval, cycle));
 	taprio_set_budgets(q, sched, first);
 
 	for (tc = 0; tc < num_tc; tc++) {


base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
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
