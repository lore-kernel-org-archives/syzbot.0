Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389312;
	b=ECrzpogE+8qKT4IzbTyNGqYQHpkx8+WjsndKQXS40mBC3M2ZAmXR7MdQiQxPDu5wa/kt
	 gbsCGLdw8t7gDjwBnhK1b/kE51VsnDmtZbmsTZu2lVvTBcFeMQzHhsL4wabu9QYdqGvUs
	 J2gi0zcCpiRCiQh92tvZwW2KgnjJ5/rXppBwzldAB8vD6mCc1CnnJKAcbNLYx7jneDAO4
	 2HGem62xZOmFhGCpNHyI7JwDn8be1HLlTM4ASR45dcquilVsgUA1b8GrWqb4MyWagWbrR
	 yL0ffI6vYVr7OkbUwAwvXejD0FBqGMFe/5Gc1lMuv6JxppTC1reqhAA8lrc8a/B4dJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=5evTc4b5sVxxI6xAK+2H1qQRSCZPe4hby4Psl3ViR3I=;
	b=Q1vMt3Sn7ZVHREjdEIuMW4rSouXxo+a9ETSU66oW/P7b83boqwA2Es35WOox3dTcsqIz
	 ifmDL7PuqBK3SeZ91BIPnlFSFNd0/CJ56naOkYSq+BwQwEcpGLHvL14zUGWFoGnmXDiBr
	 5Jcy7QitZQXBwi1M2P3YVKe0LwVvbbsNlHNFa4tMkd/EmxJInAArRurg6V3xz3CQwWsAo
	 qVck5lA9NG+9it9nj3g4zBfPhF/PyWUDmwj4BdjPcnaklisw4pRuqdudUbr8nYMlflsGl
	 363rAE+IbHSptyMv+luEoVcAGzNLXq50j4H2x0TRuFVkT5o4hlvjWEhumnR1GmyJpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WrlR4/cS";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BE9606A322
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 13:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrlR4/cS
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so98416866b.1
        for <syzbot@lists.linux.dev>; Fri, 04 Dec 2026 05:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389310; x=1796994110; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5evTc4b5sVxxI6xAK+2H1qQRSCZPe4hby4Psl3ViR3I=;
        b=WrlR4/cSGhAN+jEi2QNqkTxk07ieP4UsTq6VGIzi+FVniHE37l4jpyAHpopKu9cgFm
         3rMvD5O5SA9bl4/a8nV5BHJypdBfDWtWGkjKFBidMAVArnL4vHpijbcqpsQMaiCCQRbR
         q/jHK87dBnr7zj6st9v01gsET+8NIA9Vg1OgURro3vRWU0Fc8YLptQ2e1JOxfGxivr2A
         KbCfU28rNc/d1TLtKwZ6WHBhSduFd5ve33+hSRAftoNbNpZKo+kWgFhypWVDWTp7Cy9E
         r5ZYkKad3iP73ztpEivJ5sijHgB+B4UtR2UlKydL/XjqJ/Hh3p1Vx/Ix07/vPIuwl6SQ
         aguQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389310; x=1796994110;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5evTc4b5sVxxI6xAK+2H1qQRSCZPe4hby4Psl3ViR3I=;
        b=hFRslBqAXWUTJBeDhrsZyk1r7bDB0RDADeda6Kt1Bh2jlQUJfep3eae/fWHm0TG9BN
         Z3KvYDUJ1d02p/YPKYydStsKDBpzM6eMMqm4PxDO0eQrkZggThhSIyOYe4Q2JddXg2Y+
         r5OgykYNEaiRm1TJNW4fObyYlNq56rLy+vCEeOvaoaYVYXv/XGb39LVZ78RY5zcI1dDG
         pEHEeOAbmt+vVqfq1jQh7IpG0RVmRFXQyCVhmYuvwjOHPkAZJ0KZqf7tvKSCaRyFHBXD
         EK6NPC4A/ny5gaylrAcaECn9oAocf5A0pJ2Sg+iVEqO29wmQaxTOGDhZVXf5ph5Xv/0n
         f/hg==
X-Forwarded-Encrypted: i=1; AL+hErH3FZasbvJqv3yPIZB4LwnUbtEQD5eujWvVgDKwG1i1ER49P6UPjyG8tupFna3bBX9EKlKhj1I=@lists.linux.dev
X-Gm-Message-State: APuU4Z8gqZOGnwd7ZO1Vm7iOrZBC92jLSHFNbqmv7b11Lh0Hss7BMY+6
	soOUMAGcs0aYMiFQpCxi8tKza+D44DY3msSRnEg/Nqad9lrojBvPrM3s
X-Gm-Gg: AZFdTZe11b4FkcU5vkk31bCcHaHEH1YfUAFlYWPmm6yh8DjbaYZ5ucI0GW5jKGkHFOM
	ec/AtD3DBXSM7qZ8jrm42Y3eJEKupqtbMmczIC8TRkILQ8mJ4g2JhAJWZAgg00WzO2H8HEPXyvf
	im6q89i+pXNlkxPUA6D6H/YsIlNT/YgtMyWiGIR7NZwWsv1kFDnuDA/46l/u2I8KrZVdBvlCbpI
	B8tVLrg0T0c5YUs6ujvg2nYlOm4i3aLmr2LtLiWtOrtq66V0BI3nWEBaYg2tTDIGJT6H8s1iRyf
	OFyKwIIsRBQbGlf3ZuJc05Zmb/dODkYziE8bbiOG3JG4M5JmRJXkCr8d95e6rKrbb6Geaxykctw
	4sARjxJyZG5UgG2CoESnI8fjvKRm7ubGDQAPw8Se8L8PT3OfEuiE9P/rMwjHzH6zJ6FupTwap5+
	VBAM8O3PT73kw1WLAoXGUcAq0WpsTvtibdgPvGGl476ZBiem6xnRnAFICtSTidmEHU9C98e3O1S
	CdQpwKMDVclzM8lFUrt8efM1L1sxo6+CO6BPtDL/7vO3GFDg8qY0tH/0IeYpXuUQJie3PEj/Uw2
	746l/uk9TO8bVBhbJJ2o1PfbnHuKBiYZKxenGvH9EO6RTCaMGm5ijWpUMg==
X-Received: by 2002:a17:906:d555:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c52624f4214mr121600366b.40.1796389309430;
        Fri, 04 Dec 2026 05:01:49 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64c040sm111932766b.81.2026.12.04.05.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:48 -0800 (PST)
Date: Fri, 4 Dec 2026 14:01:47 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v9] net/sched: taprio: enforce minimum interval in
 software mode
Message-ID: <hutb5r6r2agqnttuv3ocy2os7tthlxxt3w2waete36dradfol5@mg5b4rktbzvc>
References: <df96cce6-0703-48d8-97cc-3e384f57560c@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <df96cce6-0703-48d8-97cc-3e384f57560c@mail.kernel.org>

Version 9 refreshes gate-close times and budgets after the final deadline
clamp, but the fallback can still publish an entry from the previous schedu=
le
phase. Two source-bound local checks of the exact v9 code found this mismat=
ch:
an entry selected in an open phase at 199 us remained selected after the fi=
nal
sample entered a closed phase at 201 us, and an administrative base reached=
 at
200.5 us was not rechecked. These checks did not measure packet transmission
or show that the reported RCU stall is fixed. The patch needs a code revisi=
on.

