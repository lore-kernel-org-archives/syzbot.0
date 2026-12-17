Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548139;
	b=LT+ZlBGS/60qY7qmv1WCnzB208XIQFMO09ZdLHbcESghlvxPoUHFCL4aHeFLyZay8N1m
	 fgTFOYO7/O4bx8kbJOOgAKJxUg4lc9eUjVj5yO87/MbS0rSBTMChJbV5z1MBX6nBmpiGv
	 C/ijnDGtJ+WUSr4vLYN1/UymWiH6w7tJwnrNB8ppaVfMCRHb+trb1r8RVTGuJp9xCxKzs
	 gCrYz3sNXX27twEHhIoihzHHD2EVKH1crIw+hzV6uSuikxZubDyYnqcSPsRoo3pWW1S7K
	 WwA7Avsoet7EXD7KlhuexAoTpM+kQtXxcFiFC8ep/N05tXFSykOL3eSFv2vW6YttYog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tng0CnveSr7bhet+BY4tWDANJD4tjiEXBpNTRmMYwGo=;
	b=uDWFtLJ809sRy/yyUwWVlr7VVPF+jxze1X567+OEMISU45HEkZSQzbxArkdWVtDPiZrV
	 u1/iBzbpOdRZtXIN/3VISmKYrIM4/x70dikE7pBrpmxxEaBYutcy3rc95B7o/IExkA8QC
	 yz16UDybJ1R7PirUoGkjDW0b27M3cXdcXyGri3Q3y7fWHqUQR2GcoDihSyOCWG9hsUnhG
	 9merVMwGjD961QWfWuHyD4p0tXA5tXEnYtMJGnnKhOt/g1nzW5xQBBFkjva4wXC4z6v4D
	 2bPtV0RMnZI1taFxwsRaS9yjC5NVRJaYvA9e0yTqlNSCYlj5PJohFG9Sf6FaskmNG6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKJCnITh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A4E606A31D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 22:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKJCnITh
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-702fd86d674so1131101eaf.2
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 14:55:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548137; cv=none;
        d=google.com; s=arc-20260327;
        b=ebrmEO4Tvm/EqjjaiRXdofUM1cf2h7V5H/j8TgAY1XbXtgnNgFJfwvM8HfHCOWpHIS
         aPHqOsrxJqFMShQcDsBRq3uOZ7wpwCBcsC1uWajfLDUQdmusH4bm7Em9NMiVmDzTrfWf
         FDx7fnH8SCVjiyq7oBMsRaE2vgxW4beqorF7VVbIT6ijNYtUu36J1q1P7HNCgum4P2w3
         r+8uIufAW8KR7egk9dD6Qd6lYuF+S4rQIx0KEBB4/0A6umiYbLykdFMgfFOeYuOa+X+S
         Igi2bkvxfWzRj5W/w5bFShCI9iMyGGywtGwKV7udYDwKJu37aGk4tHAvGYxws1eOzZVq
         Z7Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tng0CnveSr7bhet+BY4tWDANJD4tjiEXBpNTRmMYwGo=;
        fh=UcLeBlddEW/HeIACX46yT1hfaPp8+N9hy4hVXoPYBHk=;
        b=H4G1o3OC5lQtnpKSAocow4h1WA/pHWtgnOvG6qDU27TtpByGRWWy9zGShZYywbGXqg
         Y6oyU8Bl/Lc/wsy/Npbco2QASOVegvAIFcvdofCcWX5ykANCewTjrBnr3gBPWZv6qxYz
         JRkB1GgyeP7WGGHbtWmpR3g9rjHN0RaWGReTLbg83xDzYpV0SheqMMuEmKRB1At6smLb
         vSjIYqnpX2hu07tpOR95cGj1kiN/th6gMOPEVQUomcAmHISFKt/d2TKy9UPWfDaVylIz
         Vw1KfU6sLGonOqXCFmgdtRmnBywITJLZuxuS0JlPDUzVKoSVh+SZfSKBXFx0AntYAvVq
         iADA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548137; x=1798152937; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tng0CnveSr7bhet+BY4tWDANJD4tjiEXBpNTRmMYwGo=;
        b=EKJCnITheAWq+eKtmu9KtzriuH9jYHj2j2Sxah6aFMoekmiU8Muos9Ce+w4p+k/TdW
         Hmm8WRPtPu2NLICursKy5Af7J++urgY9OXKTxHWdV6AXhwbfUNcW+/1rRUHf4hjg9UKF
         bjIZ0f2aNYC2Ke9+dvGL6OhuktPE7B/AWVNY3NAFAoBTYccSCgZugHKJ5J0S4cqeE9vL
         7rwfFqMG0DdY8p3lddzwSkz+KP3qJIteeqjKwKxidwbwi7BzhmigGJstV1DToTp7ET9X
         vRpeiUc8Z1kZ89GW7WmKehXTeOqMKAIGci9K3j4uMUHOE5WGqhxP8iJBgMa6GxIR/XSU
         GU+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548137; x=1798152937;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tng0CnveSr7bhet+BY4tWDANJD4tjiEXBpNTRmMYwGo=;
        b=HWdEg6hu+SC2XxdZ9kt35V6jP1oSD1//aGdC0pxXfU02Cjhiny3ipDf/iW9sMmdTYH
         ciFXKA95DMXJ0TYdcxW+8AVzmmVaSd7c394AOkLMGeDBGcm8JC2Uu3UzyI9ii8kRPzNx
         X0bbbApSUBnouUCNgJi2GnDTyPzb+ppNtUOAz/JFykJSCj5hpfUvORowu9ZYviCIXWDT
         efT8z1+PVnLgwPIaL8wIzVao/iw99AB5xdfk+qfTQkHie+G29dEJZ3PYAuDbqR5lXPBG
         XzdghZMpATXC3tQciZK4ZYscoQNho7qzpTCpEwQc25KJ1vO/xFnKq7rrOMa+sn8y+rbC
         ORMg==
