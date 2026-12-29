Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560434;
	b=jswMYzTMfklNfnaIlJebDg3j0IdwQtqS7o7IfLZT8pxEbZ8SegQEv1HSPF0bW6oLnw2F
	 ErmaH2hbxGOlOpUjAvH2TAII3lAXmpHH3GCF9maIQIjM74neij/TbOMMJMuy/TilPvHmY
	 F3rIsKnNjwS6ksQyvpwAEH9uboijprMH3rorAk82J6iUz2IN2MTSbeACHFdPjCDE+v5eQ
	 IkSoo2ITIpRXcnYw6Q0sQckxUvcw6eG383h+G8L0hzmpaGgh8Y5ych9HIqz4Wgl6VgY7k
	 8doXre/BPZd00DF1hNCok3lbhgO5nVFWXY0tmrsOdoU4LTgO6NSPIwl87X+Iy4nQ51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=2RH9C3wlGHC6l4bB2k3UgzN+MRo+AV7appv64M2WTjc=;
	b=gabl/Bs+P0hHT7tdR5HXcU1MhrmneAuF0qA5f/juv7NgaGEQlktpeF2+WoCKUVrjpabl
	 B+PurX0RTtxCVGtHmASsZufLDU/W0ZI+TcI+0Sr5HMAE1xJd8fIUjsyDB25CUubcEUS5d
	 87Pto+4FgAIHTU1hbdA0ITuiSSPWp0N2/lhQXHBmXlcgDObsFlYY4t7mC5haH3IPcGndE
	 gRhdDja7s8weyvWaftf+PZWlsJEP6f7ij8cNV+Vlj//vAPn2U7UJe6bIc5ZRgkxUHsr5s
	 sF5Hw7Jdlepzkin3W/kfHq8BkJKvMs4v5/LSW/+9I5WTekCGj5UxUG5JML3zH2YrSdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNi8inv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EE4FF606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 16:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNi8inv5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 907F71F000D9;
	Tue, 29 Dec 2026 16:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798560433;
	bh=2RH9C3wlGHC6l4bB2k3UgzN+MRo+AV7appv64M2WTjc=;
	h=From:To:Cc:Subject:Date;
	b=XNi8inv5b6mAqr2J49CCkDS6DHe/ZgDJW0ahYqu0HOAFH3ir9S4hrq7J0Ss9dQni+
	 kYg00UUaO5n7o0626sJpTX+asd60P3J5HmyELPG8E/QqB9XabxuCFVEihZOL8IO0xq
	 kaCWs03jJ7MhzQoXKrrq2PKlprHfMwVC1wRCPdt+kxYhVYZbqR5+4we3o/xSpP8aNb
	 1zUQgHLlQU+sqRQNLDPY4e/CKDR5o5FMcqiDX2zs4q47kHf4hLuR9G6ChXbtFHHcMZ
	 CjpD8Y4N3JvLJcCohPZnj+xJ2+ONiJtZkoRLfwirlv7Fix3i344YFi5qnWVdsKVOOV
	 0nVQ8HBIOhtpA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v9] net/sched: taprio: stop advance_timer for constant schedules
Message-ID: <e16fd650-84ef-449d-88ed-109d4d9e92e6@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 16:07:13 +0000 (UTC)

In software-timer mode, advance_sched() unconditionally calls
hrtimer_set_expires() and returns HRTIMER_RESTART even when the operational
schedule consists of a single entry whose interval equals cycle_time.
Because the gate state never changes under such a constant-gate schedule,
re-arming advance_timer every cycle creates an unnecessary timer callback
loop. With small intervals, the repeated callbacks can overwhelm the CPU
and trigger RCU stalls:

rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
RIP: advance_sched
Call Trace:
 __run_hrtimer
 __hrtimer_run_queues
 hrtimer_interrupt
 local_apic_timer_interrupt
 __sysvec_apic_timer_interrupt
 sysvec_apic_timer_interrupt

Add taprio_sched_is_constant() to identify single-entry schedules whose
interval equals cycle_time. In advance_sched(), return HRTIMER_NORESTART
instead of re-arming advance_timer whenever the active operational schedule
is constant, keeping the software timer dormant after activation until a
new admin schedule is installed. Also return HRTIMER_NORESTART if oper or
current_entry is missing and no admin schedule is pending.

