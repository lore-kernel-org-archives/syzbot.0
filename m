Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719502;
	b=ZKom8Me7Y2mV0Awke1CVcsV95+7lBqM9HLiHvo8OEG7fzhBMU5t4SeKS8U7SE3T5zRRQ
	 vAWl1xyvUceDrF8ASPVYCFHGgbPfrI3F0AjWdCRmDJhtZjISzyJNEOgxT/XDMiuafe5tL
	 Z0g2VpyrEIoDcdKA+Jy8Lp64HDKeGiddPQUr70UsBwAKl2Ny0SDZHmCzLgcB87qSazwbH
	 i34ospiX1hZtA08tUgpmpwAOUs25FfV/dRCCuqnu8lF2G5RrAgRhPkqFKm+wQX54VEdoM
	 mRiJDMgUa+IzLtlI4Q9+N7R018K1zrtPdX6E5pRmMTXS0GiPWmWxLeupg7fhgb6grAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YaZJBm3NKDtv54xv0h41NBNzGbL/doIJ7puarUgRf1I=;
	b=GQGii2Gl4V5keBf8nRk8jvtPElAzxhIbwZ9iGFz3ULzU80W4CvWTgaQtoInI6NNd3ETo
	 d0FZowJxb4K4dSbkZeD2WaUzv73uLwXCREnBJjeUX/86KzfsxAsjoGQ+DbxU85xQtYxuc
	 2h43JoF06zaU4dTy4a0Nc35KuEaC6DEVJ7wd5RdCTAERVb6IgcJLYOzXUoR7IFh73bpqY
	 WU5+dSoEfjuNd4gOULgUAxJhXXkbAB94Nr/sFJv9uWqhtTRSqnhfcTrTlDOz2+ZdNR9pM
	 cE89rchE4wuM7jre09KSiMUvl4zxn19ZwuurJ6VT0h0DmAFqRPdqz3wd7XqLChlOjKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAkkyB1L;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEED606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 12:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CEED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAkkyB1L
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso6711673a12.3
        for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 04:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719500; x=1799324300; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YaZJBm3NKDtv54xv0h41NBNzGbL/doIJ7puarUgRf1I=;
        b=lAkkyB1LzqKOP+jpiPpj0nV/c0uBhoqEJ99sG1f75Qvo74ewc52GNkrJdeAq69sLhD
         Rip6X5NusCy86Rgf8Mg2WXckXF7IsSVRXlbOgJRKTDH5gh1FUY/+m56+cB7GrmKVLour
         FHCn9mECk8AWBCyC28VRxszssVfGYnXpnzMFq46+jo3fdkNlg/htMuCWFB6vq4kRE07a
         EGkqBLSEJDKcgKzVlg49k/FyYtBBFUPNya9s6yaaVm8p9rY2h6dM7KqJ87S0hDwknQ1T
         bq5Mq8ftUEGka8D86pgZFLjUY7BPomCQ0LouaiC6VYC5Kg2J9yVpwuFK8MY9L9jdeaSq
         wAlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719500; x=1799324300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YaZJBm3NKDtv54xv0h41NBNzGbL/doIJ7puarUgRf1I=;
        b=GIs571a9d3gpGYeZ49QBQAABSdwMAhvEVnFTGIWZ+JGBoTc+O1fFM4L+lxWE5JC/5z
         DPnFMuVBfkdHdYhwA766PLkhf2tVGsRg8rtY+95xnjiaIXcgPStQvrEEEotm3RD7b1VC
         V7jYgNiBxK7ntOP601D7VQRePxi84OSLdZrIBFCgRRjt4y4b30hGr1ms/Ej7MsAb7Lll
         Z0FH+73HOw3/NH98ZQuzMn7GP3S3h8ceCoirwe7hHb5vq1PL5TXcu+sw3hb63BCmetRt
         6rbErg2kUABnph/CHVi8++MLYPBoQvDtekxk7BUQycaZMvArTT5BGmw/Y9RPExry5tej
         Dlaw==