X-Forwarded-Encrypted: i=1; AL+hErE7d0+NLuZCfyMaOUp5aFSSiOCXcqbjMBFcWF+IdrTFHHrrqzlJr/6ZIyq6YzO7Nd7QjG3Ft00=@lists.linux.dev
X-Gm-Message-State: AB4q+uH98mkY8Yfst7Ic/Na3ZgiSNSpnhJ6iRx7ub5rvy4NzzUY5QMmn
	lPa/QfM+wV0zMhu3FtuZ1m8TgKNKrHxxsZPZ3eJtshAkknttQx9d6tYalGEu8BIGqT8dpmQmIzy
	y0+w6ADgHvjb+B2bYiraD12rkpzYdNj6lMXWPRXdmFqNW42kk209vn7rs
X-Gm-Gg: AZFdTZendNTegRfama/segxcIQkc43EJa1nJQ5V2JpurXwcldGHrdr4/PBUP4E19jHt
	9DZ6E6Zjo1J/qogawu8k7AgNJSyVklfu3+vqAp98R8Nqg+2/CjYwF26TyMwgFSAjoYPUt9NxlIW
	BS2sWyIypL+JXP+uZDXHo4iLbU0E2zDzie+VvbEINHlxpBMwYhhCm/C50ZbR2zP3G2KDCVy+wXF
	38FkhkpNbq4buEaD4Zm8B18vM58oqmvcyJgQEjAeFQe2yjsVKqJzv20MMvsb1LOh26p+it7/q43
	2xN44HBHNhyhJpe+D/robrkxSuWQ5+LUCkRpIrlGIbojF409YJ1O3fohGL738nUdbN//dXUZh0X
	tpg9nA1sydPGPvrVNBOKJNwCzRD9k62A6veugoN8M76QysoLhE0v0nQxQ1NHnvPrYpIYfBNbyzq
	OGz4DzHBpaoW1V/Z+sgule+sQg6YeKe5GG5FLt74YnxDbUfafaaPMjv7Rscw+FrBtQ8GM6G7fH6
	ZoGWSaX7qwbym51TzkitSuMJi6UuoE=
X-Received: by 2002:a05:6820:c2c3:20b0:71d:88e8:ca00 with SMTP id
 006d021491bc7-725e31b9885mr1821580eaf.89.1797548136661; Thu, 17 Dec 2026
 14:55:36 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <58a4b814-ead6-4010-a743-489f1d3fc1ba@mail.kernel.org>
In-Reply-To: <58a4b814-ead6-4010-a743-489f1d3fc1ba@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 17 Dec 2026 23:55:24 +0100
X-Gm-Features: Aa3M54qkiYfBMNpv7DV7nYph4JchfG9VOq1ByfksDWjvLhKySPn9hD8HbwPrzBY
Message-ID: <CANp29Y59h_TwWbOfGDcXFMTBg45zgvSCvh5egj14nkMxP=iabg@mail.gmail.com>
Subject: Re: [PATCH RFC] workqueue: Fix false lockups and worker dumps on CPU starvation
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject


