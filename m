Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538021;
	b=ASH5bWL5QyrjqiBtFjeTNksB8/NeMKstmNOYbWJL1grdY65YDkDut2Ayhx25LV4nu3eJ
	 VKuueGdWnMwKyDzK9Et6fQ3lnr5fwjFwHyL7wNBw/RV9GH43mkQnLHzpVkTNSfFcHO133
	 Q6dkKZ8MYw5xX2y8lso9Apo3P5mc2ciFnmIeF8v7ROlXLUqFc8R4WZ9zu2z869meC2SUv
	 cJ2P3tEW/dhdg6txL/ZOhxqJOK9vSGHHRC5QQsD+E3Hcl4eDhobwu5sCeSfRmDpj6NlOb
	 MMWId2s+YwqV8JBldm6q4EJmT4dq3EzJJDw0TpbUrg2CkGf++F1GpZnaoO68g96LYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=NwaMbjGLmQUACvY2KtR+uDG47pDuU2KbEJIyjQAJg2o=;
	b=226Cop/ueGxjRKwVLvpWwtcmRXc3B85FM9WcBgWgiXGsymxEtVikzjJDdwdxOxMW568H
	 os/DdlZxDdHTe3NnHCE/2uBjYgKAYIJuaW9MKjSgCPUhwH9/xxs76FGru5uL1nFI1TEvx
	 JBqgoLWXaHgW+KP0CZiwbNpmox+IHU5aELFqyo/djP+CKlrPcglCh98PMkorwcrwqvwNB
	 QXEXjU/dmvU+WQ1MH/3+sJN0WoQr36hA64ihZsmSz/AZFKGZFbz45Y8a0uF8xUaB5DGSB
	 XFY8YpvXmstvPvpW62rQF2Dqha+O6cmvk5hLvHD0ezQlvylwOTf/SgBw8IpLXIw73lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcmUxbIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0D706606A31D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 20:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcmUxbIy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 831981F000D9;
	Thu, 17 Dec 2026 20:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538020;
	bh=NwaMbjGLmQUACvY2KtR+uDG47pDuU2KbEJIyjQAJg2o=;
	h=From:To:Cc:Subject:Date;
	b=dcmUxbIyr9GpfwXPCqh+wyFFsfEA7nWLOjuEpuCc3bEoZI8Qfdg8tQzhqD565cNCg
	 qLcm9rzFQiwtPFAlC6lG7qPhqCKzPw564yCN4r3Li1wsewTcBxy/KGjoQoTY7ff9e2
	 MNgAZ2ERhJE0usJYcO6br6uOzS50d62jDE7jlLA9tAfI0F7iJsjhrvYFPmXRPm5YSD
	 o6nBwkz+hacP5iWu4fQXgfYC5TULckfmwrRoP6adSyFWjoK4zpMda4GFYAYxH1vUcB
	 TDagzMCEBeC8Ct+5bJUscRADQLd2Vr7LO3+nkW2heS41welwr7HzGAmTMGdmOL2qnP
	 yalgfC8L2BMew==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] workqueue: Fix false lockups and worker dumps on CPU starvation
Message-ID: <58a4b814-ead6-4010-a743-489f1d3fc1ba@mail.kernel.org>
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
Date: Thu, 17 Dec 2026 20:07:00 +0000 (UTC)