When promoting an admin schedule (including when replacing a constant
operational schedule or when should_change_schedules() triggers), jump to
promote_admin, refresh budgets via taprio_set_budgets(), and publish
q->current_entry before calling switch_schedules() to retire the old
schedule. Remove the rcu_assign_pointer(q->current_entry, NULL) call from
setup_first_end_time() so installing a new admin schedule does not clear
the live operational entry pointer.

Because advance_timer now stays dormant while a constant schedule is
active, change the hrtimer_setup() guard in taprio_change() from
!hrtimer_active(&q->advance_timer) to !oper && !admin so the timer is only
initialized when no schedule is installed. In the non-full-offload update
path, cancel advance_timer before acquiring current_entry_lock, replace
admin_sched before calling taprio_start_sched(), and pass was_active so
taprio_start_sched() preserves entry->end_time only for an active
non-constant operational schedule and otherwise schedules the timer for the
new admin start time.

Note that this keeps the timer dormant for constant-gate schedules once
activated, but does not prevent timer overload for non-constant multi-entry
schedules with very small intervals.

Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f8850bc3986562f79619@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
Link: https://syzkaller.appspot.com/ai_job?id=7d9f274c-9161-4925-bbb7-d917a2ba5065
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
v9:
- Replaced the overdue-cycle catch-up, KTIME_MAX clamping, and 64-bit
gate-duration/budget changes with constant-schedule detection via
taprio_sched_is_constant().
- Updated advance_sched() to return HRTIMER_NORESTART when the active
schedule is constant or when no schedule is pending, leaving advance_timer
dormant after activation until a new admin schedule is installed.
- Consolidated admin schedule promotion in advance_sched() to refresh
budgets and publish current_entry before calling switch_schedules(), and
removed the current_entry reset from setup_first_end_time().
- Changed the hrtimer_setup() guard in taprio_change() from
!hrtimer_active(&q->advance_timer) to !oper && !admin so dormant constant
schedules do not reinitialize the timer.
- Updated taprio_change() to cancel advance_timer before acquiring
current_entry_lock, replace admin_sched before calling
taprio_start_sched(), and pass was_active so taprio_start_sched() only
preserves entry->end_time for an active non-constant operational schedule.
- Updated the commit description to reflect the constant-gate callback loop
and dormant timer behavior and removed the overdue-cycle, gate-budget, and
test-run claims.

v8:
- Track cycle_start_time and cycle_initialized in struct sched_gate_list and skip elapsed cycles via cycle_start_time in advance_sched().
- Add taprio_ktime_add_ns() to saturate time calculations at KTIME_MAX and stop re-arming advance_timer when now reaches KTIME_MAX.
- Add taprio_set_entry_gates() to compute effective gate close times and 64-bit budgets under an explicit cycle_time.
- Use div64_u64_rem() with saturation in taprio_get_start_time() and check hrtimer_active() in taprio_start_sched().
https://lore.kernel.org/all/6f0c7f79-ecca-4f19-9cc9-38f9d950fb7d@mail.kernel.org/T/

v7:
- Narrow the commit description claim about timer expiration guarantees to reflect that overdue expirations are clamped to now + 1 ns unless now reaches KTIME_MAX.
- Add overflow protection when calculating skipped cycles and cycle_end_time near KTIME_MAX.
- Introduce taprio_admin_switch_time() helper to safely compute admin schedule switch boundaries with underflow checks.
- Switch entry budgets to atomic64_t to prevent overflow with large intervals.
- Re-arm the advance timer via hrtimer_start() returning HRTIMER_NORESTART.
- Drop the duration parameter from taprio_set_budgets().
https://lore.kernel.org/all/02b82ad9-cb50-40a5-aab9-75d8754ccf24@mail.kernel.org/T/

v6:
- Account for cycle_time_extension when calculating cycle catch-up before an admin schedule switch.
- Restart catch-up loop after switching to an admin schedule in advance_sched().
- Update taprio_set_budgets() and gate close times to use actual entry duration and gate mask.
- Avoid resetting current_entry in setup_first_end_time() when configuring an admin schedule.
https://lore.kernel.org/all/0423fb98-9248-4f3a-88d2-6e8fe89c26ea@mail.kernel.org/T/