On Thu, Dec 17, 2026 at 9:07=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> When a kthread-backed worker pool has pending work on pool->worklist and
> its workers are externally starved of CPU time (for example, by
> higher-priority tasks monopolizing the pool's allowed CPUs), the pool mak=
es
> no forward progress even though it is not internally wedged. Previously,
> wq_watchdog_timer_fn() only compared wall-clock time against
> pool->last_progress_ts and the touched timestamps, so external CPU
> starvation triggered false-positive "BUG: workqueue lockup" reports and
> panic_on_wq_watchdog() panics. In addition, show_cpu_pool_busy_workers()
> checked task_is_running(), which is true for any runnable task waiting on=
 a
> runqueue rather than only tasks actively executing on a CPU; as a result,
> starved off-CPU workers were dumped as stall culprits and suppressed both
> show_pool_no_running_worker() and trigger_single_cpu_backtrace() on the
> stalled CPU.
>
> Add external CPU starvation detection to the workqueue watchdog under
> CONFIG_WQ_WATCHDOG so confirmed starvation time is discounted from stall
> detection. Record worker->watchdog_start_runtime when starting work in
> process_one_work() or managing workers in manage_workers(), and accumulat=
e
> completed session deltas into pool->retired_runtime under pool->lock.
> Sample off-CPU worker runtime via read_off_cpu_runtime() and
> pool_sample_workers() (verifying !p->on_cpu and unchanged context-switch
> counts), and in pool_is_cpu_starved() confirm starvation only when all
> online allowed CPUs are busy, no worker is on-CPU, at least one worker is
> runnable off-CPU on a busy online CPU (via worker_is_runnable(), checking
> task_is_running(), on_rq, !is_blocked, and !se.sched_delayed), and
> aggregate worker CPU runtime over the confirmation window is less than 1/=
16
> of wall time. Advance pool->watchdog_ts only by the confirmed starved
> interval (clamped to now - thresh), poll at half the watchdog threshold (=
or
> the confirmation interval while confirming a baseline), and clamp touched
> timestamps via wq_watchdog_clamp_touched() instead of resetting them on
> every pass.
>
> Also fix stall diagnostics in show_cpu_pool_busy_workers() by checking
> worker->task->on_cpu instead of task_is_running() so off-CPU workers do n=
ot
> hide the backtrace of the stalled CPU. Update show_pool_no_running_worker=
()
> to print runnable off-CPU busy workers (avoiding duplicates with
> pool->last_woken_worker) and only report trouble waking an idle worker wh=
en
> no runnable worker is found.
>
> Fixes: 82607adcf9cd ("workqueue: implement lockup detector")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+8b4bc69c56da2e366dd5@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8b4bc69c56da2e366dd5
> Link: https://syzkaller.appspot.com/ai_job?id=3D33413acb-a6c4-4243-8491-1=
a0a0bc1bece
> To: <linux-kernel@vger.kernel.org>
> To: "Tejun Heo" <tj@kernel.org>
> Cc: "Lai Jiangshan" <jiangshanlai@gmail.com>
>
> ---
> diff --git a/kernel/workqueue.c b/kernel/workqueue.c
> index ad16a1ce6..f23d6fd7a 100644
> --- a/kernel/workqueue.c
> +++ b/kernel/workqueue.c
> @@ -241,6 +241,15 @@ struct worker_pool {
>         int                     refcnt;         /* PL: refcnt for unbound=
 pools */
>  #ifdef CONFIG_PREEMPT_RT
>         spinlock_t              cb_lock;        /* BH worker cancel lock =
*/
> +#endif
> +#ifdef CONFIG_WQ_WATCHDOG
> +       u64                     retired_runtime;        /* L: runtime of =
completed sessions */
> +       u64                     sample_runtime;         /* WD: aggregate =
runtime at sample_ts */
> +       unsigned long           sample_ts;              /* WD: timestamp =
of runtime baseline */
> +       unsigned long           watchdog_ts;            /* WD: last confi=
rmed starvation ts */
> +       unsigned long           watchdog_progress_ts;   /* WD: last_progr=
ess_ts of episode */
> +       bool                    watchdog_active;        /* WD: episode st=
ate initialized */
> +       bool                    sample_valid;           /* WD: runtime ba=
seline anchored */
>  #endif
>         /*
>          * Destruction of pool is RCU protected to allow dereferences
> @@ -1507,7 +1516,7 @@ void wq_worker_running(struct task_struct *task)
>          * CPU intensive auto-detection cares about how long a work item =
hogged
>          * CPU without sleeping. Reset the starting timestamp on wakeup.
>          */
> -       worker->current_at =3D READ_ONCE(worker->task->se.sum_exec_runtim=
e);
> +       WRITE_ONCE(worker->current_at, READ_ONCE(worker->task->se.sum_exe=
c_runtime));
>
>         WRITE_ONCE(worker->sleeping, 0);
>  }
> @@ -1570,7 +1579,7 @@ void wq_worker_tick(struct task_struct *task)
>         struct worker *worker =3D kthread_data(task);
>         struct pool_workqueue *pwq =3D worker->current_pwq;
>         struct worker_pool *pool =3D worker->pool;
> -       u64 delta;
> +       u64 current_at, delta;
>
>         if (!pwq)
>                 return;
> @@ -1596,8 +1605,10 @@ void wq_worker_tick(struct task_struct *task)
>          * double decrements. The task is releasing the CPU anyway. Let's=
 skip.
>          * We probably want to make this prettier in the future.
>          */
> +       current_at =3D READ_ONCE(worker->current_at);
> +
>         if ((worker->flags & WORKER_NOT_RUNNING) || READ_ONCE(worker->sle=
eping) ||
> -           READ_ONCE(worker->task->se.sum_exec_runtime) - worker->curren=
t_at <
> +           READ_ONCE(worker->task->se.sum_exec_runtime) - current_at <
>             wq_cpu_intensive_thresh_us * NSEC_PER_USEC)
>                 return;
>
> @@ -1612,7 +1623,7 @@ void wq_worker_tick(struct task_struct *task)
>
>         raw_spin_unlock(&pool->lock);
>
> -       delta =3D READ_ONCE(worker->task->se.sum_exec_runtime) - worker->=
current_at;
> +       delta =3D READ_ONCE(worker->task->se.sum_exec_runtime) - current_=
at;
>         trace_workqueue_cpu_intensive(pwq, worker->current_work,
>                                       worker->current_func,
>                                       div_u64(delta, NSEC_PER_USEC));
> @@ -3374,9 +3385,32 @@ static bool manage_workers(struct worker *worker)
>
>         pool->flags |=3D POOL_MANAGER_ACTIVE;
>         pool->manager =3D worker;
> +#ifdef CONFIG_WQ_WATCHDOG
> +       if (worker->task) {
> +               /*
> +                * @worker is current; scheduler updates sum_exec_runtime=
 with
> +                * plain writes on this CPU, and an advisory snapshot suf=
fices.
> +                */
> +               u64 rt =3D data_race(READ_ONCE(worker->task->se.sum_exec_=
runtime));
> +
> +               worker->watchdog_start_runtime =3D rt;
> +       }
> +#endif
>
>         maybe_create_worker(pool);
>
> +#ifdef CONFIG_WQ_WATCHDOG
> +       if (worker->task) {
> +               /*
> +                * @worker is current; scheduler updates sum_exec_runtime=
 with
> +                * plain writes on this CPU, and an advisory snapshot suf=
fices.
> +                */
> +               u64 rt =3D data_race(READ_ONCE(worker->task->se.sum_exec_=
runtime));
> +
> +               if (rt > worker->watchdog_start_runtime)
> +                       pool->retired_runtime +=3D rt - worker->watchdog_=
start_runtime;
> +       }
> +#endif
>         pool->manager =3D NULL;
>         pool->flags &=3D ~POOL_MANAGER_ACTIVE;
>         rcuwait_wake_up(&manager_wait);
> @@ -3429,8 +3463,18 @@ __acquires(&pool->lock)
>         worker->current_work =3D work;
>         worker->current_func =3D work->func;
>         worker->current_pwq =3D pwq;
> -       if (worker->task)
> -               worker->current_at =3D READ_ONCE(worker->task->se.sum_exe=
c_runtime);
> +       if (worker->task) {
> +               /*
> +                * @worker is current; scheduler updates sum_exec_runtime=
 with
> +                * plain writes on this CPU, and an advisory snapshot suf=
fices.
> +                */
> +               u64 rt =3D data_race(READ_ONCE(worker->task->se.sum_exec_=
runtime));
> +
> +               WRITE_ONCE(worker->current_at, rt);
> +#ifdef CONFIG_WQ_WATCHDOG
> +               worker->watchdog_start_runtime =3D rt;
> +#endif
> +       }
>         worker->current_start =3D jiffies;
>         work_data =3D *work_data_bits(work);
>         worker->current_color =3D get_work_color(work_data);
> @@ -3560,6 +3604,18 @@ __acquires(&pool->lock)
>
>         /* we're done with it, release */
>         hash_del(&worker->hentry);
> +#ifdef CONFIG_WQ_WATCHDOG
> +       if (worker->task) {
> +               /*
> +                * @worker is current; scheduler updates sum_exec_runtime=
 with
> +                * plain writes on this CPU, and an advisory snapshot suf=
fices.
> +                */
> +               u64 rt =3D data_race(READ_ONCE(worker->task->se.sum_exec_=
runtime));
> +
> +               if (rt > worker->watchdog_start_runtime)
> +                       pool->retired_runtime +=3D rt - worker->watchdog_=
start_runtime;
> +       }
> +#endif
>         worker->current_work =3D NULL;
>         worker->current_func =3D NULL;
>         worker->current_pwq =3D NULL;
> @@ -8069,27 +8125,59 @@ static unsigned int wq_panic_on_stall_time;
>  module_param_named(panic_on_stall_time, wq_panic_on_stall_time, uint, 06=
44);
>  MODULE_PARM_DESC(panic_on_stall_time, "Panic if stall exceeds this many =
seconds (0=3Ddisabled)");
>
> +static bool worker_is_runnable(struct task_struct *p)
> +{
> +       if (!task_is_running(p))
> +               return false;
> +
> +       /*
> +        * Advisory check without rq->lock: scheduler updates these singl=
e-byte
> +        * fields with plain writes under rq->lock, so transient races on=
ly
> +        * affect diagnostics or defer starvation detection to the next s=
ample.
> +        */
> +       return data_race(!READ_ONCE(p->is_blocked) && READ_ONCE(p->on_rq)=
 &&
> +                        !READ_ONCE(p->se.sched_delayed));
> +}
> +
>  /*
> - * Report that a pool has no worker in running state, which is a sign th=
at the
> - * pool may be stuck. Print pool info. Must be called with pool->lock he=
ld and
> - * inside a printk_deferred_enter/exit region.
> + * Report that a pool has no worker actively running on a CPU, which is =
a sign
> + * that the pool may be stuck or CPU-starved. Print pool info, any runna=
ble
> + * off-CPU busy workers, and the last woken worker. Must be called with
> + * pool->lock held.
>   */
>  static void show_pool_no_running_worker(struct worker_pool *pool)
>  {
> +       bool found_runnable =3D false;
> +       struct worker *worker;
> +       int bkt;
> +
>         lockdep_assert_held(&pool->lock);
>
>         printk_deferred_enter();
> -       pr_info("pool %d: no worker in running state, cpu=3D%d is %s (nr_=
workers=3D%d nr_idle=3D%d)\n",
> +       pr_info("pool %d: no worker running on CPU, cpu=3D%d is %s (nr_wo=
rkers=3D%d nr_idle=3D%d)\n",
>                 pool->id, pool->cpu,
>                 idle_cpu(pool->cpu) ? "idle" : "busy",
>                 pool->nr_workers, pool->nr_idle);
> -       pr_info("The pool might have trouble waking an idle worker.\n");
> +       hash_for_each(pool->busy_hash, bkt, worker, hentry) {
> +               if (!worker_is_runnable(worker->task))
> +                       continue;
> +               found_runnable =3D true;
> +               if (worker !=3D pool->last_woken_worker) {
> +                       pr_info("Backtrace of runnable off-CPU worker:\n"=
);
> +                       sched_show_task(worker->task);
> +               }
> +       }
>         /*
>          * last_woken_worker and its task are valid here: set_worker_dyin=
g()
>          * clears it under pool->lock before setting WORKER_DIE, so if
>          * last_woken_worker is non-NULL the kthread has not yet exited a=
nd
>          * worker->task is still alive.
>          */
> +       if (pool->last_woken_worker &&
> +           worker_is_runnable(pool->last_woken_worker->task))
> +               found_runnable =3D true;
> +       if (!found_runnable)
> +               pr_info("The pool might have trouble waking an idle worke=
r.\n");
>         if (pool->last_woken_worker) {
>                 pr_info("Backtrace of last woken worker:\n");
>                 sched_show_task(pool->last_woken_worker->task);
> @@ -8118,7 +8206,7 @@ static void show_cpu_pool_busy_workers(struct worke=
r_pool *pool)
>
>         hash_for_each(pool->busy_hash, bkt, worker, hentry) {
>                 /* Skip workers that are not actively running on the CPU.=
 */
> -               if (!task_is_running(worker->task))
> +               if (!READ_ONCE(worker->task->on_cpu))
>                         continue;
>
>                 found_running =3D true;
> @@ -8196,19 +8284,319 @@ static void panic_on_wq_watchdog(unsigned int st=
all_time_sec)
>
>  static void wq_watchdog_reset_touched(void)
>  {
> +       unsigned long now =3D jiffies;
>         int cpu;
>
> -       wq_watchdog_touched =3D jiffies;
> +       WRITE_ONCE(wq_watchdog_touched, now);
>         for_each_possible_cpu(cpu)
> -               per_cpu(wq_watchdog_touched_cpu, cpu) =3D jiffies;
> +               WRITE_ONCE(per_cpu(wq_watchdog_touched_cpu, cpu), now);
> +}
> +
> +static void wq_watchdog_clamp_touched(unsigned long now, unsigned long t=
hresh)
> +{
> +       unsigned long clamp_ts =3D now - thresh;
> +       unsigned long touched;
> +       int cpu;
> +
> +       touched =3D READ_ONCE(wq_watchdog_touched);
> +       if (time_before(touched, clamp_ts))
> +               try_cmpxchg(&wq_watchdog_touched, &touched, clamp_ts);
> +
> +       for_each_possible_cpu(cpu) {
> +               unsigned long *cpu_touched =3D per_cpu_ptr(&wq_watchdog_t=
ouched_cpu, cpu);
> +
> +               touched =3D READ_ONCE(*cpu_touched);
> +               if (time_before(touched, clamp_ts))
> +                       try_cmpxchg(cpu_touched, &touched, clamp_ts);
> +       }
> +}
> +
> +static bool pool_cpus_busy(struct worker_pool *pool)
> +{
> +       const struct cpumask *mask;
> +       bool found_online =3D false;
> +       int cpu;
> +
> +       lockdep_assert_held(&pool->lock);
> +
> +       if (is_percpu_pool(pool)) {
> +               if (!(pool->flags & POOL_DISASSOCIATED))
> +                       return cpu_online(pool->cpu) && !idle_cpu(pool->c=
pu);
> +               mask =3D wq_unbound_cpumask;
> +       } else {
> +               mask =3D pool_allowed_cpus(pool);
> +       }
> +
> +       for_each_online_cpu(cpu) {
> +               /*
> +                * @mask may be updated concurrently under wq_pool_mutex;
> +                * an advisory check without that mutex is benign as a st=
ale
> +                * bit only affects this watchdog sample.
> +                */
> +               if (!data_race(cpumask_test_cpu(cpu, mask)))
> +                       continue;
> +               found_online =3D true;
> +               if (idle_cpu(cpu))
> +                       return false;
> +       }
> +
> +       if (!found_online) {
> +               for_each_online_cpu(cpu) {
> +                       if (idle_cpu(cpu))
> +                               return false;
> +               }
> +       }
> +
> +       return true;
> +}
> +
> +static bool pool_any_worker_on_cpu(struct worker_pool *pool)
> +{
> +       struct worker *worker;
> +       int bkt;
> +
> +       lockdep_assert_held(&pool->lock);
> +
> +       /*
> +        * Pairs with smp_store_release(&prev->on_cpu, 0) in finish_task(=
) so
> +        * observing !on_cpu ensures prior switch-out updates are visible=
.
> +        */
> +       if (pool->manager && smp_load_acquire(&pool->manager->task->on_cp=
u))
> +               return true;
> +
> +       list_for_each_entry(worker, &pool->idle_list, entry) {
> +               /* Pairs with finish_task() smp_store_release(&prev->on_c=
pu, 0). */
> +               if (smp_load_acquire(&worker->task->on_cpu))
> +                       return true;
> +       }
> +
> +       hash_for_each(pool->busy_hash, bkt, worker, hentry) {
> +               /* Pairs with finish_task() smp_store_release(&prev->on_c=
pu, 0). */
> +               if (smp_load_acquire(&worker->task->on_cpu))
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
> +static bool worker_on_busy_cpu(struct worker *worker)
> +{
> +       unsigned int cpu =3D task_cpu(worker->task);
> +
> +       return cpu_online(cpu) && !idle_cpu(cpu);
> +}
> +
> +static bool read_off_cpu_runtime(struct task_struct *p, u64 *rt)
> +{
> +       unsigned long csw;
> +
> +       /*
> +        * Context-switch counts are plain-written under rq->lock; a race=
 here
> +        * is benign because the post-read checks below discard any sampl=
e
> +        * taken across a concurrent schedule.
> +        */
> +       csw =3D data_race(READ_ONCE(p->nvcsw)) + data_race(READ_ONCE(p->n=
ivcsw));
> +       /* Order initial nvcsw/nivcsw loads before reading p->on_cpu. */
> +       smp_rmb();
> +       /*
> +        * Pairs with smp_store_release(&prev->on_cpu, 0) in finish_task(=
) so
> +        * off-CPU runtime and switch counts from switch-out are visible.
> +        */
> +       if (smp_load_acquire(&p->on_cpu))
> +               return false;
> +       /*
> +        * Scheduler updates sum_exec_runtime with plain writes; a race i=
f @p
> +        * schedules in concurrently is discarded by the re-checks below.
> +        */
> +       *rt =3D data_race(READ_ONCE(p->se.sum_exec_runtime));
> +       /* Order sum_exec_runtime load before re-checking on_cpu and csw.=
 */
> +       smp_rmb();
> +       /*
> +        * Pairs with finish_task() smp_store_release(&prev->on_cpu, 0) t=
o
> +        * confirm @p stayed off-CPU across the runtime read.
> +        */
> +       if (smp_load_acquire(&p->on_cpu))
> +               return false;
> +       /*
> +        * Benign race with __schedule()'s plain writes to nvcsw/nivcsw; =
any
> +        * change indicates @p ran during sampling and rejects the snapsh=
ot.
> +        */
> +       if (data_race(READ_ONCE(p->nvcsw)) + data_race(READ_ONCE(p->nivcs=
w)) !=3D csw)
> +               return false;
> +
> +       return true;
> +}
> +
> +static bool pool_sample_workers(struct worker_pool *pool, u64 *runtime_s=
um,
> +                               bool *has_runnable)
> +{
> +       u64 runtime =3D pool->retired_runtime;
> +       struct worker *worker;
> +       bool runnable =3D false;
> +       int bkt;
> +
> +       lockdep_assert_held(&pool->lock);
> +
> +       if (pool->manager) {
> +               struct task_struct *p =3D pool->manager->task;
> +               u64 rt;
> +
> +               if (!read_off_cpu_runtime(p, &rt))
> +                       return false;
> +               if (worker_is_runnable(p) && worker_on_busy_cpu(pool->man=
ager))
> +                       runnable =3D true;
> +               if (rt > pool->manager->watchdog_start_runtime)
> +                       runtime +=3D rt - pool->manager->watchdog_start_r=
untime;
> +       }
> +
> +       list_for_each_entry(worker, &pool->idle_list, entry) {
> +               struct task_struct *p =3D worker->task;
> +
> +               /*
> +                * Pairs with smp_store_release(&prev->on_cpu, 0) in
> +                * finish_task() so off-CPU scheduler state is visible.
> +                */
> +               if (smp_load_acquire(&p->on_cpu))
> +                       return false;
> +               if (worker_is_runnable(p) && worker_on_busy_cpu(worker))
> +                       runnable =3D true;
> +       }
> +
> +       hash_for_each(pool->busy_hash, bkt, worker, hentry) {
> +               struct task_struct *p =3D worker->task;
> +               u64 rt;
> +
> +               if (!read_off_cpu_runtime(p, &rt))
> +                       return false;
> +               if (worker_is_runnable(p) && worker_on_busy_cpu(worker))
> +                       runnable =3D true;
> +               if (rt > worker->watchdog_start_runtime)
> +                       runtime +=3D rt - worker->watchdog_start_runtime;
> +       }
> +
> +       /*
> +        * Re-verify !on_cpu across all workers so a worker that schedule=
d in
> +        * during sampling cannot leave an inconsistent snapshot.
> +        */
> +       smp_rmb();
> +       if (pool_any_worker_on_cpu(pool))
> +               return false;
> +
> +       *runtime_sum =3D runtime;
> +       *has_runnable =3D runnable;
> +       return true;
> +}
> +
> +/*
> + * Check whether @pool is stalled solely due to external CPU starvation =
rather
> + * than an internal workqueue lockup or CPU-hogging worker. Sampling and
> + * evaluation use a single cumulative runtime baseline (sample_ts,
> + * sample_runtime) anchored per last_progress_ts episode. A kthread-back=
ed pool
> + * is confirmed externally CPU-starved if all its online allowed CPUs ar=
e busy,
> + * no worker of @pool is currently executing on a CPU, at least one work=
er is
> + * runnable off-CPU on a busy online CPU, and aggregate worker CPU runti=
me over
> + * the full elapsed window (now - sample_ts, including completed session=
s via
> + * retired_runtime) is negligible. Only when starvation is confirmed do =
we
> + * advance watchdog_ts by the confirmed starved delta (clamped to now - =
thresh)
> + * and refresh the baseline.
> + */
> +static bool pool_is_cpu_starved(struct worker_pool *pool, unsigned long =
now,
> +                               unsigned long thresh, unsigned long confi=
rm,
> +                               bool *confirm_pending)
> +{
> +       bool has_runnable =3D false;
> +       u64 cur_runtime =3D 0;
> +       u64 exec_ns, wall_ns;
> +
> +       lockdep_assert_held(&pool->lock);
> +
> +       if (pool->flags & POOL_BH)
> +               return false;
> +
> +       if (!pool->watchdog_active ||
> +           pool->watchdog_progress_ts !=3D pool->last_progress_ts) {
> +               pool->watchdog_progress_ts =3D pool->last_progress_ts;
> +               pool->watchdog_ts =3D pool->last_progress_ts;
> +               pool->watchdog_active =3D true;
> +               pool->sample_valid =3D false;
> +       }
> +
> +       if (!pool_cpus_busy(pool)) {
> +               pool->sample_valid =3D false;
> +               return false;
> +       }
> +
> +       if (!pool_sample_workers(pool, &cur_runtime, &has_runnable)) {
> +               pool->sample_valid =3D false;
> +               return false;
> +       }
> +
> +       if (!has_runnable) {
> +               pool->sample_valid =3D false;
> +               return false;
> +       }
> +
> +       if (!pool->sample_valid) {
> +               pool->sample_ts =3D now;
> +               pool->sample_runtime =3D cur_runtime;
> +               pool->sample_valid =3D true;
> +               *confirm_pending =3D true;
> +               return true;
> +       }
> +
> +       if (time_before(now, pool->sample_ts + confirm)) {
> +               *confirm_pending =3D true;
> +               return true;
> +       }
> +
> +       wall_ns =3D jiffies64_to_nsecs(now - pool->sample_ts);
> +       exec_ns =3D cur_runtime > pool->sample_runtime ?
> +                 cur_runtime - pool->sample_runtime : 0;
> +       if (exec_ns >=3D wall_ns / 16) {
> +               pool->sample_ts =3D now;
> +               pool->sample_runtime =3D cur_runtime;
> +               return false;
> +       }
> +
> +       pool->watchdog_ts +=3D now - pool->sample_ts;
> +       if (time_before(pool->watchdog_ts, now - thresh))
> +               pool->watchdog_ts =3D now - thresh;
> +       pool->sample_ts =3D now;
> +       pool->sample_runtime =3D cur_runtime;
> +       return true;
> +}
> +
> +static unsigned long pool_watchdog_ts(struct worker_pool *pool,
> +                                     unsigned long pool_ts,
> +                                     unsigned long touched)
> +{
> +       unsigned long ts =3D pool_ts;
> +
> +       if (pool->watchdog_active) {
> +               if (pool->watchdog_progress_ts =3D=3D pool_ts) {
> +                       ts =3D pool->watchdog_ts;
> +               } else {
> +                       pool->watchdog_active =3D false;
> +                       pool->sample_valid =3D false;
> +               }
> +       }
> +
> +       if (time_after(touched, ts))
> +               ts =3D touched;
> +
> +       return ts;
>  }
>
>  static void wq_watchdog_timer_fn(struct timer_list *unused)
>  {
>         unsigned long thresh =3D READ_ONCE(wq_watchdog_thresh) * HZ;
> +       unsigned long interval =3D max(thresh / 2, 1UL);
> +       unsigned long confirm =3D min_t(unsigned long, max(thresh / 4, 1U=
L), 2 * HZ);
> +       unsigned long next_delay =3D interval;
>         unsigned int max_stall_time =3D 0;
>         bool lockup_detected =3D false;
>         bool cpu_pool_stall =3D false;
> +       bool confirm_pending =3D false;
>         unsigned long now =3D jiffies;
>         struct worker_pool *pool;
>         unsigned int stall_time;
> @@ -8219,10 +8607,14 @@ static void wq_watchdog_timer_fn(struct timer_lis=
t *unused)
>
>         for_each_pool(pool, pi) {
>                 unsigned long pool_ts, touched, ts;
> +               bool worklist_empty, cpu_starved;
>
>                 pool->cpu_stall =3D false;
> -               if (list_empty(&pool->worklist))
> +               if (list_empty(&pool->worklist)) {
> +                       pool->watchdog_active =3D false;
> +                       pool->sample_valid =3D false;
>                         continue;
> +               }
>
>                 /*
>                  * If a virtual machine is stopped by the host it can loo=
k to
> @@ -8237,13 +8629,11 @@ static void wq_watchdog_timer_fn(struct timer_lis=
t *unused)
>                         touched =3D READ_ONCE(wq_watchdog_touched);
>                 pool_ts =3D READ_ONCE(pool->last_progress_ts);
>
> -               if (time_after(pool_ts, touched))
> -                       ts =3D pool_ts;
> -               else
> -                       ts =3D touched;
> +               ts =3D pool_watchdog_ts(pool, pool_ts, touched);
>
>                 /*
> -                * Did we stall?
> +                * Did we stall, or reach the sub-thresh interval to samp=
le
> +                * and refresh external CPU starvation?
>                  *
>                  * Do a lockless check first to do not disturb the system=
.
>                  *
> @@ -8254,28 +8644,56 @@ static void wq_watchdog_timer_fn(struct timer_lis=
t *unused)
>                  * than adding another barrier into __queue_work() which
>                  * is a hotter path.
>                  */
> -               if (time_after(now, ts + thresh)) {
> -                       scoped_guard(raw_spinlock_irqsave, &pool->lock) {
> +               if (time_before(now, ts + interval)) {
> +                       next_delay =3D min_t(unsigned long, next_delay,
> +                                          (ts + interval) - now);
> +                       continue;
> +               }
> +
> +               scoped_guard(raw_spinlock_irqsave, &pool->lock) {
> +                       worklist_empty =3D list_empty(&pool->worklist);
> +                       if (worklist_empty) {
> +                               pool->watchdog_active =3D false;
> +                               pool->sample_valid =3D false;
> +                               cpu_starved =3D false;
> +                       } else {
>                                 pool_ts =3D pool->last_progress_ts;
> -                               if (time_after(pool_ts, touched))
> -                                       ts =3D pool_ts;
> +                               ts =3D pool_watchdog_ts(pool, pool_ts, to=
uched);
> +                               if (time_before(now, ts + interval)) {
> +                                       cpu_starved =3D false;
> +                               } else {
> +                                       cpu_starved =3D pool_is_cpu_starv=
ed(pool, now,
> +                                                                        =
 thresh,
> +                                                                        =
 confirm,
> +                                                                        =
 &confirm_pending);
> +                                       ts =3D pool_watchdog_ts(pool, poo=
l_ts, touched);
> +                               }
> +                       }
> +               }
> +               if (worklist_empty)
> +                       continue;
> +               if (cpu_starved || !time_after(now, ts + thresh)) {
> +                       if (!cpu_starved) {
> +                               if (time_before(now, ts + interval))
> +                                       next_delay =3D min_t(unsigned lon=
g, next_delay,
> +                                                          (ts + interval=
) - now);
>                                 else
> -                                       ts =3D touched;
> +                                       next_delay =3D min_t(unsigned lon=
g, next_delay,
> +                                                          (ts + thresh +=
 1) - now);
>                         }
> -                       if (!time_after(now, ts + thresh))
> -                               continue;
> +                       continue;
> +               }
>
> -                       lockup_detected =3D true;
> -                       stall_time =3D jiffies_to_msecs(now - pool_ts) / =
1000;
> -                       max_stall_time =3D max(max_stall_time, stall_time=
);
> -                       if (is_percpu_pool(pool) && !(pool->flags & POOL_=
BH)) {
> -                               pool->cpu_stall =3D true;
> -                               cpu_pool_stall =3D true;
> -                       }
> -                       pr_emerg("BUG: workqueue lockup - pool");
> -                       pr_cont_pool_info(pool);
> -                       pr_cont(" stuck for %us!\n", stall_time);
> +               lockup_detected =3D true;
> +               stall_time =3D jiffies_to_msecs(now - pool_ts) / 1000;
> +               max_stall_time =3D max(max_stall_time, stall_time);
> +               if (is_percpu_pool(pool) && !(pool->flags & POOL_BH)) {
> +                       pool->cpu_stall =3D true;
> +                       cpu_pool_stall =3D true;
>                 }
> +               pr_emerg("BUG: workqueue lockup - pool");
> +               pr_cont_pool_info(pool);
> +               pr_cont(" stuck for %us!\n", stall_time);
>         }
>
>         if (lockup_detected)
> @@ -8284,11 +8702,17 @@ static void wq_watchdog_timer_fn(struct timer_lis=
t *unused)
>         if (cpu_pool_stall)
>                 show_cpu_pools_busy_workers();
>
> -       if (lockup_detected)
> +       if (lockup_detected) {
>                 panic_on_wq_watchdog(max_stall_time);
> +               wq_watchdog_reset_touched();
> +               next_delay =3D interval;
> +       } else {
> +               wq_watchdog_clamp_touched(now, thresh);
> +               if (confirm_pending)
> +                       next_delay =3D min(next_delay, confirm);
> +       }
>
> -       wq_watchdog_reset_touched();
> -       mod_timer(&wq_watchdog_timer, jiffies + thresh);
> +       mod_timer(&wq_watchdog_timer, jiffies + next_delay);
>  }
>
>  notrace void wq_watchdog_touch(int cpu)
> @@ -8298,7 +8722,7 @@ notrace void wq_watchdog_touch(int cpu)
>         unsigned long now =3D jiffies;
>
>         if (cpu >=3D 0)
> -               per_cpu(wq_watchdog_touched_cpu, cpu) =3D now;
> +               WRITE_ONCE(per_cpu(wq_watchdog_touched_cpu, cpu), now);
>         else
>                 WARN_ONCE(1, "%s should be called with valid CPU", __func=
__);
>
> @@ -8309,13 +8733,26 @@ notrace void wq_watchdog_touch(int cpu)
>
>  static void wq_watchdog_set_thresh(unsigned long thresh)
>  {
> +       struct worker_pool *pool;
> +       int pi;
> +
>         wq_watchdog_thresh =3D 0;
>         timer_delete_sync(&wq_watchdog_timer);
>
> +       rcu_read_lock();
> +       for_each_pool(pool, pi) {
> +               pool->watchdog_active =3D false;
> +               pool->sample_valid =3D false;
> +       }
> +       rcu_read_unlock();
> +
>         if (thresh) {
> +               unsigned long thresh_jiffies =3D thresh * HZ;
> +
>                 wq_watchdog_thresh =3D thresh;
>                 wq_watchdog_reset_touched();
> -               mod_timer(&wq_watchdog_timer, jiffies + thresh * HZ);
> +               mod_timer(&wq_watchdog_timer,
> +                         jiffies + max(thresh_jiffies / 2, 1UL));
>         }
>  }
>
> diff --git a/kernel/workqueue_internal.h b/kernel/workqueue_internal.h
> index 8def1ddc5..f653c9349 100644
> --- a/kernel/workqueue_internal.h
> +++ b/kernel/workqueue_internal.h
> @@ -31,7 +31,7 @@ struct worker {
>         struct work_struct      *current_work;  /* K: work being processe=
d and its */
>         work_func_t             current_func;   /* K: function */
>         struct pool_workqueue   *current_pwq;   /* K: pwq */
> -       u64                     current_at;     /* K: runtime at start or=
 last wakeup */
> +       u64                     current_at;     /* S: runtime at start or=
 last wakeup */
>         unsigned long           current_start;  /* K: start time of curre=
nt work item */
>         unsigned int            current_color;  /* K: color */
>
> @@ -60,6 +60,9 @@ struct worker {
>
>         /* used only by rescuers to point to the target workqueue */
>         struct workqueue_struct *rescue_wq;     /* I: the workqueue to re=
scue */
> +#ifdef CONFIG_WQ_WATCHDOG
> +       u64                     watchdog_start_runtime; /* L: runtime at =
busy/manager start */
> +#endif
>  };
>
>  /**
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/58a4b814-ead6-4010-a743-489f1d3fc1ba%40mail.kernel.org=
.
