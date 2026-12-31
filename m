Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725486;
	b=EL8EZLCo73pyyKU/81TbEYTQl5S7DRCC5H/AIJgCjJEyTXn7R8Rtq2PPwoRPXbPK/B74
	 VD/WUTH5VRK0z+CRoloDRQv6o7Oc9SllNMTL/hAQeKNl7PEK4Zqig6GvTp/oj7BIFoKDp
	 pM9ADLljWpRpxS2KNRJJL7weoXxFGSmEJE7JFxCPNbNWDTH+vVtMfa7BjjEN4k0cvv277
	 3VhQqTgb2JdtluMP0DSB+sxfQM2UWCae8eV7ZB6eboPvG2OtFoPoUyj8bLDNU4Y0r1Q2c
	 6ekRxP4vx2tBqlKVRhg0TK0ImnWhXuPGKE/kROu5mr8u5X7msdrO3E2C2tgHEofzG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=X3hBVrOaycVLxLguPzJ6rmcqxCzkcXnqB2NOetNvm08=;
	b=dOxokd+Sas86hxYb4nS1Ncb/b7w69lyWPKyP5J73HZApWn/3PZGWZv5RQ4f2TWbqmzGR
	 4iHqzjpBkVHzvi6mMkgGgLB6RjuTrPF3xenN+1pP2PtttRUmoDKKPkMMQguCLqaqSFguJ
	 6a0BCYLWW1RXF5x8Wca08uOu+3GEmSY3Ez7IRnEaKT2cgNzEQ/qjaXKLocyILuPKzkirE
	 bebkbrT1GD7rqjpE8v/udCek2hqbSIqNk0OKhQ0wa1yPLnJtqohJnqa4pPYuxMKGkC5+4
	 YKlD0aFSDnR/aquwoYEcNJDIBUvpzpOTbZeusQvrE0biHGBD3lP+USHV0n+DSE+TNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cywBgh02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C9E0B606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 13:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cywBgh02
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 425FE1F000DA;
	Thu, 31 Dec 2026 13:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725486;
	bh=X3hBVrOaycVLxLguPzJ6rmcqxCzkcXnqB2NOetNvm08=;
	h=From:To:Cc:Subject:Date;
	b=cywBgh02qOkKeBLeuwcWyloejhSTUDl/gqbqIAzA+A6Hwx3/JXfzWpeY2DOf/f7rg
	 F7MYa7tqVytHQg3rb8+NNXnz1J+ex9SI/EOBhbaww2RjMw7HpnCHPQpKi5pz5Dtipy
	 ICJ/cPXfTA4HXa/5Qc+GeqViUBq49UCrdbF+d9W+QWS4L8ylnNkfQe3AKX0Je/gYAp
	 pS3WTd4MDiYsL5QmOhAno5SykPTvQr6Vj/HNokrBX0Pn0KnyxzMk2+0tTT85mf0syp
	 vv/iUS/RnNTud5SzjFfde9ZnU6mO3bmPNN9BHPbeb1dXQIXo54uboBxUx2Oj8vya/q
	 c7hdeMtIeQwbA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v10] net/sched: taprio: stop advance_timer for constant schedules
Message-ID: <dbbea5c7-e554-4761-9c2c-2f2eb21b2628@mail.kernel.org>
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
Date: Thu, 31 Dec 2026 13:58:06 +0000 (UTC)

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
interval equals cycle_time. In advance_sched(), clear the timer expiry to 0
and return HRTIMER_NORESTART instead of re-arming advance_timer whenever
the active operational schedule is constant, keeping the software timer
dormant after activation until a new admin schedule is installed. Also
clear the expiry and return HRTIMER_NORESTART when oper is NULL and no
admin schedule is pending. When promoting an admin schedule, either when
replacing a constant operational schedule or via should_change_schedules(),
use promote_admin to set budgets and publish q->current_entry before
calling switch_schedules(), and update the timer expiry before unlocking
current_entry_lock.

In setup_first_end_time(), preserve q->current_entry when the active
operational schedule is constant so installing a new admin schedule does
not clear the live entry pointer. Because advance_timer stays dormant while
a constant schedule is active, change the hrtimer_setup() guard in
taprio_change() from !hrtimer_active(&q->advance_timer) to !oper && !admin.
In the non-full-offload update path, cancel advance_timer before acquiring
current_entry_lock, clear its expiry to 0 if it was inactive or the
operational schedule is constant so taprio_start_sched() reprograms it for
the new admin start time, and replace admin_sched before calling
taprio_start_sched().

Note that this keeps the timer dormant for constant-gate schedules once
activated, but does not prevent timer overload for non-constant multi-entry
schedules with very small intervals.

Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f8850bc3986562f79619@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
Link: https://syzkaller.appspot.com/ai_job?id=d5ae60b4-e277-489c-90d8-7edf95f457ce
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
Cc: <stable@vger.kernel.org>