When a kthread-backed worker pool has pending work on pool->worklist and
its workers are externally starved of CPU time (for example, by
higher-priority tasks monopolizing the pool's allowed CPUs), the pool makes
no forward progress even though it is not internally wedged. Previously,
wq_watchdog_timer_fn() only compared wall-clock time against
pool->last_progress_ts and the touched timestamps, so external CPU
starvation triggered false-positive "BUG: workqueue lockup" reports and
panic_on_wq_watchdog() panics. In addition, show_cpu_pool_busy_workers()
checked task_is_running(), which is true for any runnable task waiting on a
runqueue rather than only tasks actively executing on a CPU; as a result,
starved off-CPU workers were dumped as stall culprits and suppressed both
show_pool_no_running_worker() and trigger_single_cpu_backtrace() on the
stalled CPU.

Add external CPU starvation detection to the workqueue watchdog under
CONFIG_WQ_WATCHDOG so confirmed starvation time is discounted from stall
detection. Record worker->watchdog_start_runtime when starting work in
process_one_work() or managing workers in manage_workers(), and accumulate
completed session deltas into pool->retired_runtime under pool->lock.
Sample off-CPU worker runtime via read_off_cpu_runtime() and
pool_sample_workers() (verifying !p->on_cpu and unchanged context-switch
counts), and in pool_is_cpu_starved() confirm starvation only when all
online allowed CPUs are busy, no worker is on-CPU, at least one worker is
runnable off-CPU on a busy online CPU (via worker_is_runnable(), checking
task_is_running(), on_rq, !is_blocked, and !se.sched_delayed), and
aggregate worker CPU runtime over the confirmation window is less than 1/16
of wall time. Advance pool->watchdog_ts only by the confirmed starved
interval (clamped to now - thresh), poll at half the watchdog threshold (or
the confirmation interval while confirming a baseline), and clamp touched
timestamps via wq_watchdog_clamp_touched() instead of resetting them on
every pass.

Also fix stall diagnostics in show_cpu_pool_busy_workers() by checking
worker->task->on_cpu instead of task_is_running() so off-CPU workers do not
hide the backtrace of the stalled CPU. Update show_pool_no_running_worker()
to print runnable off-CPU busy workers (avoiding duplicates with
pool->last_woken_worker) and only report trouble waking an idle worker when
no runnable worker is found.

Fixes: 82607adcf9cd ("workqueue: implement lockup detector")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+8b4bc69c56da2e366dd5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8b4bc69c56da2e366dd5
Link: https://syzkaller.appspot.com/ai_job?id=33413acb-a6c4-4243-8491-1a0a0bc1bece
To: <linux-kernel@vger.kernel.org>
To: "Tejun Heo" <tj@kernel.org>
Cc: "Lai Jiangshan" <jiangshanlai@gmail.com>

---
diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index ad16a1ce6..f23d6fd7a 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -241,6 +241,15 @@ struct worker_pool {
 	int			refcnt;		/* PL: refcnt for unbound pools */
 #ifdef CONFIG_PREEMPT_RT
 	spinlock_t		cb_lock;	/* BH worker cancel lock */
+#endif
+#ifdef CONFIG_WQ_WATCHDOG
+	u64			retired_runtime;	/* L: runtime of completed sessions */
+	u64			sample_runtime;		/* WD: aggregate runtime at sample_ts */
+	unsigned long		sample_ts;		/* WD: timestamp of runtime baseline */
+	unsigned long		watchdog_ts;		/* WD: last confirmed starvation ts */
+	unsigned long		watchdog_progress_ts;	/* WD: last_progress_ts of episode */
+	bool			watchdog_active;	/* WD: episode state initialized */
+	bool			sample_valid;		/* WD: runtime baseline anchored */
 #endif
 	/*
 	 * Destruction of pool is RCU protected to allow dereferences
@@ -1507,7 +1516,7 @@ void wq_worker_running(struct task_struct *task)
 	 * CPU intensive auto-detection cares about how long a work item hogged
 	 * CPU without sleeping. Reset the starting timestamp on wakeup.
 	 */
-	worker->current_at = READ_ONCE(worker->task->se.sum_exec_runtime);
+	WRITE_ONCE(worker->current_at, READ_ONCE(worker->task->se.sum_exec_runtime));
 
 	WRITE_ONCE(worker->sleeping, 0);
 }
@@ -1570,7 +1579,7 @@ void wq_worker_tick(struct task_struct *task)
 	struct worker *worker = kthread_data(task);
 	struct pool_workqueue *pwq = worker->current_pwq;
 	struct worker_pool *pool = worker->pool;
-	u64 delta;
+	u64 current_at, delta;
 
 	if (!pwq)
 		return;
@@ -1596,8 +1605,10 @@ void wq_worker_tick(struct task_struct *task)
 	 * double decrements. The task is releasing the CPU anyway. Let's skip.
 	 * We probably want to make this prettier in the future.
 	 */
+	current_at = READ_ONCE(worker->current_at);
+
 	if ((worker->flags & WORKER_NOT_RUNNING) || READ_ONCE(worker->sleeping) ||
-	    READ_ONCE(worker->task->se.sum_exec_runtime) - worker->current_at <
+	    READ_ONCE(worker->task->se.sum_exec_runtime) - current_at <
 	    wq_cpu_intensive_thresh_us * NSEC_PER_USEC)
 		return;
 
@@ -1612,7 +1623,7 @@ void wq_worker_tick(struct task_struct *task)
 
 	raw_spin_unlock(&pool->lock);
 
-	delta = READ_ONCE(worker->task->se.sum_exec_runtime) - worker->current_at;
+	delta = READ_ONCE(worker->task->se.sum_exec_runtime) - current_at;
 	trace_workqueue_cpu_intensive(pwq, worker->current_work,
 				      worker->current_func,
 				      div_u64(delta, NSEC_PER_USEC));
@@ -3374,9 +3385,32 @@ static bool manage_workers(struct worker *worker)
 
 	pool->flags |= POOL_MANAGER_ACTIVE;
 	pool->manager = worker;
+#ifdef CONFIG_WQ_WATCHDOG
+	if (worker->task) {
+		/*
+		 * @worker is current; scheduler updates sum_exec_runtime with
+		 * plain writes on this CPU, and an advisory snapshot suffices.
+		 */
+		u64 rt = data_race(READ_ONCE(worker->task->se.sum_exec_runtime));
+
+		worker->watchdog_start_runtime = rt;
+	}
+#endif
 
 	maybe_create_worker(pool);
 
+#ifdef CONFIG_WQ_WATCHDOG
+	if (worker->task) {
+		/*
+		 * @worker is current; scheduler updates sum_exec_runtime with
+		 * plain writes on this CPU, and an advisory snapshot suffices.
+		 */
+		u64 rt = data_race(READ_ONCE(worker->task->se.sum_exec_runtime));
+
+		if (rt > worker->watchdog_start_runtime)
+			pool->retired_runtime += rt - worker->watchdog_start_runtime;
+	}
+#endif
 	pool->manager = NULL;
 	pool->flags &= ~POOL_MANAGER_ACTIVE;
 	rcuwait_wake_up(&manager_wait);
@@ -3429,8 +3463,18 @@ __acquires(&pool->lock)
 	worker->current_work = work;
 	worker->current_func = work->func;
 	worker->current_pwq = pwq;
-	if (worker->task)
-		worker->current_at = READ_ONCE(worker->task->se.sum_exec_runtime);
+	if (worker->task) {
+		/*
+		 * @worker is current; scheduler updates sum_exec_runtime with
+		 * plain writes on this CPU, and an advisory snapshot suffices.
+		 */
+		u64 rt = data_race(READ_ONCE(worker->task->se.sum_exec_runtime));
+
+		WRITE_ONCE(worker->current_at, rt);
+#ifdef CONFIG_WQ_WATCHDOG
+		worker->watchdog_start_runtime = rt;
+#endif
+	}
 	worker->current_start = jiffies;
 	work_data = *work_data_bits(work);
 	worker->current_color = get_work_color(work_data);
@@ -3560,6 +3604,18 @@ __acquires(&pool->lock)
 
 	/* we're done with it, release */
 	hash_del(&worker->hentry);
+#ifdef CONFIG_WQ_WATCHDOG
+	if (worker->task) {
+		/*
+		 * @worker is current; scheduler updates sum_exec_runtime with
+		 * plain writes on this CPU, and an advisory snapshot suffices.
+		 */
+		u64 rt = data_race(READ_ONCE(worker->task->se.sum_exec_runtime));
+
+		if (rt > worker->watchdog_start_runtime)
+			pool->retired_runtime += rt - worker->watchdog_start_runtime;
+	}
+#endif
 	worker->current_work = NULL;
 	worker->current_func = NULL;
 	worker->current_pwq = NULL;
@@ -8069,27 +8125,59 @@ static unsigned int wq_panic_on_stall_time;
 module_param_named(panic_on_stall_time, wq_panic_on_stall_time, uint, 0644);
 MODULE_PARM_DESC(panic_on_stall_time, "Panic if stall exceeds this many seconds (0=disabled)");
 
+static bool worker_is_runnable(struct task_struct *p)
+{
+	if (!task_is_running(p))
+		return false;
+
+	/*
+	 * Advisory check without rq->lock: scheduler updates these single-byte
+	 * fields with plain writes under rq->lock, so transient races only
+	 * affect diagnostics or defer starvation detection to the next sample.
+	 */
+	return data_race(!READ_ONCE(p->is_blocked) && READ_ONCE(p->on_rq) &&
+			 !READ_ONCE(p->se.sched_delayed));
+}
+
 /*
- * Report that a pool has no worker in running state, which is a sign that the
- * pool may be stuck. Print pool info. Must be called with pool->lock held and
- * inside a printk_deferred_enter/exit region.
+ * Report that a pool has no worker actively running on a CPU, which is a sign
+ * that the pool may be stuck or CPU-starved. Print pool info, any runnable
+ * off-CPU busy workers, and the last woken worker. Must be called with
+ * pool->lock held.
  */
 static void show_pool_no_running_worker(struct worker_pool *pool)
 {
+	bool found_runnable = false;
+	struct worker *worker;
+	int bkt;
+
 	lockdep_assert_held(&pool->lock);
 
 	printk_deferred_enter();
-	pr_info("pool %d: no worker in running state, cpu=%d is %s (nr_workers=%d nr_idle=%d)\n",
+	pr_info("pool %d: no worker running on CPU, cpu=%d is %s (nr_workers=%d nr_idle=%d)\n",
 		pool->id, pool->cpu,
 		idle_cpu(pool->cpu) ? "idle" : "busy",
 		pool->nr_workers, pool->nr_idle);
-	pr_info("The pool might have trouble waking an idle worker.\n");
+	hash_for_each(pool->busy_hash, bkt, worker, hentry) {
+		if (!worker_is_runnable(worker->task))
+			continue;
+		found_runnable = true;
+		if (worker != pool->last_woken_worker) {
+			pr_info("Backtrace of runnable off-CPU worker:\n");
+			sched_show_task(worker->task);
+		}
+	}
 	/*
 	 * last_woken_worker and its task are valid here: set_worker_dying()
 	 * clears it under pool->lock before setting WORKER_DIE, so if
 	 * last_woken_worker is non-NULL the kthread has not yet exited and
 	 * worker->task is still alive.
 	 */
+	if (pool->last_woken_worker &&
+	    worker_is_runnable(pool->last_woken_worker->task))
+		found_runnable = true;
+	if (!found_runnable)
+		pr_info("The pool might have trouble waking an idle worker.\n");
 	if (pool->last_woken_worker) {
 		pr_info("Backtrace of last woken worker:\n");
 		sched_show_task(pool->last_woken_worker->task);
@@ -8118,7 +8206,7 @@ static void show_cpu_pool_busy_workers(struct worker_pool *pool)
 
 	hash_for_each(pool->busy_hash, bkt, worker, hentry) {
 		/* Skip workers that are not actively running on the CPU. */
-		if (!task_is_running(worker->task))
+		if (!READ_ONCE(worker->task->on_cpu))
 			continue;
 
 		found_running = true;
@@ -8196,19 +8284,319 @@ static void panic_on_wq_watchdog(unsigned int stall_time_sec)
 
 static void wq_watchdog_reset_touched(void)
 {
+	unsigned long now = jiffies;
 	int cpu;
 
-	wq_watchdog_touched = jiffies;
+	WRITE_ONCE(wq_watchdog_touched, now);
 	for_each_possible_cpu(cpu)
-		per_cpu(wq_watchdog_touched_cpu, cpu) = jiffies;
+		WRITE_ONCE(per_cpu(wq_watchdog_touched_cpu, cpu), now);
+}
+
+static void wq_watchdog_clamp_touched(unsigned long now, unsigned long thresh)
+{
+	unsigned long clamp_ts = now - thresh;
+	unsigned long touched;
+	int cpu;
+
+	touched = READ_ONCE(wq_watchdog_touched);
+	if (time_before(touched, clamp_ts))
+		try_cmpxchg(&wq_watchdog_touched, &touched, clamp_ts);
+
+	for_each_possible_cpu(cpu) {
+		unsigned long *cpu_touched = per_cpu_ptr(&wq_watchdog_touched_cpu, cpu);
+
+		touched = READ_ONCE(*cpu_touched);
+		if (time_before(touched, clamp_ts))
+			try_cmpxchg(cpu_touched, &touched, clamp_ts);
+	}
+}
+
+static bool pool_cpus_busy(struct worker_pool *pool)
+{
+	const struct cpumask *mask;
+	bool found_online = false;
+	int cpu;
+
+	lockdep_assert_held(&pool->lock);
+
+	if (is_percpu_pool(pool)) {
+		if (!(pool->flags & POOL_DISASSOCIATED))
+			return cpu_online(pool->cpu) && !idle_cpu(pool->cpu);
+		mask = wq_unbound_cpumask;
+	} else {
+		mask = pool_allowed_cpus(pool);
+	}
+
+	for_each_online_cpu(cpu) {
+		/*
+		 * @mask may be updated concurrently under wq_pool_mutex;
+		 * an advisory check without that mutex is benign as a stale
+		 * bit only affects this watchdog sample.
+		 */
+		if (!data_race(cpumask_test_cpu(cpu, mask)))
+			continue;
+		found_online = true;
+		if (idle_cpu(cpu))
+			return false;
+	}
+
+	if (!found_online) {
+		for_each_online_cpu(cpu) {
+			if (idle_cpu(cpu))
+				return false;
+		}
+	}
+
+	return true;
+}
+
+static bool pool_any_worker_on_cpu(struct worker_pool *pool)
+{
+	struct worker *worker;
+	int bkt;
+
+	lockdep_assert_held(&pool->lock);
+
+	/*
+	 * Pairs with smp_store_release(&prev->on_cpu, 0) in finish_task() so
+	 * observing !on_cpu ensures prior switch-out updates are visible.
+	 */
+	if (pool->manager && smp_load_acquire(&pool->manager->task->on_cpu))
+		return true;
+
+	list_for_each_entry(worker, &pool->idle_list, entry) {
+		/* Pairs with finish_task() smp_store_release(&prev->on_cpu, 0). */
+		if (smp_load_acquire(&worker->task->on_cpu))
+			return true;
+	}
+
+	hash_for_each(pool->busy_hash, bkt, worker, hentry) {
+		/* Pairs with finish_task() smp_store_release(&prev->on_cpu, 0). */
+		if (smp_load_acquire(&worker->task->on_cpu))
+			return true;
+	}
+
+	return false;
+}
+
+static bool worker_on_busy_cpu(struct worker *worker)
+{
+	unsigned int cpu = task_cpu(worker->task);
+
+	return cpu_online(cpu) && !idle_cpu(cpu);
+}
+
+static bool read_off_cpu_runtime(struct task_struct *p, u64 *rt)
+{
+	unsigned long csw;
+
+	/*
+	 * Context-switch counts are plain-written under rq->lock; a race here
+	 * is benign because the post-read checks below discard any sample
+	 * taken across a concurrent schedule.
+	 */
+	csw = data_race(READ_ONCE(p->nvcsw)) + data_race(READ_ONCE(p->nivcsw));
+	/* Order initial nvcsw/nivcsw loads before reading p->on_cpu. */
+	smp_rmb();
+	/*
+	 * Pairs with smp_store_release(&prev->on_cpu, 0) in finish_task() so
+	 * off-CPU runtime and switch counts from switch-out are visible.
+	 */
+	if (smp_load_acquire(&p->on_cpu))
+		return false;
+	/*
+	 * Scheduler updates sum_exec_runtime with plain writes; a race if @p
+	 * schedules in concurrently is discarded by the re-checks below.
+	 */
+	*rt = data_race(READ_ONCE(p->se.sum_exec_runtime));
+	/* Order sum_exec_runtime load before re-checking on_cpu and csw. */
+	smp_rmb();
+	/*
+	 * Pairs with finish_task() smp_store_release(&prev->on_cpu, 0) to
+	 * confirm @p stayed off-CPU across the runtime read.
+	 */
+	if (smp_load_acquire(&p->on_cpu))
+		return false;
+	/*
+	 * Benign race with __schedule()'s plain writes to nvcsw/nivcsw; any
+	 * change indicates @p ran during sampling and rejects the snapshot.
+	 */
+	if (data_race(READ_ONCE(p->nvcsw)) + data_race(READ_ONCE(p->nivcsw)) != csw)
+		return false;
+
+	return true;
+}
+
+static bool pool_sample_workers(struct worker_pool *pool, u64 *runtime_sum,
+				bool *has_runnable)
+{
+	u64 runtime = pool->retired_runtime;
+	struct worker *worker;
+	bool runnable = false;
+	int bkt;
+
+	lockdep_assert_held(&pool->lock);
+
+	if (pool->manager) {
+		struct task_struct *p = pool->manager->task;
+		u64 rt;
+
+		if (!read_off_cpu_runtime(p, &rt))
+			return false;
+		if (worker_is_runnable(p) && worker_on_busy_cpu(pool->manager))
+			runnable = true;
+		if (rt > pool->manager->watchdog_start_runtime)
+			runtime += rt - pool->manager->watchdog_start_runtime;
+	}
+
+	list_for_each_entry(worker, &pool->idle_list, entry) {
+		struct task_struct *p = worker->task;
+
+		/*
+		 * Pairs with smp_store_release(&prev->on_cpu, 0) in
+		 * finish_task() so off-CPU scheduler state is visible.
+		 */
+		if (smp_load_acquire(&p->on_cpu))
+			return false;
+		if (worker_is_runnable(p) && worker_on_busy_cpu(worker))
+			runnable = true;
+	}
+
+	hash_for_each(pool->busy_hash, bkt, worker, hentry) {
+		struct task_struct *p = worker->task;
+		u64 rt;
+
+		if (!read_off_cpu_runtime(p, &rt))
+			return false;
+		if (worker_is_runnable(p) && worker_on_busy_cpu(worker))
+			runnable = true;
+		if (rt > worker->watchdog_start_runtime)
+			runtime += rt - worker->watchdog_start_runtime;
+	}
+
+	/*
+	 * Re-verify !on_cpu across all workers so a worker that scheduled in
+	 * during sampling cannot leave an inconsistent snapshot.
+	 */
+	smp_rmb();
+	if (pool_any_worker_on_cpu(pool))
+		return false;
+
+	*runtime_sum = runtime;
+	*has_runnable = runnable;
+	return true;
+}
+
+/*
+ * Check whether @pool is stalled solely due to external CPU starvation rather
+ * than an internal workqueue lockup or CPU-hogging worker. Sampling and
+ * evaluation use a single cumulative runtime baseline (sample_ts,
+ * sample_runtime) anchored per last_progress_ts episode. A kthread-backed pool
+ * is confirmed externally CPU-starved if all its online allowed CPUs are busy,
+ * no worker of @pool is currently executing on a CPU, at least one worker is
+ * runnable off-CPU on a busy online CPU, and aggregate worker CPU runtime over
+ * the full elapsed window (now - sample_ts, including completed sessions via
+ * retired_runtime) is negligible. Only when starvation is confirmed do we
+ * advance watchdog_ts by the confirmed starved delta (clamped to now - thresh)
+ * and refresh the baseline.
+ */
+static bool pool_is_cpu_starved(struct worker_pool *pool, unsigned long now,
+				unsigned long thresh, unsigned long confirm,
+				bool *confirm_pending)
+{
+	bool has_runnable = false;
+	u64 cur_runtime = 0;
+	u64 exec_ns, wall_ns;
+
+	lockdep_assert_held(&pool->lock);
+
+	if (pool->flags & POOL_BH)
+		return false;
+
+	if (!pool->watchdog_active ||
+	    pool->watchdog_progress_ts != pool->last_progress_ts) {
+		pool->watchdog_progress_ts = pool->last_progress_ts;
+		pool->watchdog_ts = pool->last_progress_ts;
+		pool->watchdog_active = true;
+		pool->sample_valid = false;
+	}
+
+	if (!pool_cpus_busy(pool)) {
+		pool->sample_valid = false;
+		return false;
+	}
+
+	if (!pool_sample_workers(pool, &cur_runtime, &has_runnable)) {
+		pool->sample_valid = false;
+		return false;
+	}
+
+	if (!has_runnable) {
+		pool->sample_valid = false;
+		return false;
+	}
+
+	if (!pool->sample_valid) {
+		pool->sample_ts = now;
+		pool->sample_runtime = cur_runtime;
+		pool->sample_valid = true;
+		*confirm_pending = true;
+		return true;
+	}
+
+	if (time_before(now, pool->sample_ts + confirm)) {
+		*confirm_pending = true;
+		return true;
+	}
+
+	wall_ns = jiffies64_to_nsecs(now - pool->sample_ts);
+	exec_ns = cur_runtime > pool->sample_runtime ?
+		  cur_runtime - pool->sample_runtime : 0;
+	if (exec_ns >= wall_ns / 16) {
+		pool->sample_ts = now;
+		pool->sample_runtime = cur_runtime;
+		return false;
+	}
+
+	pool->watchdog_ts += now - pool->sample_ts;
+	if (time_before(pool->watchdog_ts, now - thresh))
+		pool->watchdog_ts = now - thresh;
+	pool->sample_ts = now;
+	pool->sample_runtime = cur_runtime;
+	return true;
+}
+
+static unsigned long pool_watchdog_ts(struct worker_pool *pool,
+				      unsigned long pool_ts,
+				      unsigned long touched)
+{
+	unsigned long ts = pool_ts;
+
+	if (pool->watchdog_active) {
+		if (pool->watchdog_progress_ts == pool_ts) {
+			ts = pool->watchdog_ts;
+		} else {
+			pool->watchdog_active = false;
+			pool->sample_valid = false;
+		}
+	}
+
+	if (time_after(touched, ts))
+		ts = touched;
+
+	return ts;
 }
 
 static void wq_watchdog_timer_fn(struct timer_list *unused)
 {
 	unsigned long thresh = READ_ONCE(wq_watchdog_thresh) * HZ;
+	unsigned long interval = max(thresh / 2, 1UL);
+	unsigned long confirm = min_t(unsigned long, max(thresh / 4, 1UL), 2 * HZ);
+	unsigned long next_delay = interval;
 	unsigned int max_stall_time = 0;
 	bool lockup_detected = false;
 	bool cpu_pool_stall = false;
+	bool confirm_pending = false;
 	unsigned long now = jiffies;
 	struct worker_pool *pool;
 	unsigned int stall_time;
@@ -8219,10 +8607,14 @@ static void wq_watchdog_timer_fn(struct timer_list *unused)
 
 	for_each_pool(pool, pi) {
 		unsigned long pool_ts, touched, ts;
+		bool worklist_empty, cpu_starved;
 
 		pool->cpu_stall = false;
-		if (list_empty(&pool->worklist))
+		if (list_empty(&pool->worklist)) {
+			pool->watchdog_active = false;
+			pool->sample_valid = false;
 			continue;
+		}
 
 		/*
 		 * If a virtual machine is stopped by the host it can look to
@@ -8237,13 +8629,11 @@ static void wq_watchdog_timer_fn(struct timer_list *unused)
 			touched = READ_ONCE(wq_watchdog_touched);
 		pool_ts = READ_ONCE(pool->last_progress_ts);
 
-		if (time_after(pool_ts, touched))
-			ts = pool_ts;
-		else
-			ts = touched;
+		ts = pool_watchdog_ts(pool, pool_ts, touched);
 
 		/*
-		 * Did we stall?
+		 * Did we stall, or reach the sub-thresh interval to sample
+		 * and refresh external CPU starvation?
 		 *
 		 * Do a lockless check first to do not disturb the system.
 		 *
@@ -8254,28 +8644,56 @@ static void wq_watchdog_timer_fn(struct timer_list *unused)
 		 * than adding another barrier into __queue_work() which
 		 * is a hotter path.
 		 */
-		if (time_after(now, ts + thresh)) {
-			scoped_guard(raw_spinlock_irqsave, &pool->lock) {
+		if (time_before(now, ts + interval)) {
+			next_delay = min_t(unsigned long, next_delay,
+					   (ts + interval) - now);
+			continue;
+		}
+
+		scoped_guard(raw_spinlock_irqsave, &pool->lock) {
+			worklist_empty = list_empty(&pool->worklist);
+			if (worklist_empty) {
+				pool->watchdog_active = false;
+				pool->sample_valid = false;
+				cpu_starved = false;
+			} else {
 				pool_ts = pool->last_progress_ts;
-				if (time_after(pool_ts, touched))
-					ts = pool_ts;
+				ts = pool_watchdog_ts(pool, pool_ts, touched);
+				if (time_before(now, ts + interval)) {
+					cpu_starved = false;
+				} else {
+					cpu_starved = pool_is_cpu_starved(pool, now,
+									  thresh,
+									  confirm,
+									  &confirm_pending);
+					ts = pool_watchdog_ts(pool, pool_ts, touched);
+				}
+			}
+		}
+		if (worklist_empty)
+			continue;
+		if (cpu_starved || !time_after(now, ts + thresh)) {
+			if (!cpu_starved) {
+				if (time_before(now, ts + interval))
+					next_delay = min_t(unsigned long, next_delay,
+							   (ts + interval) - now);
 				else
-					ts = touched;
+					next_delay = min_t(unsigned long, next_delay,
+							   (ts + thresh + 1) - now);
 			}
-			if (!time_after(now, ts + thresh))
-				continue;
+			continue;
+		}
 
-			lockup_detected = true;
-			stall_time = jiffies_to_msecs(now - pool_ts) / 1000;
-			max_stall_time = max(max_stall_time, stall_time);
-			if (is_percpu_pool(pool) && !(pool->flags & POOL_BH)) {
-				pool->cpu_stall = true;
-				cpu_pool_stall = true;
-			}
-			pr_emerg("BUG: workqueue lockup - pool");
-			pr_cont_pool_info(pool);
-			pr_cont(" stuck for %us!\n", stall_time);
+		lockup_detected = true;
+		stall_time = jiffies_to_msecs(now - pool_ts) / 1000;
+		max_stall_time = max(max_stall_time, stall_time);
+		if (is_percpu_pool(pool) && !(pool->flags & POOL_BH)) {
+			pool->cpu_stall = true;
+			cpu_pool_stall = true;
 		}
+		pr_emerg("BUG: workqueue lockup - pool");
+		pr_cont_pool_info(pool);
+		pr_cont(" stuck for %us!\n", stall_time);
 	}
 
 	if (lockup_detected)
@@ -8284,11 +8702,17 @@ static void wq_watchdog_timer_fn(struct timer_list *unused)
 	if (cpu_pool_stall)
 		show_cpu_pools_busy_workers();
 
-	if (lockup_detected)
+	if (lockup_detected) {
 		panic_on_wq_watchdog(max_stall_time);
+		wq_watchdog_reset_touched();
+		next_delay = interval;
+	} else {
+		wq_watchdog_clamp_touched(now, thresh);
+		if (confirm_pending)
+			next_delay = min(next_delay, confirm);
+	}
 
-	wq_watchdog_reset_touched();
-	mod_timer(&wq_watchdog_timer, jiffies + thresh);
+	mod_timer(&wq_watchdog_timer, jiffies + next_delay);
 }
 
 notrace void wq_watchdog_touch(int cpu)
@@ -8298,7 +8722,7 @@ notrace void wq_watchdog_touch(int cpu)
 	unsigned long now = jiffies;
 
 	if (cpu >= 0)
-		per_cpu(wq_watchdog_touched_cpu, cpu) = now;
+		WRITE_ONCE(per_cpu(wq_watchdog_touched_cpu, cpu), now);
 	else
 		WARN_ONCE(1, "%s should be called with valid CPU", __func__);
 
@@ -8309,13 +8733,26 @@ notrace void wq_watchdog_touch(int cpu)
 
 static void wq_watchdog_set_thresh(unsigned long thresh)
 {
+	struct worker_pool *pool;
+	int pi;
+
 	wq_watchdog_thresh = 0;
 	timer_delete_sync(&wq_watchdog_timer);
 
+	rcu_read_lock();
+	for_each_pool(pool, pi) {
+		pool->watchdog_active = false;
+		pool->sample_valid = false;
+	}
+	rcu_read_unlock();
+
 	if (thresh) {
+		unsigned long thresh_jiffies = thresh * HZ;
+
 		wq_watchdog_thresh = thresh;
 		wq_watchdog_reset_touched();
-		mod_timer(&wq_watchdog_timer, jiffies + thresh * HZ);
+		mod_timer(&wq_watchdog_timer,
+			  jiffies + max(thresh_jiffies / 2, 1UL));
 	}
 }
 
diff --git a/kernel/workqueue_internal.h b/kernel/workqueue_internal.h
index 8def1ddc5..f653c9349 100644
--- a/kernel/workqueue_internal.h
+++ b/kernel/workqueue_internal.h
@@ -31,7 +31,7 @@ struct worker {
 	struct work_struct	*current_work;	/* K: work being processed and its */
 	work_func_t		current_func;	/* K: function */
 	struct pool_workqueue	*current_pwq;	/* K: pwq */
-	u64			current_at;	/* K: runtime at start or last wakeup */
+	u64			current_at;	/* S: runtime at start or last wakeup */
 	unsigned long		current_start;	/* K: start time of current work item */
 	unsigned int		current_color;	/* K: color */
 
@@ -60,6 +60,9 @@ struct worker {
 
 	/* used only by rescuers to point to the target workqueue */
 	struct workqueue_struct	*rescue_wq;	/* I: the workqueue to rescue */
+#ifdef CONFIG_WQ_WATCHDOG
+	u64			watchdog_start_runtime; /* L: runtime at busy/manager start */
+#endif
 };
 
 /**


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