X-Forwarded-Encrypted: i=1; AL+hErEP9NNiA5/10mEnfIOROjOczd2QNbmWw361/60Y4VJ0g4pVgM+B9zU5ijtfJBtWqS+2nroZ7UA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGbXwAl3Bm3J7vBQ5JNlD+8pJMw9W3Rf9EjhUJrxrbD8mxPJ+Ys
	FljN/d+H0sJRHaK5EEIlT6LwW0z5yrygOxXggTFifGCEHFKA650yPhVb
X-Gm-Gg: AZFdTZdQuVoMJIzP+iQlm4P/0irbXt3hq3sO/83yzfyxReFy18oDMxaz7LWClV7bjYF
	FR5oRDeUm3Qc21vStCLhrm2cUt20l4Xi9j/FyT1MDam9JCDRh3DoRCvWS+Wv6pTzgtpPCLV8fdI
	djzHUiUW7b/NF0Tj+Sz+s1r64PTHCRduMhBT0ll+8XGGQBNvexVx4arN6PXdxeHA31IaurzHrbM
	p8NGPkZCRfZk7QJyGFNSbFM1f3FhoFQQEgk31fB40DDuwxXLqjScULYl3q7ef/B09DFE1JzhtAF
	EP4U6S98IXXYVe5Ou3JttN4DD470i0rBagAuuyxT6NUdRWjSk2sf4WS6djWmizjM+y9WN97vayV
	EZrNeelUqdhAZzSuEDIci80nH23DKx9EBGEwiBDr8LzKBTxX0IPeeMHoyZy1WW6cIA+lV8KSyM8
	nmkvYuac45uZq4vLSZZsZsYcKJ702ncyJ12NOxMo7k4jv/FFp2QadtutYD29Idebe/ODfaWaxDl
	ZQbRchYQFUBGRfD9xXUOnPR9J/iNhsHkOmazjwmQxTtN/fGHRnNmQOLZ31Oe11f4//ZOg2udsEw
	Q6C6bjJBDey0EvGyIfqxgRoOIxxXnlbr19IeUIicuz1jTU+TVOphqd47kEIZNPgb4w8eWj5UnTP
	mDfRFt2NhhZoYyVJzH4nIwArP
X-Received: by 2002:a05:6402:2707:b0:6c7:5de1:b7a5 with SMTP id 4fb4d7f45d1cf-6d2ff5e571amr13752646a12.15.1798719500204;
        Thu, 31 Dec 2026 04:18:20 -0800 (PST)
Received: from localhost ([188.146.172.74])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfeee4f53bsm9681724a12.35.2026.12.31.04.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:18:19 -0800 (PST)
Date: Thu, 31 Dec 2026 13:18:18 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v9] net/sched: taprio: stop advance_timer for
 constant schedules
Message-ID: <3mysxi6emskc4phw3nnyzn74tzvj44pqqdoj4j7hqxegg7p3vm@bcb3o2f4tgcm>
References: <e16fd650-84ef-449d-88ed-109d4d9e92e6@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e16fd650-84ef-449d-88ed-109d4d9e92e6@mail.kernel.org>

Required changes:
- Code: Keep the one-entry, interval-equals-cycle predicate, the dormant
  timer, and the administrative wakeup. Restore the established ordinary
  periodic path: keep the original first-run branch, calculate the outgoing
  gate close and budgets before schedule promotion, clear current_entry
  during ordinary setup, and retain the existing hrtimer expiry policy.
  Preserve the publish-before-retire handoff and cancel the callback before
  taking current_entry_lock. This is the narrow direction implemented by
  golden v4; do not carry its identity or text into the syzbot patch.

- Commit message: Keep oKeep the explanation of the constant callback loop and
  dormant timer. After narrowing the code, describe constant activation and
  administrative replacement without claiming that the periodic rewrite is
  part of the fix. Keep the commit message short, precise and non-ambigous.

The assembled message also needs formatter-owned submission corrections:
drop the email-less Assisted-by trailer and add stable@vger.kernel.org to the
commit metadata and recipient route. Those blockers do not change the code
review above.

