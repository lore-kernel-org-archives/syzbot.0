Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299178;
	b=pw+y9h37Y+J7yGnnfBYhX5qqZuka3NWEk/4gRNviCqCBiXCOyun56ssGa81uA6ApnhKk
	 Nh8c3fzN7g9vsa/ApzFu4vmTcUGj87ywx5JruZ7QDeNbMZmb/gP4grwiIsKaeEf/hPdWB
	 YKikiKBnh58lB81JjMOV7plLss5aG+BMFE+Lo8tETMUn4uONprrtdT30OJyR8v8OUJ5vT
	 Xx8qoOdt+Sa+saXhaSonof6gm5Ub65ejtKjouBJxbgjV6Q/amgqTsSQjQlqEaxafw9k6U
	 lZ3KSqES+1VPHDrpQxJrDEqlZId1pEHbq+uR2UJB6Uoh2aFSPC1nisEFfY3aY3FaxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SHnmxHW/mjJMDdsEaeZHctHBMaE7rUAPyCAYK450SU8=;
	b=ZWLB87VoB73hOd3+s3IKmjSYPyzwOQUX1m7g9gf716K/T2gyxbS3pjrfIBgrswyrpgNF
	 vzWWxodqdfZXyZK3lsBfcwPO4h4fq25r73k2cl6cqmGaTAmK8WfD4T8aSFG/x87Zt7BR2
	 mCX3jgNlEhhZQN6uxWF6W6H9rJdv3VfEBrZ90vPS3+WUqwrITf+AOUxE12rrKPJLZRM33
	 E5o/pv+A73H8VPLiXWr+B5hlRld7p9y40gXF/fMRx/c8HjJCHCZiMOcKgTqbwSWH7V1aP
	 bHc1VUT9IFyXG1ftVRKx1FbGX2kXtgdHOYzkEYsgsVv/Un83LQEXwYSdYfrmy/umi6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9UENJrz;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6AC606A332
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 11:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6AC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9UENJrz
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c51373ae637so1247087766b.3
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 03:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299176; x=1796903976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHnmxHW/mjJMDdsEaeZHctHBMaE7rUAPyCAYK450SU8=;
        b=j9UENJrz99rU5NLsIWwh1uyb28Q2ovFrt/7v0S0sxHIJwpOC4X4SwHk32M2N1PpUSJ
         965VUKaWABHsWs/Uk4RhCxd2WgwTSLliL5nsdnxpsi1UKo3XqDJf7yL6q9ZSIOV1P0Un
         uz6gk2BhbcPwJwql8Tkd/PTjeUB3cbgMM6V0K5qf5nORhlWrfqq4fa+0cGSI6H/D9+BE
         LX7+GDX9I4fszhUcS91+bBdx30CFG1owwESwdTW1JXE1vUE1SKfAJHHja/yt05ht5Pyq
         RyWbNRl+m1gfu4yLnX82l2Lby3Hssq+ro8Fq3rod6Nn9RuGvRs1OuYPrs/+bFGuyeZS7
         1QYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299176; x=1796903976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHnmxHW/mjJMDdsEaeZHctHBMaE7rUAPyCAYK450SU8=;
        b=eGZ3gk73EwZUDu8m6mB6vQGXfcjkamfjpLsLyAIgmIC6kPLdLSLsGFMFxOmyhEScBl
         MT9NLoAgyYAc0P9xAOFqX4v81hQjaVRg28YPni2B3W1E5QnqEdw+2vLeIoDJteddnhDE
         Qz6pLhifaY0+ODz68g3Fd6xo91ZdvougUsBb9ELOUSsXKW6cVyOdtwSqRAmNSuOqllZ1
         m3nIKwGhyVYn1AxHiZ3hSY7IkPfr6Ngj0oAWoEQNblWfecax2qYb/CSFck434S3fMzkR
         fpYIxWriBaM/sApLorPu3LCjxN6ZbMdvdY6V0aWpG/qHqpwCQ+qi5epmnufzMMrfPLhO
         eifg==
X-Gm-Message-State: APuU4Z9fjUWVJ6YxADNIDzT1N2ieytuqDvrXlj/Ep/UgfhgEGsczqn9h
	n+tLBKJpTbA3C+JIvGuFnSbrs8G/sMP+Axf0v46doEFt2M9CvltNxLXmpJKwNGYnnNA=
X-Gm-Gg: AZFdTZcoDuE3HPrubes+JdleG9Y82RxrlKi6NB8R70Y7u0leEzKNU9yXuT6s/7Eobn8
	faBbuw6ApAfz+qljh1ZPm4154I3XWLkBYqGdSOz4P3n4F29gdGdzz7FcLYkcHgLskF+fXz0AD08
	F2ye6t+nsE9oP4TR7/+NNv8FyzhEnriSPz0CZCqUeF8Jr+y/U8o7zvi5hRvgblNCF5icy/+7GEu
	HAG5yx8Oun6px5SyQlpz5kgBSkLL3jGs6aeTzB79xTSbX3fb9cLyUjhRTdGnMJLUJg7S9hVduLy
	tNt3i5qpjdn1i8sDH3lj4aXkrOzUV0WLYFUzjCiPD3OASP+fIQ6rMYFXJfY6HGnLygAHqZWq7r1
	nxvkUkxsk2AvtgEFMrztsxbgaTLrp46U52wqB29ObzIhCT2PA1dynibPrfkzyJGILfVO3pfnee4
	bbVsT+Dhy99+FgLcfx2PDY5vVPjLHnWamv8lwpiC6UmvkNr3v2+ORz4Ie4GnjR6ErfxDGN59W8R
	5jiLqcW0gmZA3sWCujWJ7mgmGXDkrolEzKmYNIlAlBHrqHKXjOHgEsoopNFo8+kS5jRc2jsUacW
	dB5nDoRHBNl7Sexq+lLCXA+mMcC/X9Bwe7dO9wgyCGmJFLDgf2/KsVHKvgFUMfWHpBL8tYlnbMY
	BMvmnc7mvFAPrvNmgFeV6jQigDBR2e35XXCrFlEqK+29+9UVVPD1Y/n5U/mDcVF2TShIb4R9YMD
	oIPabUUs7HSwk3ChpUUl1086P3aoGfzikNsUedwcRQ/Tj3rtQECpiRMw3vy9ZpJg==
X-Received: by 2002:a17:906:d328:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c513ab0350cmr2727876766b.40.1796299175932;
        Thu, 03 Dec 2026 03:59:35 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm465791666b.32.2026.12.03.03.59.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:59:35 -0800 (PST)
Message-ID: <98324f0c-b0de-46e4-9a0f-88cb22766568@gmail.com>
Date: Thu, 3 Dec 2026 12:59:35 +0100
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
#syz test: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git 7a48731e43e33ee28cb714654e9fb180b19c18ee

-- 
Krystian Kaniewski