Required changes:
- Commit message: Describe the software interval floor and bounded catch-up
  without claiming guaranteed CPU progress, packet service, or a future
  timer deadline at requeue. Those outcomes have not been established.
- Code: After the final clock sample in advance_sched(), check whether the
  administrative schedule has become active and select the entry for the
  active schedule's current cycle phase. Do not reuse the earlier next entry
  if that sample crossed a schedule or gate boundary. Then update cycle end,
  gate-close times, budgets, current_entry and timer expiry for that same
  selected entry and deadline.

Kind Regards,
BART CHRONOWSKI

On Fri, Nov 20, 2026 at 12:10:32PM +0000, syzbot wrote:
> In taprio software mode (when full offload and txtime-assist are not
> enabled), schedule advancement is driven in software by an hrtimer running
> advance_sched(). The minimum allowed duration for schedule entries was
> previously bounded only by length_to_duration(q, ETH_ZLEN). For high link
> speeds or small picos_per_byte, this allows entry intervals to be
> configured to extremely small values (e.g., tens of nanoseconds).
>=20
> When entry intervals or cycle_time are configured to values shorter than
> the time required to execute the timer callback, the newly calculated
> expiration time is in the past. Consequently, the hrtimer subsystem
> repeatedly and immediately re-invokes advance_sched() in hardirq context,
> resulting in an interrupt storm that starves the CPU and triggers RCU
> stalls:
>=20
> rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> rcu: 	0-...!: (1 GPs behind) idle=3Dfc14/1/0x4000000000000000
> softirq=3D20212/20212 fqs=3D5
> rcu: 	(detected by 1, t=3D10502 jiffies, g=3D16909, q=3D1720 ncpus=3D2)
> Sending NMI from CPU 1 to CPUs 0:
> NMI backtrace for cpu 0
> CPU: 0 UID: 0 PID: 200 Comm: kworker/u9:4 Not tainted
> RIP: 0010:advance_sched+0x10f/0xc80 net/sched/sch_taprio.c:932
> Call Trace:
>  <IRQ>
>  __run_hrtimer kernel/time/hrtimer.c:2067 [inline]
>  __hrtimer_run_queues+0x3bc/0xa10 kernel/time/hrtimer.c:2124
>  hrtimer_interrupt+0x4cd/0xaa0 kernel/time/hrtimer.c:2243
>  local_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1051 [inline]
>  __sysvec_apic_timer_interrupt+0x102/0x430 arch/x86/kernel/apic/apic.c:10=
68
>  sysvec_apic_timer_interrupt+0xa1/0xc0 arch/x86/kernel/apic/apic.c:1062
>  </IRQ>
>=20
> To prevent CPU starvation, define TAPRIO_MIN_SW_INTERVAL_NS (10 us) and
> introduce taprio_min_interval(). In software mode, each entry's duration
> and cycle_time are bounded to at least taprio_min_interval() (max(ETH_ZLEN
> duration, 10 us)). In steady-state operation, this ensures that entry
> durations are significantly larger than the execution latency of
> advance_sched(), allowing the CPU to service softirqs and advance RCU gra=
ce
> periods between normal timer interrupts. For TXTIME-assist and full-offlo=
ad
> modes, advance_sched() does not drive schedule switching in software, so
> taprio_min_interval() continues to compute length_to_duration(q, ETH_ZLEN)
> without the 10 us clamp, preserving hardware offload capabilities.
>=20
> Unify the derivation of the effective schedule directly in
> parse_taprio_schedule(). When an explicit cycle_time is configured, entri=
es
> exceeding cycle_time are dropped, any entry straddling the cycle boundary
> is truncated to fit the remaining cycle duration, and if the total durati=
on
> is less than cycle_time, the final entry is extended to fill the cycle. T=
he
> entries are reindexed and validated so that every effective interval
> satisfies taprio_min_interval(). Materializing this effective schedule
> in-place ensures that all consumers=E2=80=94including gate duration calcu=
lations
> (taprio_calculate_gate_durations), packet transmission lookup
> (find_entry_to_transmit), transmission budgets, queueMaxSDU validation, a=
nd
> hardware offload drivers=E2=80=94operate on an identical, consistent sche=
dule
> definition without sub-minimum trailing intervals.
>=20
> To mitigate timer delays (e.g. from interrupt latency or preemption),
> advance_sched() now enforces bounded catch-up work. If the timer fires la=
te
> such that the scheduled expiration time is no longer after the sampled
> current time, advance_sched() advances step-by-step for at most 32 entries
> before calling taprio_fast_forward_sched(). The fast-forward path advances
> full cycles via 64-bit division and scans the effective entries list to
> locate the active entry (switching to and scanning the admin schedule as
> well if a schedule change is due). If the target expiration is still not
> after the sampled current time, it performs at most one additional entry
> advance step, checks whether a pending schedule change applies with a
> fallback expiration, and if the expiration is still not after the sampled
> current time, clamps it to taprio_min_interval(q) ahead of the sampled
> current time and updates the entry state. This bounds total timer-callback
> work to at most 33 single-step transitions plus bounded fast-forward scans
> over the schedule entries before re-arming the hrtimer.
>=20
> Finally, parse and validate the schedule and offload parameters in
> taprio_change() before modifying device traffic classes, deferring
> netdev_set_num_tc() until after validation and offload configuration
> succeed so error paths can cleanly roll back. In taprio_destroy(), only
> reset device traffic classes if a schedule was previously active. In
> addition, stage max_sdu and fp configurations locally until commit time,
> pass num_tc explicitly to gate duration and max SDU calculations, and
> reject empty schedules.
>=20
> Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio schedule=
r")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+14c6ac6811273526cfa5@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D14c6ac6811273526cfa5
> Link: https://syzkaller.appspot.com/ai_job?id=3D2f0f3552-9bd7-4e1d-baf6-2=
dfa2a99a37f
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
>=20
> ---
> v9:
> - Simplified the late-expiration fallback path in advance_sched() to chec=
k for a pending schedule change before a single clamp-and-state-update step=
, removing the redundant second clamp block.
> - Updated the commit description to remove claims about performing only a=
 single schedule scan during fast-forward and unconditionally preventing im=
mediate hrtimer re-invocation or interrupt loops.
>=20
> v8:
> - Narrow the commit description regarding future timer expiry guarantees.
> - Factor out schedule synchronization into taprio_sync_sched_to_time() an=
d re-check expiration against current time in the fallback path.
> - Add error checking for netdev_set_num_tc() and roll back offload and tr=
affic classes on error in taprio_change().
> - Use qopt_tc_map_to_queue_mask() when mqprio is configured instead of qu=
erying device queue mapping.
> https://lore.kernel.org/all/6cd197ad-5fe2-4a2d-abd6-6a9903ac14d8@mail.ker=
nel.org/T/
>=20
> v7:
> - In advance_sched(), removed loops around and inside taprio_fast_forward=
_sched() to bound entry list scanning to a single pass.
> - In advance_sched(), guaranteed strictly future timer rearming by clampi=
ng expiration to taprio_min_interval() ahead of current time if fast-forwar=
ding still produces a past timestamp.
> - In taprio_change(), deferred modifying netdev traffic classes until aft=
er offload setup succeeds, avoiding netdev state rollback on error.
> - Passed num_tc explicitly to taprio_calculate_gate_durations() and tapri=
o_update_queue_max_sdu(), and passed mqprio to taprio_enable_offload().
> - In taprio_destroy(), only reset netdev traffic classes if a schedule wa=
s active.
> - Fixed should_restart_cycle() to check if end_time is greater than or eq=
ual to cycle_end_time.
> https://lore.kernel.org/all/dab7733a-1093-4eca-a7a7-3b62f5bd05a7@mail.ker=
nel.org/T/
>=20
> v6:
> - Factor out entry gate close time and budget calculation into taprio_set=
_entry_state().
> - Correctly compute entry start and end times on initial run and schedule=
 switch in advance_sched().