---
v10:
- Preserved the existing non-constant periodic and first_run paths in
advance_sched(), handling taprio_sched_is_constant(oper) and !oper
separately and clearing advance_timer expiry to 0 before returning
HRTIMER_NORESTART.
- Moved hrtimer_set_expires() before unlocking current_entry_lock in
advance_sched().
- Updated setup_first_end_time() to skip clearing q->current_entry only
when the operational schedule is constant, keeping the reset for
non-constant schedules.
- Dropped the was_active parameter and changes to taprio_start_sched();
instead cleared advance_timer expiry to 0 in taprio_change() after
hrtimer_cancel() when the timer was inactive or the operational schedule is
constant.
- Narrowed the commit message to describe constant schedule activation and
admin replacement without implying a rewrite of the ordinary periodic path.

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
https://lore.kernel.org/all/e16fd650-84ef-449d-88ed-109d4d9e92e6@mail.kernel.org/T/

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
index 299234a5f..338c9b630 100644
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
 
@@ -935,8 +947,23 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
 	admin = rcu_dereference_protected(q->admin_sched,
 					  lockdep_is_held(&q->current_entry_lock));
 
-	if (!oper)
+	if (taprio_sched_is_constant(oper)) {
+		if (unlikely(!admin)) {
+			hrtimer_set_expires(&q->advance_timer, 0);
+			spin_unlock(&q->current_entry_lock);
+			return HRTIMER_NORESTART;
+		}
+		goto promote_admin;
+	}
+
+	if (!oper) {
+		if (unlikely(!admin)) {
+			hrtimer_set_expires(&q->advance_timer, 0);
+			spin_unlock(&q->current_entry_lock);
+			return HRTIMER_NORESTART;
+		}
 		switch_schedules(q, &admin, &oper);
+	}
 
 	/* This can happen in two cases: 1. this is the very first run
 	 * of this function (i.e. we weren't running any schedule
@@ -971,29 +998,40 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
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
 
+	if (!should_change_schedules(admin, oper, end_time))
+		goto first_run;
+
+promote_admin:
+	/* After changing schedules, the next entry is the first one
+	 * in the new schedule, with a pre-calculated end_time.
+	 */
+	next = list_first_entry(&admin->entries, struct sched_entry, list);
+	end_time = next->end_time;
+	taprio_set_budgets(q, admin, next);
+	rcu_assign_pointer(q->current_entry, next);
+	switch_schedules(q, &admin, &oper);
+	goto done;
+
 first_run:
 	rcu_assign_pointer(q->current_entry, next);
+done:
+	if (taprio_sched_is_constant(oper)) {
+		hrtimer_set_expires(&q->advance_timer, 0);
+		ret = HRTIMER_NORESTART;
+	} else {
+		hrtimer_set_expires(&q->advance_timer, end_time);
+		ret = HRTIMER_RESTART;
+	}
 	spin_unlock(&q->current_entry_lock);
 
-	hrtimer_set_expires(&q->advance_timer, end_time);
-
 	rcu_read_lock();
 	__netif_schedule(sch);
 	rcu_read_unlock();
 
-	return HRTIMER_RESTART;
+	return ret;
 }
 
 static const struct nla_policy entry_policy[TCA_TAPRIO_SCHED_ENTRY_MAX + 1] = {
@@ -1243,6 +1281,7 @@ static void setup_first_end_time(struct taprio_sched *q,
 {
 	struct net_device *dev = qdisc_dev(q->root);
 	int num_tc = netdev_get_num_tc(dev);
+	struct sched_gate_list *oper;
 	struct sched_entry *first;
 	ktime_t cycle;
 	int tc;
@@ -1265,7 +1304,9 @@ static void setup_first_end_time(struct taprio_sched *q,
 			first->gate_close_time[tc] = ktime_add_ns(base, first->gate_duration[tc]);
 	}
 
-	rcu_assign_pointer(q->current_entry, NULL);
+	oper = rtnl_dereference(q->oper_sched);
+	if (!taprio_sched_is_constant(oper))
+		rcu_assign_pointer(q->current_entry, NULL);
 }
 
 static void taprio_start_sched(struct Qdisc *sch,
@@ -1948,7 +1989,7 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 
 	if (!TXTIME_ASSIST_IS_ENABLED(q->flags) &&
 	    !FULL_OFFLOAD_IS_ENABLED(q->flags) &&
-	    !hrtimer_active(&q->advance_timer)) {
+	    !oper && !admin) {
 		hrtimer_setup(&q->advance_timer, advance_sched, q->clockid, HRTIMER_MODE_ABS);
 	}
 
@@ -1974,18 +2015,26 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 	} else {
+		if (!FULL_OFFLOAD_IS_ENABLED(q->flags)) {
+			bool active = hrtimer_cancel(&q->advance_timer);
+
+			oper = rtnl_dereference(q->oper_sched);
+			if (!active || taprio_sched_is_constant(oper))
+				hrtimer_set_expires(&q->advance_timer, 0);
+		}
+
 		setup_first_end_time(q, new_admin, start);
 
 		/* Protects against advance_sched() */
 		spin_lock_irqsave(&q->current_entry_lock, flags);
 
-		taprio_start_sched(sch, start, new_admin);
-
 		admin = rcu_replace_pointer(q->admin_sched, new_admin,
 					    lockdep_rtnl_is_held());
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 
+		taprio_start_sched(sch, start, new_admin);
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
