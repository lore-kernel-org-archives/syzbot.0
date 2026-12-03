Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300090;
	b=dqsbpa/sT4hE7AwVgVd4WSu8n66+7SWBfrGr3iC3b3pfDDvdS+8lUydxF7Q2a5QFF32R
	 0SfPTVd9jnBldD6n8rYByPk1flf/2TAIEUStkcf9tjTLLFxHXxnvjcc2/jvqcmx8Tmz4u
	 HRMyFt02VWrQ/8Th4L6+x5s7I7dKicILnk0R8cN8SdPHlCY6nus7Hi6sPcguQlvAzJKNH
	 XhKqw//FhFZWSsJWQpV9T9fP3phSxKgR3gJb7oQ0vgR0cwo1B/NXj+bwj/WXbA7lKB6S2
	 1yqafN8FdG3YhpA+TrUPgN0e20Qb9YfYsYDzlrkgKF/n8wXTvx/GTtjnTR0QCo6d5jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300090;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YWthGV+J5X61BiV8hOtFFnhMT3DKOlpjPVl5B6J+WoA=;
	b=Mf5/Hnb/1lSCjxwRzLDUsm9frT2N1YhXgn7uS1NG4EgRMFTY3mJcluM+rl+hBKwghCDB
	 vy8+S4M39WQUFfTBhsHPg/myav4KIh3VzOVGAA9pYxKB46Eav5FYriG4I5ubQ+DMS8u7Z
	 5FlRe+2zWAYo1RczkhhscEy9YQk3qMIa3e7Kdk6+nwokjft4SUjZE0GxznAScWd9xXvYu
	 iezmyG7b7EDr/4dewLWKT+gGpOwfjYFi8bDlwWfqN3xckKFeBcvm/+UPi8G6ys01yC1DW
	 Ui4nw2patO3/lWG8C9+jx9uXIM0u+7fuQgN2gwu88aR+vs8cZ4bsh/HDoO0DpS2+M9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHr985K1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A1C606A690
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 12:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHr985K1
Received: by smtp.kernel.org (Postfix)
	id 79CF41F00925; Thu,  3 Dec 2026 12:14:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796300090;
	b=vJa5SlUw+pqe8nkfJPx5/qm0IjrsSI4S6Iz9SzY8/r+FHpc2LMXClSH2P2b0Hn+WnKT0
	 PjOJFcLyGGdHSrpo5c0SA+PqiU824UuUpSAaGhhxoI0T0eSm0OJ+sYHtBaVsKMQoLHker
	 uK7Iq1iVl+TR1/ykh/HSCHWkgBh4kJuUUodNTtnc3it6dtVLhW/Zkdzzw7G9EI2bfv88n
	 QqG/rXw6MgwZsm5hiLOMdrNIDYZq87eX6cWu6/7rxznokbjWp94MjyJpafxfYdj1NhcsZ
	 UrP4HzwUWRQ3gbIpoQb2gWByea+Gb07k08VeHpv4dGllULWqANlRdFrOLYanBuDPJyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YWthGV+J5X61BiV8hOtFFnhMT3DKOlpjPVl5B6J+WoA=;
	b=GYK/gy5JaAcvxmGqthsV8Fh7FYnY5ab0rghEwO1izqrHvG4e9ij6kSXqKfRtfP5rtEAZ
	 znsHcywzEvtw82TUBUCsWmc9JUMG8Ewgg3R13sCv3JS4yKLCGZFU7h7cdRug1zTfGlobB
	 E+ya9Vr3yI/qldb8xY/0HPDTtf/GU8AZU94vmoVCuuIF8pziOBL97IAnlaxLMPGccKoAz
	 fm0EL0/P8VkR0031JSKF51E94R2+onjaDCY7W6Q+DPX01swY9sKjGuAG6YjHO5i1+9veI
	 Wj4BNtSUfGFjX/KvD0f6l2p2eLleQ/ykYIBFFMk1TJP1/3C5DZ3a0jr99r71sIGxpgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHr985K1;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B59531F00893
	for <syzbot@kernel.org>; Thu,  3 Dec 2026 12:14:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHr985K1
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B59531F00893
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so15714943a12.2
        for <syzbot@kernel.org>; Thu, 03 Dec 2026 04:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300088; x=1796904888; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWthGV+J5X61BiV8hOtFFnhMT3DKOlpjPVl5B6J+WoA=;
        b=iHr985K1aQc58XwKji0M1plBYJPT6QJh2kjRWh6k1TGe0hSNT7meyf8feXOzOrkfVL
         I2ykSG1WGd3NAbSI6Wzo/ZHWfj3IsIvsaYNGc1ZlkJPLlOz3FfpTGRquLqM4VzfSBa8v
         TFHJy8ek/RQzoPmv2KD39QD4IR9ywSmD+bQuQgq50+bukZnSXiB2k3IfxKUwvdBR+4H6
         RwBXxQCy0NiNCsv3GWRD53Ts0fQdR1zY3eyJlRijDhEEliXXWqcx4m56tdCoCiDgDX/+
         w48pT0rzHZsRRVZuO+nA6PKHDhzi5Y/3tRD0WHgxhpT1wU7kk2VAumNJCxhB79WZOLwB
         t0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300088; x=1796904888;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWthGV+J5X61BiV8hOtFFnhMT3DKOlpjPVl5B6J+WoA=;
        b=H3VdEC70AcwufqhKxOzrKmx4TuUVc4979ZvKSMDXvjyP2mWyrkRXoccKJzcLOugulH
         NCrySJ5tbrzXgBbRFsgQWX5ZDsTgLQgMBjwndZz2KBo8uGRxMrvvdByBo+JMNAYy0XAb
         FXHcdN/dR66ClbiH/md/uG0lTXMU9n3bAly/jlVBGKYWNr27rUYiUvsw7JqI1VNkd5ce
         0YKweaI3XaQnUE5LUODJztWnnCNO9UWPRYxGF2u+rY8HuyeqlMJLRBd3Vg4EN18h6nFF
         LTEH6AQnCPjq+rHa+mQ5kEj3aXh27MmP2d8omn7ldcZoGcHnou//0rBJI+FXW6+LEq6q
         J6ug==