Kind Regards,
BART CHRONOWSKI

On Tue, Dec 29, 2026 at 04:07:13PM +0000, syzbot wrote:
> In software-timer mode, advance_sched() unconditionally calls
> hrtimer_set_expires() and returns HRTIMER_RESTART even when the operational
> schedule consists of a single entry whose interval equals cycle_time.
> Because the gate state never changes under such a constant-gate schedule,
> re-arming advance_timer every cycle creates an unnecessary timer callback
> loop. With small intervals, the repeated callbacks can overwhelm the CPU
> and trigger RCU stalls:
> 
> rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> RIP: advance_sched
> Call Trace:
>  __run_hrtimer
>  __hrtimer_run_queues
>  hrtimer_interrupt
>  local_apic_timer_interrupt
>  __sysvec_apic_timer_interrupt
>  sysvec_apic_timer_interrupt
> 
> Add taprio_sched_is_constant() to identify single-entry schedules whose
> interval equals cycle_time. In advance_sched(), return HRTIMER_NORESTART
> instead of re-arming advance_timer whenever the active operational schedule
> is constant, keeping the software timer dormant after activation until a
> new admin schedule is installed. Also return HRTIMER_NORESTART if oper or
> current_entry is missing and no admin schedule is pending.
> 
> When promoting an admin schedule (including when replacing a constant
> operational schedule or when should_change_schedules() triggers), jump to
> promote_admin, refresh budgets via taprio_set_budgets(), and publish
> q->current_entry before calling switch_schedules() to retire the old
> schedule. Remove the rcu_assign_pointer(q->current_entry, NULL) call from
> setup_first_end_time() so installing a new admin schedule does not clear
> the live operational entry pointer.
> 
> Because advance_timer now stays dormant while a constant schedule is
> active, change the hrtimer_setup() guard in taprio_change() from
> !hrtimer_active(&q->advance_timer) to !oper && !admin so the timer is only
> initialized when no schedule is installed. In the non-full-offload update
> path, cancel advance_timer before acquiring current_entry_lock, replace
> admin_sched before calling taprio_start_sched(), and pass was_active so
> taprio_start_sched() preserves entry->end_time only for an active
> non-constant operational schedule and otherwise schedules the timer for the
> new admin start time.
> 
> Note that this keeps the timer dormant for constant-gate schedules once
> activated, but does not prevent timer overload for non-constant multi-entry
> schedules with very small intervals.
> 
> Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+f8850bc3986562f79619@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619
> Link: https://syzkaller.appspot.com/ai_job?id=7d9f274c-9161-4925-bbb7-d917a2ba5065
> To: "David S. Miller" <davem@davemloft.net>
> To: "Eric Dumazet" <edumazet@google.com>
> To: "Jamal Hadi Salim" <jhs@mojatatu.com>
> To: "Jiri Pirko" <jiri@resnulli.us>
> To: "Jakub Kicinski" <kuba@kernel.org>
> To: <netdev@vger.kernel.org>
> To: "Paolo Abeni" <pabeni@redhat.com>
> To: "Vinicius Costa Gomes" <vinicius.gomes@intel.com>
> Cc: "Simon Horman" <horms@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v9:
> - Replaced the overdue-cycle catch-up, KTIME_MAX clamping, and 64-bit
> gate-duration/budget changes with constant-schedule detection via
> taprio_sched_is_constant().
> - Updated advance_sched() to return HRTIMER_NORESTART when the active
> schedule is constant or when no schedule is pending, leaving advance_timer
> dormant after activation until a new admin schedule is installed.
> - Consolidated admin schedule promotion in advance_sched() to refresh
> budgets and publish current_entry before calling switch_schedules(), and
> removed the current_entry reset from setup_first_end_time().
> - Changed the hrtimer_setup() guard in taprio_change() from
> !hrtimer_active(&q->advance_timer) to !oper && !admin so dormant constant
> schedules do not reinitialize the timer.
> - Updated taprio_change() to cancel advance_timer before acquiring
> current_entry_lock, replace admin_sched before calling
> taprio_start_sched(), and pass was_active so taprio_start_sched() only
> preserves entry->end_time for an active non-constant operational schedule.
> - Updated the commit description to reflect the constant-gate callback loop
> and dormant timer behavior and removed the overdue-cycle, gate-budget, and
> test-run claims.
> 
> v8:
> - Track cycle_start_time and cycle_initialized in struct sched_gate_list and skip elapsed cycles via cycle_start_time in advance_sched().
> - Add taprio_ktime_add_ns() to saturate time calculations at KTIME_MAX and stop re-arming advance_timer when now reaches KTIME_MAX.
> - Add taprio_set_entry_gates() to compute effective gate close times and 64-bit budgets under an explicit cycle_time.
> - Use div64_u64_rem() with saturation in taprio_get_start_time() and check hrtimer_active() in taprio_start_sched().
> https://lore.kernel.org/all/6f0c7f79-ecca-4f19-9cc9-38f9d950fb7d@mail.kernel.org/T/
> 
> v7:
> - Narrow the commit description claim about timer expiration guarantees to reflect that overdue expirations are clamped to now + 1 ns unless now reaches KTIME_MAX.
> - Add overflow protection when calculating skipped cycles and cycle_end_time near KTIME_MAX.
> - Introduce taprio_admin_switch_time() helper to safely compute admin schedule switch boundaries with underflow checks.
> - Switch entry budgets to atomic64_t to prevent overflow with large intervals.
> - Re-arm the advance timer via hrtimer_start() returning HRTIMER_NORESTART.
> - Drop the duration parameter from taprio_set_budgets().
> https://lore.kernel.org/all/02b82ad9-cb50-40a5-aab9-75d8754ccf24@mail.kernel.org/T/
> 
> v6:
> - Account for cycle_time_extension when calculating cycle catch-up before an admin schedule switch.
> - Restart catch-up loop after switching to an admin schedule in advance_sched().
> - Update taprio_set_budgets() and gate close times to use actual entry duration and gate mask.
> - Avoid resetting current_entry in setup_first_end_time() when configuring an admin schedule.
> https://lore.kernel.org/all/0423fb98-9248-4f3a-88d2-6e8fe89c26ea@mail.kernel.org/T/
> 
> v5:
> - Drop cycle_interval_sum and do not modify parse_taprio_schedule().
> - Avoid skipping past pending admin schedule base time during cycle catch-up.
> - Advance overdue entries within the cycle using a loop bounded by oper->num_entries.
> - Clamp timer expiration to at least now + 1 ns if still overdue.
> - Fix should_restart_cycle() to check for end_time >= cycle_end_time.
> - Handle cycle_end_time capping for the first entry in setup_first_end_time().
> https://lore.kernel.org/all/2fcb3fdb-42b4-4a7a-bf17-3b5a422bfa75@mail.kernel.org/T/
> 
> v4:
> - Replace admission-time interval rejection with bounded catch-up in advance_sched().
> - Arithmetically advance overdue full periods instead of walking individual entries.
> - Record cycle_interval_sum in parse_taprio_schedule() to determine the cycle period.
> - Set timer expiration before releasing current_entry_lock.
> https://lore.kernel.org/all/a75dd710-09c2-4dce-bc7b-65fd6c4be4d8@mail.kernel.org/T/
> 
> v3:
> - Reject intervals smaller than 100 us at admission time for software TAPRIO schedules instead of modifying advance_sched().
> - Drop catch-up cycle arithmetic, loop iteration limits, and physical expiration fallbacks from advance_sched().
> https://lore.kernel.org/all/ecbfe945-f1ab-45de-aaa0-b9b57ae730c2@mail.kernel.org/T/
> 
> v2:
> - Removed the 1 microsecond admission policy for software taprio.
> - Reduced the loop iteration limit from 2048 to 32 to avoid softirq stalls.
> - Added handling for administrative schedules during fast-forwarding to avoid overshooting `admin->base_time`.
> - Split logical schedule deadline (`end_time`) and physical timer expiration (`expires`).
> - Updated the fallback mechanism to request a physical expiration 1 microsecond in the future relative to the current time rather than yielding the CPU.
> - Optimized gate close time calculation to only run once after the loop if not already calculated.
> https://lore.kernel.org/all/03dbde3b-8c45-46b6-8291-dd12bcc3120c@mail.kernel.org/T/
> 
> v1:
> https://lore.kernel.org/all/bc6a8890-9230-489a-bbce-5c255c1ef01a@mail.kernel.org/T/
> ---
> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 299234a5f..9b6809ada 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -869,6 +869,17 @@ static struct sk_buff *taprio_dequeue(struct Qdisc *sch)
>  	return skb;
>  }
>  
> +static bool taprio_sched_is_constant(const struct sched_gate_list *sched)
> +{
> +	struct sched_entry *first;
> +
> +	if (!sched || sched->num_entries != 1)
> +		return false;
> +
> +	first = list_first_entry(&sched->entries, struct sched_entry, list);
> +	return first->interval == sched->cycle_time;
> +}
> +
>  static bool should_restart_cycle(const struct sched_gate_list *oper,
>  				 const struct sched_entry *entry)
>  {
> @@ -924,6 +935,7 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  	int num_tc = netdev_get_num_tc(dev);
>  	struct sched_entry *entry, *next;
>  	struct Qdisc *sch = q->root;
> +	enum hrtimer_restart ret;
>  	ktime_t end_time;
>  	int tc;
>  
> @@ -935,20 +947,12 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  	admin = rcu_dereference_protected(q->admin_sched,
>  					  lockdep_is_held(&q->current_entry_lock));
>  
> -	if (!oper)
> -		switch_schedules(q, &admin, &oper);
> -
> -	/* This can happen in two cases: 1. this is the very first run
> -	 * of this function (i.e. we weren't running any schedule
> -	 * previously); 2. The previous schedule just ended. The first
> -	 * entry of all schedules are pre-calculated during the
> -	 * schedule initialization.
> -	 */
> -	if (unlikely(!entry || entry->end_time == oper->base_time)) {
> -		next = list_first_entry(&oper->entries, struct sched_entry,
> -					list);
> -		end_time = next->end_time;
> -		goto first_run;
> +	if (unlikely(!oper || !entry) || taprio_sched_is_constant(oper)) {
> +		if (unlikely(!admin)) {
> +			spin_unlock(&q->current_entry_lock);
> +			return HRTIMER_NORESTART;
> +		}
> +		goto promote_admin;
>  	}
>  
>  	if (should_restart_cycle(oper, entry)) {
> @@ -963,6 +967,9 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  	end_time = ktime_add_ns(entry->end_time, next->interval);
>  	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
>  
> +	if (should_change_schedules(admin, oper, end_time))
> +		goto promote_admin;
> +
>  	for (tc = 0; tc < num_tc; tc++) {
>  		if (next->gate_duration[tc] == oper->cycle_time)
>  			next->gate_close_time[tc] = KTIME_MAX;
> @@ -971,29 +978,36 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  								 next->gate_duration[tc]);
>  	}
>  
> -	if (should_change_schedules(admin, oper, end_time)) {
> -		switch_schedules(q, &admin, &oper);
> -		/* After changing schedules, the next entry is the first one
> -		 * in the new schedule, with a pre-calculated end_time.
> -		 */
> -		next = list_first_entry(&oper->entries, struct sched_entry, list);
> -		end_time = next->end_time;
> -	}
> -
>  	next->end_time = end_time;
>  	taprio_set_budgets(q, oper, next);
> +	rcu_assign_pointer(q->current_entry, next);
> +	goto done;
>  
> -first_run:
> +promote_admin:
> +	/* After changing schedules, the next entry is the first one
> +	 * in the new schedule, with a pre-calculated end_time.
> +	 * Publish the new first entry before retiring the old schedule.
> +	 */
> +	next = list_first_entry(&admin->entries, struct sched_entry, list);
> +	end_time = next->end_time;
> +	taprio_set_budgets(q, admin, next);
>  	rcu_assign_pointer(q->current_entry, next);
> -	spin_unlock(&q->current_entry_lock);
> +	switch_schedules(q, &admin, &oper);
>  
> -	hrtimer_set_expires(&q->advance_timer, end_time);
> +done:
> +	if (taprio_sched_is_constant(oper)) {
> +		ret = HRTIMER_NORESTART;
> +	} else {
> +		hrtimer_set_expires(&q->advance_timer, end_time);
> +		ret = HRTIMER_RESTART;
> +	}
> +	spin_unlock(&q->current_entry_lock);
>  
>  	rcu_read_lock();
>  	__netif_schedule(sch);
>  	rcu_read_unlock();
>  
> -	return HRTIMER_RESTART;
> +	return ret;
>  }
>  
>  static const struct nla_policy entry_policy[TCA_TAPRIO_SCHED_ENTRY_MAX + 1] = {
> @@ -1264,22 +1278,25 @@ static void setup_first_end_time(struct taprio_sched *q,
>  		else
>  			first->gate_close_time[tc] = ktime_add_ns(base, first->gate_duration[tc]);
>  	}
> -
> -	rcu_assign_pointer(q->current_entry, NULL);
>  }
>  
> -static void taprio_start_sched(struct Qdisc *sch,
> -			       ktime_t start, struct sched_gate_list *new)
> +static void taprio_start_sched(struct Qdisc *sch, ktime_t start,
> +			       bool was_active)
>  {
>  	struct taprio_sched *q = qdisc_priv(sch);
> -	ktime_t expires;
> +	struct sched_gate_list *oper;
> +	ktime_t expires = KTIME_MAX;
> +	struct sched_entry *entry;
>  
>  	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
>  		return;
>  
> -	expires = hrtimer_get_expires(&q->advance_timer);
> -	if (expires == 0)
> -		expires = KTIME_MAX;
> +	oper = rcu_dereference_protected(q->oper_sched,
> +					 lockdep_is_held(&q->current_entry_lock));
> +	entry = rcu_dereference_protected(q->current_entry,
> +					  lockdep_is_held(&q->current_entry_lock));
> +	if (was_active && oper && !taprio_sched_is_constant(oper) && entry)
> +		expires = entry->end_time;
>  
>  	/* If the new schedule starts before the next expiration, we
>  	 * reprogram it to the earliest one, so we change the admin
> @@ -1948,7 +1965,7 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
>  
>  	if (!TXTIME_ASSIST_IS_ENABLED(q->flags) &&
>  	    !FULL_OFFLOAD_IS_ENABLED(q->flags) &&
> -	    !hrtimer_active(&q->advance_timer)) {
> +	    !oper && !admin) {
>  		hrtimer_setup(&q->advance_timer, advance_sched, q->clockid, HRTIMER_MODE_ABS);
>  	}
>  
> @@ -1974,18 +1991,23 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
>  		if (admin)
>  			call_rcu(&admin->rcu, taprio_free_sched_cb);
>  	} else {
> +		bool was_active = false;
> +
>  		setup_first_end_time(q, new_admin, start);
>  
> +		if (!FULL_OFFLOAD_IS_ENABLED(q->flags))
> +			was_active = hrtimer_cancel(&q->advance_timer);
> +
>  		/* Protects against advance_sched() */
>  		spin_lock_irqsave(&q->current_entry_lock, flags);
>  
> -		taprio_start_sched(sch, start, new_admin);
> -
>  		admin = rcu_replace_pointer(q->admin_sched, new_admin,
>  					    lockdep_rtnl_is_held());
>  		if (admin)
>  			call_rcu(&admin->rcu, taprio_free_sched_cb);
>  
> +		taprio_start_sched(sch, start, was_active);
> +
>  		spin_unlock_irqrestore(&q->current_entry_lock, flags);
>  
>  		if (FULL_OFFLOAD_IS_ENABLED(q->flags))
> 
> 
> base-commit: 8cdeaa50eae8dad34885515f62559ee83e7e8dda
> -- 
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).
> 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