v5:
- Drop cycle_interval_sum and do not modify parse_taprio_schedule().
- Avoid skipping past pending admin schedule base time during cycle catch-up.
- Advance overdue entries within the cycle using a loop bounded by oper->num_entries.
- Clamp timer expiration to at least now + 1 ns if still overdue.
- Fix should_restart_cycle() to check for end_time >= cycle_end_time.
- Handle cycle_end_time capping for the first entry in setup_first_end_time().
https://lore.kernel.org/all/2fcb3fdb-42b4-4a7a-bf17-3b5a422bfa75@mail.kernel.org/T/

v4:
- Replace admission-time interval rejection with bounded catch-up in advance_sched().
- Arithmetically advance overdue full periods instead of walking individual entries.
- Record cycle_interval_sum in parse_taprio_schedule() to determine the cycle period.
- Set timer expiration before releasing current_entry_lock.
https://lore.kernel.org/all/a75dd710-09c2-4dce-bc7b-65fd6c4be4d8@mail.kernel.org/T/

v3:
- Reject intervals smaller than 100 us at admission time for software TAPRIO schedules instead of modifying advance_sched().
- Drop catch-up cycle arithmetic, loop iteration limits, and physical expiration fallbacks from advance_sched().
https://lore.kernel.org/all/ecbfe945-f1ab-45de-aaa0-b9b57ae730c2@mail.kernel.org/T/

v2:
- Removed the 1 microsecond admission policy for software taprio.
- Reduced the loop iteration limit from 2048 to 32 to avoid softirq stalls.
- Added handling for administrative schedules during fast-forwarding to avoid overshooting `admin->base_time`.
- Split logical schedule deadline (`end_time`) and physical timer expiration (`expires`).
- Updated the fallback mechanism to request a physical expiration 1 microsecond in the future relative to the current time rather than yielding the CPU.
- Optimized gate close time calculation to only run once after the loop if not already calculated.
https://lore.kernel.org/all/03dbde3b-8c45-46b6-8291-dd12bcc3120c@mail.kernel.org/T/

v1:
https://lore.kernel.org/all/bc6a8890-9230-489a-bbce-5c255c1ef01a@mail.kernel.org/T/
---
diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 299234a5f..9b6809ada 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -869,6 +869,17 @@ static struct sk_buff *taprio_dequeue(struct Qdisc *sch)
 	return skb;
 }
 