X-Gm-Message-State: APuU4Z+SIEQmCp7tJMXTGE0wwZATQRmd0I27Rr3sFZh4RAYqpDNaGCz7
	mbcrUim30FKWg6thWHpN3oG3y35i6oDwdd0eUyS9ogRSL7Esl7h1AXvOfB4bKrL1D4Q=
X-Gm-Gg: AZFdTZfPV5beEtmo8v4T7QdKozTqmVEa1M2SiiPWI6bV6wYHoE1H2R9YI1FAXVz11V0
	6irxnAF5xYhcxQlrXAGFyt98Erh5cMQ/5MmAYrUY6B1MCdw7j945NJX3DHO4hbbc49j/BB11WrW
	vEZPuTErtGb90F6jWudLrLM8C74fkig1zkC6oXvMG9e2B0LzoqRZ3mdk++Rmn5E+dl5xRmhlOYy
	6AVRqpZhIPJVmHahJTqaH6Bpa/IZ7hXaZiZblFK83zigX3XLfA0rG2ziVh2JpGDowddD6MTuNuZ
	oBwa3Tbp2WbKg2G0hpk4m/OraMLdHa+a7ufgUz6/0QutNagkBQPTmpP0n9D1bS4NRyKLXplL1y6
	S4T3PVKLcnMqQDo5Y/+ThFEwIgYfc7mdpfqOH7YknGjKTfyQn4vhQTit2Q9cxsecnDgf2+eQE5O
	qkbdjghBq1gvnOdqVteLqko4IiBEgqmCC3npDD8FCs1sNa0srlXTpZXisBYO0srLp1zu5khIPms
	0BdPmPY25ddKNAvhos2Ui/JAz0Dju/Bh42EbIXSBOfwuFr6RiMdUnBG2SAfNjBzw81wgW6+sp6e
	N67yjgtDmA2+HECRxG+L1Pi5yGAZ7gaOjH4KxC10OZHqOnzFMGm6dpBnK77w0kaVTqUdu3xy/0w
	kCpDxRQdDU4uUc1zUHGk2c7nVawpssRanWNdEhz+Cz26BHckej24PK//udwRMtjLVzuwMoRb7GC
	aWG9T8NIUevhrjtWyP6IJRTPy9U9ieldONy2CmfkJ0EGXe1gSa61OrTWki64SOlLv1gxJLiWltT
	/xOUMH6ND0=
X-Received: by 2002:a05:6402:d09:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6bb06df246emr20741694a12.24.1796300087845;
        Thu, 03 Dec 2026 04:14:47 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17340105a12.1.2026.12.03.04.14.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:14:47 -0800 (PST)