> - Loop taprio_fast_forward_sched() when expiry is in the past and remove =
the artificial interval clamp.
> - Set advance_timer expiration under current_entry_lock in advance_sched(=
).
> - Save and restore previous netdev traffic class configuration on error i=
n taprio_change() instead of calling netdev_reset_tc().
> https://lore.kernel.org/all/bead33e5-6249-40fb-aaaf-58117e6ee7b8@mail.ker=
nel.org/T/
>=20
> v5:
> - Factored out schedule fast-forward logic into taprio_fast_forward_sched=
().
> - Clarified commit description regarding fast-forward scanning of the eff=
ective list and narrowed 10 us interval claims to steady-state operation.
> - Staged max_sdu and fp configurations in taprio_change() to avoid premat=
ure state mutation before commit.
> - Restored flags, clockid, and tk_offset on rollback if setup fails durin=
g initial configuration in taprio_change().
> - Adjusted boundary time comparisons in find_entry_to_transmit(), is_vali=
d_interval(), and get_packet_txtime().
> https://lore.kernel.org/all/9e73068d-a591-4830-a002-b08d999679fb@mail.ker=
nel.org/T/
>=20
> v4:
> - Unified effective schedule derivation in parse_taprio_schedule() by dro=
pping out-of-bounds entries, truncating boundary-straddling entries, and pa=
dding trailing entries, ensuring all consumers operate on the identical sch=
edule.
> - Moved entry interval validation to parse_taprio_schedule() to validate =
effective post-truncation intervals against taprio_min_interval().
> - Added bounded catch-up advancement (up to 32 entries) and fast-forward =
cycle calculation in advance_sched() to bound interrupt latency.
> - Enforced strictly future hrtimer expiration in advance_sched() by clamp=
ing end_time to at least taprio_min_interval() ahead of the current time.
> - Added cleanup logic to reset netdev traffic classes in taprio_change() =
if an error occurs after netdev_set_num_tc().
> - Added safety checks for NULL oper in should_change_schedules() and adva=
nce_sched().
> - Updated curr_intv_start boundary check in find_entry_to_transmit().
> https://lore.kernel.org/all/e048bbcd-a352-43e2-bef2-a08c12b27099@mail.ker=
nel.org/T/
>=20
> v3:
> - Ensure schedule entries truncated by an explicit cycle_time meet min_du=
ration in parse_taprio_schedule()
> - Clamp first entry end_time to cycle_time in setup_first_end_time()
> - Parse and validate schedule before applying netdev traffic class config=
uration in taprio_change()
> - Reject schedules with no entries in parse_taprio_schedule()
> - Update commit message to detail the serviceability guarantee, cycle tru=
ncation handling, and offload mode arithmetic
> https://lore.kernel.org/all/5a7fa927-7ed9-4c7b-82b8-97cb8fdadfc9@mail.ker=
nel.org/T/
>=20
> v2:
> - Enforce a minimum interval of 10 us (TAPRIO_MIN_SW_INTERVAL_NS) in soft=
ware mode instead of comparing cycle_time against the sum of intervals.
> - Add taprio_min_interval() helper to determine the minimum interval base=
d on offload and txtime-assist flags.
> - Use taprio_min_interval() in fill_sched_entry() and parse_taprio_schedu=
le().
> https://lore.kernel.org/all/edd30c9e-6673-42a0-ab07-b7fb2bb67795@mail.ker=
nel.org/T/
>=20
> v1:
> https://lore.kernel.org/all/3527dbf1-ab94-4184-8405-8552799efb71@mail.ker=
nel.org/T/
> ---
> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 39ac5b97a..ff7a6583e 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -48,6 +48,10 @@ static struct static_key_false taprio_have_working_mqp=
rio;
>   * 60 * 17 > PSEC_PER_NSEC (1000)
>   */
>  #define TAPRIO_PICOS_PER_BYTE_MIN 17
> +/* Minimum interval for software mode (hrtimer-driven advance_sched) to
> + * avoid hrtimer interrupt storms and CPU starvation.
> + */
> +#define TAPRIO_MIN_SW_INTERVAL_NS (10 * NSEC_PER_USEC)
> =20
>  struct sched_entry {
>  	/* Durations between this GCL entry and the GCL entry where the
> @@ -117,10 +121,9 @@ struct __tc_taprio_qopt_offload {
>  };
> =20
>  static void taprio_calculate_gate_durations(struct taprio_sched *q,
> -					    struct sched_gate_list *sched)
> +					    struct sched_gate_list *sched,
> +					    int num_tc)
>  {
> -	struct net_device *dev =3D qdisc_dev(q->root);
> -	int num_tc =3D netdev_get_num_tc(dev);
>  	struct sched_entry *entry, *cur;
>  	int tc;
> =20
> @@ -259,6 +262,17 @@ static int length_to_duration(struct taprio_sched *q=
, int len)
>  	return div_u64(len * atomic64_read(&q->picos_per_byte), PSEC_PER_NSEC);
>  }
> =20
> +static int taprio_min_interval(struct taprio_sched *q)
> +{
> +	int min_duration =3D length_to_duration(q, ETH_ZLEN);
> +
> +	if (!FULL_OFFLOAD_IS_ENABLED(q->flags) &&
> +	    !TXTIME_ASSIST_IS_ENABLED(q->flags))
> +		min_duration =3D max_t(int, min_duration, TAPRIO_MIN_SW_INTERVAL_NS);
> +
> +	return min_duration;
> +}
> +
>  static int duration_to_length(struct taprio_sched *q, u64 duration)
>  {
>  	return div_u64(duration * PSEC_PER_NSEC, atomic64_read(&q->picos_per_by=
te));
> @@ -270,17 +284,18 @@ static int duration_to_length(struct taprio_sched *=
q, u64 duration)
>   */
>  static void taprio_update_queue_max_sdu(struct taprio_sched *q,
>  					struct sched_gate_list *sched,
> -					struct qdisc_size_table *stab)
> +					struct qdisc_size_table *stab,
> +					const u32 max_sdu_user[TC_MAX_QUEUE],
> +					int num_tc)
>  {
>  	struct net_device *dev =3D qdisc_dev(q->root);
> -	int num_tc =3D netdev_get_num_tc(dev);
>  	u32 max_sdu_from_user;
>  	u32 max_sdu_dynamic;
>  	u32 max_sdu;
>  	int tc;
> =20
>  	for (tc =3D 0; tc < num_tc; tc++) {
> -		max_sdu_from_user =3D q->max_sdu[tc] ?: U32_MAX;
> +		max_sdu_from_user =3D max_sdu_user[tc] ?: U32_MAX;
> =20
>  		/* TC gate never closes =3D> keep the queueMaxSDU
>  		 * selected by the user
> @@ -357,7 +372,7 @@ static struct sched_entry *find_entry_to_transmit(str=
uct sk_buff *skb,
>  		curr_intv_end =3D get_interval_end_time(sched, admin, entry,
>  						      curr_intv_start);
> =20
> -		if (ktime_after(curr_intv_start, cycle_end))
> +		if (ktime_compare(curr_intv_start, cycle_end) >=3D 0)
>  			break;
> =20
>  		if (!(entry->gate_mask & BIT(tc)) ||
> @@ -366,10 +381,10 @@ static struct sched_entry *find_entry_to_transmit(s=
truct sk_buff *skb,
> =20
>  		txtime =3D entry->next_txtime;
> =20
> -		if (ktime_before(txtime, time) || validate_interval) {
> +		if (!ktime_after(txtime, time) || validate_interval) {
>  			transmit_end_time =3D ktime_add_ns(time, packet_transmit_time);
> -			if ((ktime_before(curr_intv_start, time) &&
> -			     ktime_before(transmit_end_time, curr_intv_end)) ||
> +			if ((!ktime_after(curr_intv_start, time) &&
> +			     !ktime_after(transmit_end_time, curr_intv_end)) ||
>  			    (ktime_after(curr_intv_start, time) && !validate_interval)) {
>  				entry_found =3D entry;
>  				*interval_start =3D curr_intv_start;
> @@ -405,8 +420,19 @@ static bool is_valid_interval(struct sk_buff *skb, s=
truct Qdisc *sch)
>  	struct sched_entry *entry;
> =20
>  	rcu_read_lock();
> -	sched =3D rcu_dereference(q->oper_sched);
>  	admin =3D rcu_dereference(q->admin_sched);
> +	sched =3D rcu_dereference(q->oper_sched);
> +
> +	if (admin && !ktime_before(skb->tstamp, admin->base_time)) {
> +		sched =3D admin;
> +		admin =3D NULL;
> +	}
> +
> +	/* Until the schedule starts, all the queues are open */
> +	if (!sched || ktime_before(skb->tstamp, sched->base_time)) {
> +		rcu_read_unlock();
> +		return true;
> +	}
> =20
>  	entry =3D find_entry_to_transmit(skb, sch, sched, admin, skb->tstamp,
>  				       &interval_start, &interval_end, true);
> @@ -484,7 +510,7 @@ static long get_packet_txtime(struct sk_buff *skb, st=
ruct Qdisc *sch)
>  	rcu_read_lock();
>  	admin =3D rcu_dereference(q->admin_sched);
>  	sched =3D rcu_dereference(q->oper_sched);
> -	if (admin && ktime_after(minimum_time, admin->base_time))
> +	if (admin && !ktime_before(minimum_time, admin->base_time))
>  		switch_schedules(q, &admin, &sched);
> =20
>  	/* Until the schedule starts, all the queues are open */
> @@ -513,8 +539,9 @@ static long get_packet_txtime(struct sk_buff *skb, st=
ruct Qdisc *sch)
>  		txtime =3D max_t(ktime_t, txtime, interval_start);
> =20
>  		if (admin && admin !=3D sched &&
> -		    ktime_after(txtime, admin->base_time)) {
> +		    !ktime_before(txtime, admin->base_time)) {
>  			sched =3D admin;
> +			admin =3D NULL;
>  			sched_changed =3D true;
>  			continue;
>  		}
> @@ -876,7 +903,7 @@ static bool should_restart_cycle(const struct sched_g=
ate_list *oper,
>  	if (list_is_last(&entry->list, &oper->entries))
>  		return true;
> =20
> -	if (ktime_compare(entry->end_time, oper->cycle_end_time) =3D=3D 0)
> +	if (ktime_compare(entry->end_time, oper->cycle_end_time) >=3D 0)
>  		return true;
> =20
>  	return false;
> @@ -888,7 +915,7 @@ static bool should_change_schedules(const struct sche=
d_gate_list *admin,
>  {
>  	ktime_t next_base_time, extension_time;
> =20
> -	if (!admin)
> +	if (!admin || !oper)
>  		return false;
> =20
>  	next_base_time =3D sched_base_time(admin);
> @@ -916,6 +943,162 @@ static bool should_change_schedules(const struct sc=
hed_gate_list *admin,
>  	return false;
>  }
> =20
> +static void taprio_set_entry_state(struct taprio_sched *q,
> +				   struct sched_gate_list *oper,
> +				   struct sched_entry *next,
> +				   ktime_t cur_start,
> +				   ktime_t end_time,
> +				   int num_tc)
> +{
> +	int tc;
> +
> +	for (tc =3D 0; tc < num_tc; tc++) {
> +		if (next->gate_duration[tc] =3D=3D oper->cycle_time)
> +			next->gate_close_time[tc] =3D KTIME_MAX;
> +		else
> +			next->gate_close_time[tc] =3D ktime_add_ns(cur_start,
> +								 next->gate_duration[tc]);
> +	}
> +
> +	next->end_time =3D end_time;
> +	taprio_set_budgets(q, oper, next);
> +}
> +
> +static void taprio_advance_one_entry(struct taprio_sched *q,
> +				     struct sched_gate_list **p_oper,
> +				     struct sched_gate_list **p_admin,
> +				     struct sched_entry **p_entry,
> +				     struct sched_entry **p_next,
> +				     ktime_t *p_end_time,
> +				     int num_tc)
> +{
> +	struct sched_gate_list *oper =3D *p_oper;
> +	struct sched_gate_list *admin =3D *p_admin;
> +	struct sched_entry *entry =3D *p_entry;
> +	ktime_t cur_start, end_time;
> +	struct sched_entry *next;
> +
> +	if (!oper->cycle_end_time)
> +		oper->cycle_end_time =3D ktime_add_ns(sched_base_time(oper),
> +						    oper->cycle_time);
> +
> +	if (should_restart_cycle(oper, entry)) {
> +		next =3D list_first_entry(&oper->entries, struct sched_entry,
> +					list);
> +		oper->cycle_end_time =3D ktime_add_ns(oper->cycle_end_time,
> +						    oper->cycle_time);
> +	} else {
> +		next =3D list_next_entry(entry, list);
> +	}
> +
> +	cur_start =3D entry->end_time;
> +	end_time =3D ktime_add_ns(cur_start, next->interval);
> +	end_time =3D min_t(ktime_t, end_time, oper->cycle_end_time);
> +
> +	if (should_change_schedules(admin, oper, end_time)) {
> +		switch_schedules(q, &admin, &oper);
> +		if (!oper->cycle_end_time)
> +			oper->cycle_end_time =3D ktime_add_ns(sched_base_time(oper),
> +							    oper->cycle_time);
> +		cur_start =3D ktime_sub_ns(oper->cycle_end_time,
> +					 oper->cycle_time);
> +		next =3D list_first_entry(&oper->entries, struct sched_entry, list);
> +		end_time =3D ktime_add_ns(cur_start, next->interval);
> +		end_time =3D min_t(ktime_t, end_time, oper->cycle_end_time);
> +		*p_admin =3D admin;
> +		*p_oper =3D oper;
> +	}
> +
> +	taprio_set_entry_state(q, oper, next, cur_start, end_time, num_tc);
> +
> +	*p_entry =3D next;
> +	*p_next =3D next;
> +	*p_end_time =3D end_time;
> +}
> +
> +static void taprio_sync_sched_to_time(struct taprio_sched *q,
> +				      struct sched_gate_list *sched,
> +				      ktime_t now,
> +				      struct sched_entry **p_next,
> +				      ktime_t *p_end_time,
> +				      int num_tc)
> +{
> +	ktime_t base =3D sched_base_time(sched);
> +	struct sched_entry *entry, *next;
> +	ktime_t cur_start, end_time;
> +
> +	if (ktime_compare(now, base) < 0) {
> +		cur_start =3D base;
> +		sched->cycle_end_time =3D ktime_add_ns(base, sched->cycle_time);
> +		next =3D list_first_entry(&sched->entries, struct sched_entry,
> +					list);
> +		end_time =3D ktime_add_ns(cur_start, next->interval);
> +		end_time =3D min_t(ktime_t, end_time, sched->cycle_end_time);
> +	} else {
> +		u64 cycles =3D div64_u64(ktime_sub_ns(now, base),
> +				       sched->cycle_time);
> +
> +		cur_start =3D ktime_add_ns(base, cycles * sched->cycle_time);
> +		sched->cycle_end_time =3D ktime_add_ns(cur_start,
> +						     sched->cycle_time);
> +		next =3D list_last_entry(&sched->entries, struct sched_entry,
> +				       list);
> +		end_time =3D sched->cycle_end_time;
> +
> +		list_for_each_entry(entry, &sched->entries, list) {
> +			ktime_t cur_end =3D ktime_add_ns(cur_start,
> +						       entry->interval);
> +
> +			if (list_is_last(&entry->list, &sched->entries))
> +				cur_end =3D sched->cycle_end_time;
> +			else
> +				cur_end =3D min_t(ktime_t, cur_end,
> +						sched->cycle_end_time);
> +
> +			if (ktime_compare(cur_end, now) > 0) {
> +				next =3D entry;
> +				end_time =3D cur_end;
> +				break;
> +			}
> +			cur_start =3D cur_end;
> +		}
> +	}
> +
> +	taprio_set_entry_state(q, sched, next, cur_start, end_time, num_tc);
> +	*p_next =3D next;
> +	*p_end_time =3D end_time;
> +}
> +
> +static void taprio_fast_forward_sched(struct taprio_sched *q,
> +				      struct sched_gate_list **p_oper,
> +				      struct sched_gate_list **p_admin,
> +				      struct sched_entry **p_next,
> +				      ktime_t *p_end_time,
> +				      ktime_t now,
> +				      int num_tc)
> +{
> +	struct sched_gate_list *oper =3D *p_oper;
> +	struct sched_gate_list *admin =3D *p_admin;
> +	struct sched_entry *next;
> +	ktime_t end_time;
> +
> +	if (admin && ktime_compare(sched_base_time(admin), now) <=3D 0)
> +		switch_schedules(q, &admin, &oper);
> +
> +	taprio_sync_sched_to_time(q, oper, now, &next, &end_time, num_tc);
> +
> +	if (should_change_schedules(admin, oper, end_time)) {
> +		switch_schedules(q, &admin, &oper);
> +		taprio_sync_sched_to_time(q, oper, now, &next, &end_time,
> +					  num_tc);
> +	}
> +
> +	*p_oper =3D oper;
> +	*p_admin =3D admin;
> +	*p_next =3D next;
> +	*p_end_time =3D end_time;
> +}
> +
>  static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  {
>  	struct taprio_sched *q =3D container_of(timer, struct taprio_sched,
> @@ -925,8 +1108,7 @@ static enum hrtimer_restart advance_sched(struct hrt=
imer *timer)
>  	int num_tc =3D netdev_get_num_tc(dev);
>  	struct sched_entry *entry, *next;
>  	struct Qdisc *sch =3D q->root;
> -	ktime_t end_time;
> -	int tc;
> +	ktime_t end_time, now;
> =20
>  	spin_lock(&q->current_entry_lock);
>  	entry =3D rcu_dereference_protected(q->current_entry,
> @@ -939,6 +1121,11 @@ static enum hrtimer_restart advance_sched(struct hr=
timer *timer)
>  	if (!oper)
>  		switch_schedules(q, &admin, &oper);
> =20
> +	if (unlikely(!oper)) {
> +		spin_unlock(&q->current_entry_lock);
> +		return HRTIMER_NORESTART;
> +	}
> +
>  	/* This can happen in two cases: 1. this is the very first run
>  	 * of this function (i.e. we weren't running any schedule
>  	 * previously); 2. The previous schedule just ended. The first
> @@ -946,49 +1133,100 @@ static enum hrtimer_restart advance_sched(struct =
hrtimer *timer)
>  	 * schedule initialization.
>  	 */
>  	if (unlikely(!entry || entry->end_time =3D=3D oper->base_time)) {
> -		next =3D list_first_entry(&oper->entries, struct sched_entry,
> -					list);
> -		end_time =3D next->end_time;
> -		goto first_run;
> -	}
> +		ktime_t cur_start;
> =20
> -	if (should_restart_cycle(oper, entry)) {
> +		if (!oper->cycle_end_time)
> +			oper->cycle_end_time =3D ktime_add_ns(sched_base_time(oper),
> +							    oper->cycle_time);
> +		cur_start =3D ktime_sub_ns(oper->cycle_end_time,
> +					 oper->cycle_time);
>  		next =3D list_first_entry(&oper->entries, struct sched_entry,
>  					list);
> -		oper->cycle_end_time =3D ktime_add_ns(oper->cycle_end_time,
> -						    oper->cycle_time);
> +		end_time =3D ktime_add_ns(cur_start, next->interval);
> +		end_time =3D min_t(ktime_t, end_time, oper->cycle_end_time);
> +
> +		if (should_change_schedules(admin, oper, end_time)) {
> +			switch_schedules(q, &admin, &oper);
> +			if (!oper->cycle_end_time)
> +				oper->cycle_end_time =3D ktime_add_ns(sched_base_time(oper),
> +								    oper->cycle_time);
> +			cur_start =3D ktime_sub_ns(oper->cycle_end_time,
> +						 oper->cycle_time);
> +			next =3D list_first_entry(&oper->entries,
> +						struct sched_entry, list);
> +			end_time =3D ktime_add_ns(cur_start, next->interval);
> +			end_time =3D min_t(ktime_t, end_time,
> +					 oper->cycle_end_time);
> +		}
> +
> +		taprio_set_entry_state(q, oper, next, cur_start, end_time,
> +				       num_tc);
>  	} else {
> -		next =3D list_next_entry(entry, list);
> +		taprio_advance_one_entry(q, &oper, &admin, &entry, &next,
> +					 &end_time, num_tc);
>  	}
> =20
> -	end_time =3D ktime_add_ns(entry->end_time, next->interval);
> -	end_time =3D min_t(ktime_t, end_time, oper->cycle_end_time);
> +	now =3D taprio_get_time(q);
> +	if (unlikely(ktime_compare(end_time, now) <=3D 0)) {
> +		size_t max_steps =3D min_t(size_t, oper->num_entries, 32);
> +		size_t i;
> +
> +		for (i =3D 0; i < max_steps && ktime_compare(end_time, now) <=3D 0; i+=
+) {
> +			entry =3D next;
> +			taprio_advance_one_entry(q, &oper, &admin, &entry, &next,
> +						 &end_time, num_tc);
> +		}
> =20
> -	for (tc =3D 0; tc < num_tc; tc++) {
> -		if (next->gate_duration[tc] =3D=3D oper->cycle_time)
> -			next->gate_close_time[tc] =3D KTIME_MAX;
> -		else
> -			next->gate_close_time[tc] =3D ktime_add_ns(entry->end_time,
> -								 next->gate_duration[tc]);
> -	}
> +		now =3D taprio_get_time(q);
> +		if (ktime_compare(end_time, now) <=3D 0) {
> +			taprio_fast_forward_sched(q, &oper, &admin, &next,
> +						  &end_time, now, num_tc);
> +			now =3D taprio_get_time(q);
> +			if (unlikely(ktime_compare(end_time, now) <=3D 0)) {
> +				entry =3D next;
> +				taprio_advance_one_entry(q, &oper, &admin,
> +							 &entry, &next,
> +							 &end_time, num_tc);
> +				now =3D taprio_get_time(q);
> +			}
> +		}
> =20
> -	if (should_change_schedules(admin, oper, end_time)) {
> -		switch_schedules(q, &admin, &oper);
> -		/* After changing schedules, the next entry is the first one
> -		 * in the new schedule, with a pre-calculated end_time.
> -		 */
> -		next =3D list_first_entry(&oper->entries, struct sched_entry, list);
> -		end_time =3D next->end_time;
> +		if (unlikely(ktime_compare(end_time, now) <=3D 0)) {
> +			ktime_t fallback_end =3D
> +				ktime_add_ns(now, taprio_min_interval(q));
> +
> +			if (should_change_schedules(admin, oper,
> +						    fallback_end)) {
> +				switch_schedules(q, &admin, &oper);
> +				taprio_sync_sched_to_time(q, oper, now, &next,
> +							  &end_time, num_tc);
> +			}
> +		}
>  	}
> =20
> -	next->end_time =3D end_time;
> -	taprio_set_budgets(q, oper, next);
> +	now =3D taprio_get_time(q);
> +	if (unlikely(ktime_compare(end_time, now) <=3D 0)) {
> +		s64 diff;
> +
> +		end_time =3D ktime_add_ns(now, taprio_min_interval(q));
> +		if (!oper->cycle_end_time)
> +			oper->cycle_end_time =3D
> +				ktime_add_ns(sched_base_time(oper),
> +					     oper->cycle_time);
> +		diff =3D ktime_sub(end_time, oper->cycle_end_time);
> +		if (diff > 0) {
> +			u64 cycles =3D div64_u64(diff - 1, oper->cycle_time) + 1;
> +
> +			oper->cycle_end_time =3D
> +				ktime_add_ns(oper->cycle_end_time,
> +					     cycles * oper->cycle_time);
> +		}
> +		taprio_set_entry_state(q, oper, next, now, end_time, num_tc);
> +	}
> =20
> -first_run:
>  	rcu_assign_pointer(q->current_entry, next);
> -	spin_unlock(&q->current_entry_lock);
> -
>  	hrtimer_set_expires(&q->advance_timer, end_time);
> +	spin_unlock(&q->current_entry_lock);
> =20
>  	rcu_read_lock();
>  	__netif_schedule(sch);
> @@ -1130,7 +1368,11 @@ static int parse_taprio_schedule(struct taprio_sch=
ed *q, struct nlattr **tb,
>  				 struct sched_gate_list *new,
>  				 struct netlink_ext_ack *extack)
>  {
> +	int min_duration =3D taprio_min_interval(q);
> +	struct sched_entry *entry, *n;
> +	s64 elapsed =3D 0;
>  	int err =3D 0;
> +	int i =3D 0;
> =20
>  	if (tb[TCA_TAPRIO_ATTR_SCHED_SINGLE_ENTRY]) {
>  		NL_SET_ERR_MSG(extack, "Adding a single entry is not supported");
> @@ -1152,8 +1394,12 @@ static int parse_taprio_schedule(struct taprio_sch=
ed *q, struct nlattr **tb,
>  	if (err < 0)
>  		return err;
> =20
> +	if (list_empty(&new->entries)) {
> +		NL_SET_ERR_MSG(extack, "There should be at least one entry in the sche=
dule");
> +		return -EINVAL;
> +	}
> +
>  	if (!new->cycle_time) {
> -		struct sched_entry *entry;
>  		ktime_t cycle =3D 0;
> =20
>  		list_for_each_entry(entry, &new->entries, list)
> @@ -1167,12 +1413,45 @@ static int parse_taprio_schedule(struct taprio_sc=
hed *q, struct nlattr **tb,
>  		new->cycle_time =3D cycle;
>  	}
> =20
> -	if (new->cycle_time < new->num_entries * length_to_duration(q, ETH_ZLEN=
)) {
> +	if (new->cycle_time < min_duration) {
>  		NL_SET_ERR_MSG(extack, "'cycle_time' is too small");
>  		return -EINVAL;
>  	}
> =20
> -	taprio_calculate_gate_durations(q, new);
> +	list_for_each_entry_safe(entry, n, &new->entries, list) {
> +		if (elapsed >=3D new->cycle_time) {
> +			list_del(&entry->list);
> +			kfree(entry);
> +			new->num_entries--;
> +			continue;
> +		}
> +
> +		if (elapsed + entry->interval > new->cycle_time) {
> +			entry->interval =3D new->cycle_time - elapsed;
> +			elapsed =3D new->cycle_time;
> +		} else {
> +			elapsed +=3D entry->interval;
> +		}
> +	}
> +
> +	if (list_empty(&new->entries)) {
> +		NL_SET_ERR_MSG(extack, "There should be at least one entry in the sche=
dule");
> +		return -EINVAL;
> +	}
> +
> +	if (elapsed < new->cycle_time) {
> +		entry =3D list_last_entry(&new->entries, struct sched_entry, list);
> +		entry->interval +=3D new->cycle_time - elapsed;
> +	}
> +
> +	list_for_each_entry(entry, &new->entries, list) {
> +		if (entry->interval < min_duration) {
> +			NL_SET_ERR_MSG(extack, "Invalid interval for schedule entry");
> +			return -EINVAL;
> +		}
> +		entry->index =3D i++;
> +	}
> +	new->num_entries =3D i;
> =20
>  	return 0;
>  }
> @@ -1256,7 +1535,7 @@ static void setup_first_end_time(struct taprio_sche=
d *q,
>  	/* FIXME: find a better place to do this */
>  	sched->cycle_end_time =3D ktime_add_ns(base, cycle);
> =20
> -	first->end_time =3D ktime_add_ns(base, first->interval);
> +	first->end_time =3D ktime_add_ns(base, min_t(s64, first->interval, cycl=
e));
>  	taprio_set_budgets(q, sched, first);
> =20
>  	for (tc =3D 0; tc < num_tc; tc++) {
> @@ -1349,11 +1628,13 @@ static int taprio_dev_notifier(struct notifier_bl=
ock *nb, unsigned long event,
>  		rcu_read_lock();
>  		oper =3D rcu_dereference(q->oper_sched);
>  		if (oper)
> -			taprio_update_queue_max_sdu(q, oper, stab);
> +			taprio_update_queue_max_sdu(q, oper, stab, q->max_sdu,
> +						    netdev_get_num_tc(dev));
> =20
>  		admin =3D rcu_dereference(q->admin_sched);
>  		if (admin)
> -			taprio_update_queue_max_sdu(q, admin, stab);
> +			taprio_update_queue_max_sdu(q, admin, stab, q->max_sdu,
> +						    netdev_get_num_tc(dev));
>  		rcu_read_unlock();
> =20
>  		break;
> @@ -1456,10 +1737,29 @@ static u32 tc_map_to_queue_mask(struct net_device=
 *dev, u32 tc_mask)
>  	return queue_mask;
>  }
> =20
> +static u32 qopt_tc_map_to_queue_mask(const struct tc_mqprio_qopt *qopt,
> +				     u32 tc_mask)
> +{
> +	u32 i, queue_mask =3D 0;
> +
> +	for (i =3D 0; i < qopt->num_tc; i++) {
> +		u16 offset =3D qopt->offset[i];
> +		u16 count =3D qopt->count[i];
> +
> +		if (!(tc_mask & BIT(i)))
> +			continue;
> +
> +		queue_mask |=3D GENMASK(offset + count - 1, offset);
> +	}
> +
> +	return queue_mask;
> +}
> +
>  static void taprio_sched_to_offload(struct net_device *dev,
>  				    struct sched_gate_list *sched,
>  				    struct tc_taprio_qopt_offload *offload,
> -				    const struct tc_taprio_caps *caps)
> +				    const struct tc_taprio_caps *caps,
> +				    bool has_mqprio)
>  {
>  	struct sched_entry *entry;
>  	int i =3D 0;
> @@ -1474,8 +1774,10 @@ static void taprio_sched_to_offload(struct net_dev=
ice *dev,
>  		e->command =3D entry->command;
>  		e->interval =3D entry->interval;
>  		if (caps->gate_mask_per_txq)
> -			e->gate_mask =3D tc_map_to_queue_mask(dev,
> -							    entry->gate_mask);
> +			e->gate_mask =3D has_mqprio ?
> +				qopt_tc_map_to_queue_mask(&offload->mqprio.qopt,
> +							  entry->gate_mask) :
> +				tc_map_to_queue_mask(dev, entry->gate_mask);
>  		else
>  			e->gate_mask =3D entry->gate_mask;
> =20
> @@ -1516,6 +1818,9 @@ static void taprio_cleanup_broken_mqprio(struct tap=
rio_sched *q)
>  static int taprio_enable_offload(struct net_device *dev,
>  				 struct taprio_sched *q,
>  				 struct sched_gate_list *sched,
> +				 const struct tc_mqprio_qopt *mqprio,
> +				 const u32 max_sdu[TC_MAX_QUEUE],
> +				 u32 fp[TC_QOPT_MAX_QUEUE],
>  				 struct netlink_ext_ack *extack)
>  {
>  	const struct net_device_ops *ops =3D dev->netdev_ops;
> @@ -1534,7 +1839,7 @@ static int taprio_enable_offload(struct net_device =
*dev,
> =20
>  	if (!caps.supports_queue_max_sdu) {
>  		for (tc =3D 0; tc < TC_MAX_QUEUE; tc++) {
> -			if (q->max_sdu[tc]) {
> +			if (max_sdu[tc]) {
>  				NL_SET_ERR_MSG_MOD(extack,
>  						   "Device does not handle queueMaxSDU");
>  				return -EOPNOTSUPP;
> @@ -1550,13 +1855,16 @@ static int taprio_enable_offload(struct net_devic=
e *dev,
>  	}
>  	offload->cmd =3D TAPRIO_CMD_REPLACE;
>  	offload->extack =3D extack;
> -	mqprio_qopt_reconstruct(dev, &offload->mqprio.qopt);
> +	if (mqprio)
> +		offload->mqprio.qopt =3D *mqprio;
> +	else
> +		mqprio_qopt_reconstruct(dev, &offload->mqprio.qopt);
>  	offload->mqprio.extack =3D extack;
> -	taprio_sched_to_offload(dev, sched, offload, &caps);
> -	mqprio_fp_to_offload(q->fp, &offload->mqprio);
> +	taprio_sched_to_offload(dev, sched, offload, &caps, mqprio !=3D NULL);
> +	mqprio_fp_to_offload(fp, &offload->mqprio);
> =20
>  	for (tc =3D 0; tc < TC_MAX_QUEUE; tc++)
> -		offload->max_sdu[tc] =3D q->max_sdu[tc];
> +		offload->max_sdu[tc] =3D max_sdu[tc];
> =20
>  	err =3D ops->ndo_setup_tc(dev, TC_SETUP_QDISC_TAPRIO, offload);
>  	if (err < 0) {
> @@ -1747,14 +2055,14 @@ static int taprio_parse_tc_entry(struct Qdisc *sc=
h,
> =20
>  static int taprio_parse_tc_entries(struct Qdisc *sch,
>  				   struct nlattr *opt,
> +				   u32 max_sdu[TC_MAX_QUEUE],
> +				   u32 fp[TC_QOPT_MAX_QUEUE],
>  				   struct netlink_ext_ack *extack)
>  {
>  	struct taprio_sched *q =3D qdisc_priv(sch);
>  	struct net_device *dev =3D qdisc_dev(sch);
> -	u32 max_sdu[TC_QOPT_MAX_QUEUE];
>  	bool have_preemption =3D false;
>  	unsigned long seen_tcs =3D 0;
> -	u32 fp[TC_QOPT_MAX_QUEUE];
>  	struct nlattr *n;
>  	int tc, rem;
>  	int err =3D 0;
> @@ -1772,8 +2080,6 @@ static int taprio_parse_tc_entries(struct Qdisc *sc=
h,
>  	}
> =20
>  	for (tc =3D 0; tc < TC_QOPT_MAX_QUEUE; tc++) {
> -		WRITE_ONCE(q->max_sdu[tc], max_sdu[tc]);
> -		WRITE_ONCE(q->fp[tc], fp[tc]);
>  		if (fp[tc] !=3D TC_FP_EXPRESS)
>  			have_preemption =3D true;
>  	}
> @@ -1792,7 +2098,7 @@ static int taprio_parse_tc_entries(struct Qdisc *sc=
h,
>  		}
>  	}
> =20
> -	return err;
> +	return 0;
>  }
> =20
>  static int taprio_mqprio_cmp(const struct net_device *dev,
> @@ -1823,15 +2129,28 @@ static int taprio_change(struct Qdisc *sch, struc=
t nlattr *opt,
>  			 struct netlink_ext_ack *extack)
>  {
>  	struct qdisc_size_table *stab =3D rtnl_dereference(sch->stab);
> +	struct sched_gate_list *oper, *admin, *new_admin =3D NULL;
>  	struct nlattr *tb[TCA_TAPRIO_ATTR_MAX + 1] =3D { };
> -	struct sched_gate_list *oper, *admin, *new_admin;
>  	struct taprio_sched *q =3D qdisc_priv(sch);
>  	struct net_device *dev =3D qdisc_dev(sch);
>  	struct tc_mqprio_qopt *mqprio =3D NULL;
> +	u32 max_sdu[TC_MAX_QUEUE] =3D { };
> +	u32 fp[TC_QOPT_MAX_QUEUE] =3D { };
> +	bool initial_setup, tc_configured =3D false;
> +	enum tk_offsets old_tk_offset;
> +	int old_clockid, num_tc, i, err;
>  	unsigned long flags;
>  	u32 taprio_flags;
> +	u32 old_flags;
>  	ktime_t start;
> -	int i, err;
> +
> +	oper =3D rtnl_dereference(q->oper_sched);
> +	admin =3D rtnl_dereference(q->admin_sched);
> +	initial_setup =3D (!oper && !admin);
> +
> +	old_flags =3D q->flags;
> +	old_clockid =3D q->clockid;
> +	old_tk_offset =3D q->tk_offset;
> =20
>  	err =3D nla_parse_nested_deprecated(tb, TCA_TAPRIO_ATTR_MAX, opt,
>  					  taprio_policy, extack);
> @@ -1866,54 +2185,44 @@ static int taprio_change(struct Qdisc *sch, struc=
t nlattr *opt,
>  		WRITE_ONCE(q->flags, taprio_flags);
>  	}
> =20
> +	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]) {
> +		if (!TXTIME_ASSIST_IS_ENABLED(q->flags)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "txtime-delay can only be set when txtime-assist mode is enabled=
");
> +			err =3D -EINVAL;
> +			goto free_sched;
> +		}
> +	}
> +
>  	/* Needed for length_to_duration() during netlink attribute parsing */
>  	taprio_set_picos_per_byte(dev, q, extack);
> =20
>  	err =3D taprio_parse_mqprio_opt(dev, mqprio, extack, q->flags);
>  	if (err < 0)
> -		return err;
> +		goto free_sched;
> =20
> -	err =3D taprio_parse_tc_entries(sch, opt, extack);
> +	err =3D taprio_parse_tc_entries(sch, opt, max_sdu, fp, extack);
>  	if (err)
> -		return err;
> +		goto free_sched;
> =20
>  	new_admin =3D kzalloc_obj(*new_admin);
>  	if (!new_admin) {
>  		NL_SET_ERR_MSG(extack, "Not enough memory for a new schedule");
> -		return -ENOMEM;
> +		err =3D -ENOMEM;
> +		goto free_sched;
>  	}
>  	INIT_LIST_HEAD(&new_admin->entries);
> =20
> -	oper =3D rtnl_dereference(q->oper_sched);
> -	admin =3D rtnl_dereference(q->admin_sched);
> -
>  	/* no changes - no new mqprio settings */
>  	if (!taprio_mqprio_cmp(dev, mqprio))
>  		mqprio =3D NULL;
> =20
> -	if (mqprio && (oper || admin)) {
> +	if (mqprio && !initial_setup) {
>  		NL_SET_ERR_MSG(extack, "Changing the traffic mapping of a running sche=
dule is not supported");
>  		err =3D -ENOTSUPP;
>  		goto free_sched;
>  	}
> =20
> -	if (mqprio) {
> -		err =3D netdev_set_num_tc(dev, mqprio->num_tc);
> -		if (err)
> -			goto free_sched;
> -		for (i =3D 0; i < mqprio->num_tc; i++) {
> -			netdev_set_tc_queue(dev, i,
> -					    mqprio->count[i],
> -					    mqprio->offset[i]);
> -			q->cur_txq[i] =3D mqprio->offset[i];
> -		}
> -
> -		/* Always use supplied priority mappings */
> -		for (i =3D 0; i <=3D TC_BITMASK; i++)
> -			netdev_set_prio_tc_map(dev, i,
> -					       mqprio->prio_tc_map[i]);
> -	}
> -
>  	err =3D parse_taprio_schedule(q, tb, new_admin, extack);
>  	if (err < 0)
>  		goto free_sched;
> @@ -1928,27 +2237,45 @@ static int taprio_change(struct Qdisc *sch, struc=
t nlattr *opt,
>  	if (err < 0)
>  		goto free_sched;
> =20
> -	taprio_update_queue_max_sdu(q, new_admin, stab);
> +	num_tc =3D mqprio ? mqprio->num_tc : netdev_get_num_tc(dev);
> +
> +	taprio_calculate_gate_durations(q, new_admin, num_tc);
> +
> +	taprio_update_queue_max_sdu(q, new_admin, stab, max_sdu, num_tc);
> =20
>  	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
> -		err =3D taprio_enable_offload(dev, q, new_admin, extack);
> +		err =3D taprio_enable_offload(dev, q, new_admin, mqprio, max_sdu,
> +					    fp, extack);
>  	else
>  		err =3D taprio_disable_offload(dev, q, extack);
>  	if (err)
>  		goto free_sched;
> =20
> +	if (mqprio) {
> +		err =3D netdev_set_num_tc(dev, mqprio->num_tc);
> +		if (err)
> +			goto free_sched;
> +		tc_configured =3D true;
> +		for (i =3D 0; i < mqprio->num_tc; i++) {
> +			netdev_set_tc_queue(dev, i,
> +					    mqprio->count[i],
> +					    mqprio->offset[i]);
> +			q->cur_txq[i] =3D mqprio->offset[i];
> +		}
> +
> +		/* Always use supplied priority mappings */
> +		for (i =3D 0; i <=3D TC_BITMASK; i++)
> +			netdev_set_prio_tc_map(dev, i,
> +					       mqprio->prio_tc_map[i]);
> +	}
> +
>  	/* Protects against enqueue()/dequeue() */
>  	spin_lock_bh(qdisc_lock(sch));
> =20
> -	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]) {
> -		if (!TXTIME_ASSIST_IS_ENABLED(q->flags)) {
> -			NL_SET_ERR_MSG_MOD(extack, "txtime-delay can only be set when txtime-=
assist mode is enabled");
> -			err =3D -EINVAL;
> -			goto unlock;
> -		}
> -
> -		WRITE_ONCE(q->txtime_delay,
> -			   nla_get_u32(tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]));
> +	err =3D taprio_get_start_time(sch, new_admin, &start);
> +	if (err < 0) {
> +		NL_SET_ERR_MSG(extack, "Internal error: failed get start time");
> +		goto unlock;
>  	}
> =20
>  	if (!TXTIME_ASSIST_IS_ENABLED(q->flags) &&
> @@ -1957,11 +2284,14 @@ static int taprio_change(struct Qdisc *sch, struc=
t nlattr *opt,
>  		hrtimer_setup(&q->advance_timer, advance_sched, q->clockid, HRTIMER_MO=
DE_ABS);
>  	}
> =20
> -	err =3D taprio_get_start_time(sch, new_admin, &start);
> -	if (err < 0) {
> -		NL_SET_ERR_MSG(extack, "Internal error: failed get start time");
> -		goto unlock;
> -	}
> +	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY])
> +		WRITE_ONCE(q->txtime_delay,
> +			   nla_get_u32(tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]));
> +
> +	for (i =3D 0; i < TC_MAX_QUEUE; i++)
> +		WRITE_ONCE(q->max_sdu[i], max_sdu[i]);
> +	for (i =3D 0; i < TC_QOPT_MAX_QUEUE; i++)
> +		WRITE_ONCE(q->fp[i], fp[i]);
> =20
>  	setup_txtime(q, new_admin, start);
> =20
> @@ -2008,6 +2338,18 @@ static int taprio_change(struct Qdisc *sch, struct=
 nlattr *opt,
>  	spin_unlock_bh(qdisc_lock(sch));
> =20
>  free_sched:
> +	if (err) {
> +		if (initial_setup) {
> +			if (q->offloaded)
> +				taprio_disable_offload(dev, q, NULL);
> +			if (tc_configured)
> +				netdev_reset_tc(dev);
> +		}
> +		WRITE_ONCE(q->flags, old_flags);
> +		q->clockid =3D old_clockid;
> +		WRITE_ONCE(q->tk_offset, old_tk_offset);
> +	}
> +
>  	if (new_admin)
>  		call_rcu(&new_admin->rcu, taprio_free_sched_cb);
> =20
> @@ -2054,11 +2396,12 @@ static void taprio_destroy(struct Qdisc *sch)
>  	}
>  	q->qdiscs =3D NULL;
> =20
> -	netdev_reset_tc(dev);
> -
>  	oper =3D rtnl_dereference(q->oper_sched);
>  	admin =3D rtnl_dereference(q->admin_sched);
> =20
> +	if (oper || admin)
> +		netdev_reset_tc(dev);
> +
>  	if (oper)
>  		call_rcu(&oper->rcu, taprio_free_sched_cb);
> =20
>=20
>=20
> base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
> --=20
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
>=20
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