+static bool taprio_sched_is_constant(const struct sched_gate_list *sched)
+{
+	struct sched_entry *first;
+
+	if (!sched || sched->num_entries != 1)
+		return false;
+
+	first = list_first_entry(&sched->entries, struct sched_entry, list);
+	return first->interval == sched->cycle_time;
+}
+
 static bool should_restart_cycle(const struct sched_gate_list *oper,
 				 const struct sched_entry *entry)
 {
@@ -924,6 +935,7 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	int num_tc = netdev_get_num_tc(dev);
 	struct sched_entry *entry, *next;
 	struct Qdisc *sch = q->root;
+	enum hrtimer_restart ret;
 	ktime_t end_time;
 	int tc;
 
@@ -935,20 +947,12 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	admin = rcu_dereference_protected(q->admin_sched,
 					  lockdep_is_held(&q->current_entry_lock));
 
-	if (!oper)
-		switch_schedules(q, &admin, &oper);
-
-	/* This can happen in two cases: 1. this is the very first run
-	 * of this function (i.e. we weren't running any schedule
-	 * previously); 2. The previous schedule just ended. The first
-	 * entry of all schedules are pre-calculated during the
-	 * schedule initialization.
-	 */
-	if (unlikely(!entry || entry->end_time == oper->base_time)) {
-		next = list_first_entry(&oper->entries, struct sched_entry,
-					list);
-		end_time = next->end_time;
-		goto first_run;
+	if (unlikely(!oper || !entry) || taprio_sched_is_constant(oper)) {
+		if (unlikely(!admin)) {
+			spin_unlock(&q->current_entry_lock);
+			return HRTIMER_NORESTART;
+		}
+		goto promote_admin;
 	}
 
 	if (should_restart_cycle(oper, entry)) {
@@ -963,6 +967,9 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	end_time = ktime_add_ns(entry->end_time, next->interval);
 	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
 
+	if (should_change_schedules(admin, oper, end_time))
+		goto promote_admin;
+
 	for (tc = 0; tc < num_tc; tc++) {
 		if (next->gate_duration[tc] == oper->cycle_time)
 			next->gate_close_time[tc] = KTIME_MAX;
@@ -971,29 +978,36 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 								 next->gate_duration[tc]);
 	}
 
-	if (should_change_schedules(admin, oper, end_time)) {
-		switch_schedules(q, &admin, &oper);
-		/* After changing schedules, the next entry is the first one
-		 * in the new schedule, with a pre-calculated end_time.
-		 */
-		next = list_first_entry(&oper->entries, struct sched_entry, list);
-		end_time = next->end_time;
-	}
-
 	next->end_time = end_time;
 	taprio_set_budgets(q, oper, next);
+	rcu_assign_pointer(q->current_entry, next);
+	goto done;
 
-first_run:
+promote_admin:
+	/* After changing schedules, the next entry is the first one
+	 * in the new schedule, with a pre-calculated end_time.
+	 * Publish the new first entry before retiring the old schedule.
+	 */
+	next = list_first_entry(&admin->entries, struct sched_entry, list);
+	end_time = next->end_time;
+	taprio_set_budgets(q, admin, next);
 	rcu_assign_pointer(q->current_entry, next);
-	spin_unlock(&q->current_entry_lock);
+	switch_schedules(q, &admin, &oper);
 
-	hrtimer_set_expires(&q->advance_timer, end_time);
+done:
+	if (taprio_sched_is_constant(oper)) {
+		ret = HRTIMER_NORESTART;
+	} else {
+		hrtimer_set_expires(&q->advance_timer, end_time);
+		ret = HRTIMER_RESTART;
+	}
+	spin_unlock(&q->current_entry_lock);
 
 	rcu_read_lock();
 	__netif_schedule(sch);
 	rcu_read_unlock();
 
-	return HRTIMER_RESTART;
+	return ret;
 }
 
 static const struct nla_policy entry_policy[TCA_TAPRIO_SCHED_ENTRY_MAX + 1] = {
@@ -1264,22 +1278,25 @@ static void setup_first_end_time(struct taprio_sched *q,
 		else
 			first->gate_close_time[tc] = ktime_add_ns(base, first->gate_duration[tc]);
 	}
-
-	rcu_assign_pointer(q->current_entry, NULL);
 }
 
-static void taprio_start_sched(struct Qdisc *sch,
-			       ktime_t start, struct sched_gate_list *new)
+static void taprio_start_sched(struct Qdisc *sch, ktime_t start,
+			       bool was_active)
 {
 	struct taprio_sched *q = qdisc_priv(sch);
-	ktime_t expires;
+	struct sched_gate_list *oper;
+	ktime_t expires = KTIME_MAX;
+	struct sched_entry *entry;
 
 	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
 		return;
 
-	expires = hrtimer_get_expires(&q->advance_timer);
-	if (expires == 0)
-		expires = KTIME_MAX;
+	oper = rcu_dereference_protected(q->oper_sched,
+					 lockdep_is_held(&q->current_entry_lock));
+	entry = rcu_dereference_protected(q->current_entry,
+					  lockdep_is_held(&q->current_entry_lock));
+	if (was_active && oper && !taprio_sched_is_constant(oper) && entry)
+		expires = entry->end_time;
 
 	/* If the new schedule starts before the next expiration, we
 	 * reprogram it to the earliest one, so we change the admin
@@ -1948,7 +1965,7 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 
 	if (!TXTIME_ASSIST_IS_ENABLED(q->flags) &&
 	    !FULL_OFFLOAD_IS_ENABLED(q->flags) &&
-	    !hrtimer_active(&q->advance_timer)) {
+	    !oper && !admin) {
 		hrtimer_setup(&q->advance_timer, advance_sched, q->clockid, HRTIMER_MODE_ABS);
 	}
 
@@ -1974,18 +1991,23 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 	} else {
+		bool was_active = false;
+
 		setup_first_end_time(q, new_admin, start);
 
+		if (!FULL_OFFLOAD_IS_ENABLED(q->flags))
+			was_active = hrtimer_cancel(&q->advance_timer);
+
 		/* Protects against advance_sched() */
 		spin_lock_irqsave(&q->current_entry_lock, flags);
 
-		taprio_start_sched(sch, start, new_admin);
-
 		admin = rcu_replace_pointer(q->admin_sched, new_admin,
 					    lockdep_rtnl_is_held());
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 
+		taprio_start_sched(sch, start, was_active);
+
 		spin_unlock_irqrestore(&q->current_entry_lock, flags);
 
 		if (FULL_OFFLOAD_IS_ENABLED(q->flags))


base-commit: 8cdeaa50eae8dad34885515f62559ee83e7e8dda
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