Message-ID: <83a7d83a-0115-4007-b920-697cc1a3ad88@gmail.com>
Date: Thu, 3 Dec 2026 13:14:47 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] net/sched: taprio: fix RCU stall due to small
 schedule intervals
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <3e71ab96-4043-41af-856e-0c4c7373fb95@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <3e71ab96-4043-41af-856e-0c4c7373fb95@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 5/22/26 09:30, syzbot wrote:
> The taprio qdisc allows configuring schedule intervals that are
> physically valid for high-speed links but are far too small for the
> software hrtimer subsystem to handle. For example, at 10 Gbps, the
> minimum duration for a 60-byte frame is 48 nanoseconds. If a user
> configures an interval of 255 nanoseconds, it passes the physical
> validation check.
> 
> However, the execution overhead of the hrtimer interrupt itself is
> typically much larger than 255 nanoseconds. When the hrtimer fires,
> advance_sched() calculates the next end_time by adding the interval to
> the previous end_time. Because this advancement is smaller than the
> interrupt overhead, the newly calculated end_time is still in the past.
> When advance_sched() returns HRTIMER_RESTART, the hrtimer subsystem sees
> the timer is already expired and executes it again immediately. The
> timer never catches up to the current time, trapping the CPU in an
> infinite hrtimer interrupt loop and causing an RCU stall.
> 
> Fix this by introducing a two-fold solution. First, in advance_sched(),
> introduce a loop to advance the schedule until the calculated end_time
> is strictly in the future. This ensures that if the hrtimer fires late,
> it will skip over schedule entries that are already in the past instead
> of blindly advancing by a single entry. Second, in fill_sched_entry(),
> enforce a minimum interval of 1 microsecond (NSEC_PER_USEC) when
> software scheduling is used. This prevents users from configuring
> schedules that the software cannot physically keep up with, avoiding
> excessive CPU time spent in the interrupt handler.
> 
> Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
> Assisted-by: Gemini:gemini-3.1-pro-preview Gemini:gemini-3-flash-preview syzbot
> Reported-by: syzbot+2e90866706ad999df132@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=2e90866706ad999df132
> Link: https://syzkaller.appspot.com/ai_job?id=a76df798-c9cc-4943-937d-81102e228a11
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
> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 45245157e..9e298b0cf 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -925,6 +925,7 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  	struct sched_entry *entry, *next;
>  	struct Qdisc *sch = q->root;
>  	ktime_t end_time;
> +	ktime_t now;
>  	int tc;
>  
>  	spin_lock(&q->current_entry_lock);
> @@ -951,36 +952,44 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>  		goto first_run;
>  	}
>  
> -	if (should_restart_cycle(oper, entry)) {
> -		next = list_first_entry(&oper->entries, struct sched_entry,
> -					list);
> -		oper->cycle_end_time = ktime_add_ns(oper->cycle_end_time,
> -						    oper->cycle_time);
> -	} else {
> -		next = list_next_entry(entry, list);
> -	}
> +	now = taprio_get_time(q);
>  
> -	end_time = ktime_add_ns(entry->end_time, next->interval);
> -	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
> +	do {
> +		if (should_restart_cycle(oper, entry)) {
> +			next = list_first_entry(&oper->entries,
> +						struct sched_entry, list);
> +			oper->cycle_end_time = ktime_add_ns(
> +				oper->cycle_end_time, oper->cycle_time);
> +		} else {
> +			next = list_next_entry(entry, list);
> +		}
>  
> -	for (tc = 0; tc < num_tc; tc++) {
> -		if (next->gate_duration[tc] == oper->cycle_time)
> -			next->gate_close_time[tc] = KTIME_MAX;
> -		else
> -			next->gate_close_time[tc] = ktime_add_ns(entry->end_time,
> -								 next->gate_duration[tc]);
> -	}
> +		end_time = ktime_add_ns(entry->end_time, next->interval);
> +		end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
>  
> -	if (should_change_schedules(admin, oper, end_time)) {
> -		switch_schedules(q, &admin, &oper);
> -		/* After changing schedules, the next entry is the first one
> -		 * in the new schedule, with a pre-calculated end_time.
> -		 */
> -		next = list_first_entry(&oper->entries, struct sched_entry, list);
> -		end_time = next->end_time;
> -	}
> +		for (tc = 0; tc < num_tc; tc++) {
> +			if (next->gate_duration[tc] == oper->cycle_time)
> +				next->gate_close_time[tc] = KTIME_MAX;
> +			else
> +				next->gate_close_time[tc] =
> +					ktime_add_ns(entry->end_time,
> +						     next->gate_duration[tc]);
> +		}
> +
> +		if (should_change_schedules(admin, oper, end_time)) {
> +			switch_schedules(q, &admin, &oper);
> +			/* After changing schedules, the next entry is the first one
> +			 * in the new schedule, with a pre-calculated end_time.
> +			 */
> +			next = list_first_entry(&oper->entries,
> +						struct sched_entry, list);
> +			end_time = next->end_time;
> +		}
> +
> +		next->end_time = end_time;
> +		entry = next;
> +	} while (unlikely(ktime_compare(end_time, now) <= 0));
>  
> -	next->end_time = end_time;
>  	taprio_set_budgets(q, oper, next);
>  
>  first_run:
> @@ -1061,6 +1070,13 @@ static int fill_sched_entry(struct taprio_sched *q, struct nlattr **tb,
>  		return -EINVAL;
>  	}
>  
> +	/* hrtimers cannot keep up with very small intervals */
> +	if (!FULL_OFFLOAD_IS_ENABLED(q->flags) && interval < NSEC_PER_USEC) {
> +		NL_SET_ERR_MSG(extack,
> +			       "Invalid interval for software schedule entry");
> +		return -EINVAL;
> +	}
> +
>  	entry->interval = interval;
>  
>  	return 0;
> 
> 
> base-commit: 5200f5f493f79f14bbdc349e402a40dfb32f23c8
The C reproducer from this report reproduced the RCU stall on
241dec6f9ab7. With 7a48731e43e3 it completed a 240 second run without
an RCU stall or another kernel report. The fix is present in
netdev/net-next.

#syz fix: net/sched: taprio: do not replay missed entries in advance_sched()

-- 
Krystian Kaniewski
