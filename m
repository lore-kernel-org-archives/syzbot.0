Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299181;
	b=RN6qzvJ4unN2PZyUVAaYxYjjyjqhmIP+mytv8f63kHj49mULlz50+HTThTGgxg2RU+Wg
	 AyFF2+l2LAQ6rIumlrgdxVhnx3vNFktEgTuu6AdNPUZpDNbwCpJ1luJcxewblD8ZFDZn6
	 pSv/oAB2FASRo5Hl/u8wc2o8AIeG1mrTBl04CEByv6QGHfus902Uo008u8IYPxIlDAda9
	 W6K5AIBMuQ8wVMSqyG7X3CQM+rSKsc6iJHpBSE3hRx1Ys4cLCcEzTO1zDX0l5nA2VfJ/y
	 hnktqKgMbfKsf8CC+47+Z39B7xVi/8nrTijjFLVIgQdHvbPGd3TTUCc81jhXu2EH6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299181;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=m92ZRGzyGsw4a0pi/Afv1PxQ0e9BaFUpYjgN4UB2SPA=;
	b=u7244C7ZstEJpOlWymUAlvAiN3Qnyg8U12pubuPNXygXcNl0BEIr43SJXufEu+sdLODz
	 IHehjMOGb/dNbmiTsmUgdAFFn7tf9oTnhhrt72HK4+ikcH4nZCZvCohhc0MCz7x9d1G0m
	 bAZITBYHMBoIwDRX0uhlYbmqCqpwq+MqdvxYvhKoCOwwXpRCLqCtY6iCxtmavUFd+BEc+
	 RAduT14yz/7b3LsA4lNr/uUDPZWf8ClD+Sr9Mm5FCmv2y5eIvBH0TwqQmBOuSAF4KbfPb
	 rzD2D4IXl0PpOLB7veDeE3Rjwj1F4R2zs1cO0KRtnms3Gxj4ESHnVgAieRpXo7XPHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4617B606A330
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 11:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4617B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71ade585746so7744891eaf.0
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 03:59:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299180; x=1796903980;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m92ZRGzyGsw4a0pi/Afv1PxQ0e9BaFUpYjgN4UB2SPA=;
        b=Sb7vAF/xES+j/OqMzGz/bVVhhQNiQ1cmU0HI0NfG+LDeOiVA34naYTBo3UL8949DAG
         wjncEvvXTiLDe8DXf77FAd5UUPcSRxNv234ekWFx/7OLP3FB4NVzQLPiw84zF9RRLGHi
         DVfLjSv+JJA1of7/q9YipSNl3xENULtZN4o5EyTQZQA+U4BNFmzvK0kP+eRaAMcYxYq9
         94217bfHrvkIvfxlryv0NCsc/6Q8+4Geps7Z9VkU1t+5INag/DNR9SBVsZVmu0VtQdNY
         ZO26kG6JRF++US0sfG+rzFYNYvw5C9jDOZrDKteflsK7BvFvh3SItchYvg5IIGddMF9I
         XWbQ==
X-Forwarded-Encrypted: i=1; AL+hErF/NH0AIvYGAJfvJaWskJ+gNBhPKlZndP7HbpUfICRL49jQUFYQZYr0r+w806IYG32j+fDtySk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+y+2ju9NnORUMluxcJ+1rvtnnHWGM+VB0/dmAPRnhxFEw/oXDQ
	FujDPzNsDnxCztTlIKUFxXVp/boAu5CmLDmB0Lsmn7qZj6WCT4ocaiP6fvMJy1xloIQeRx6KoRo
	r37/4d7ml8pxIlKbGJAR+bbqqj0MRCatBuSu9sl7NVDz+PmMTrCah+8FBjKA=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:5709:10b0:71a:f119:9c1c with SMTP id
 006d021491bc7-71b3920f378mr26360944eaf.11.1796299180264; Thu, 03 Dec 2026
 03:59:40 -0800 (PST)
Date: Thu, 03 Dec 2026 03:59:40 -0800
In-Reply-To: <98324f0c-b0de-46e4-9a0f-88cb22766568@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1159ac.8744ccba.1c9cf9.00d1.GAE@google.com>
Subject: Re: [PATCH RFC] net/sched: taprio: fix RCU stall due to small
 schedule intervals
From: syzbot <syzbot+2e90866706ad999df132@syzkaller.appspotmail.com>
To: krystianmkaniewski@gmail.com
Cc: krystianmkaniewski@gmail.com, syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-upstream-moderation@googlegroups.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> On 5/22/26 09:30, syzbot wrote:
>> The taprio qdisc allows configuring schedule intervals that are
>> physically valid for high-speed links but are far too small for the
>> software hrtimer subsystem to handle. For example, at 10 Gbps, the
>> minimum duration for a 60-byte frame is 48 nanoseconds. If a user
>> configures an interval of 255 nanoseconds, it passes the physical
>> validation check.
>> 
>> However, the execution overhead of the hrtimer interrupt itself is
>> typically much larger than 255 nanoseconds. When the hrtimer fires,
>> advance_sched() calculates the next end_time by adding the interval to
>> the previous end_time. Because this advancement is smaller than the
>> interrupt overhead, the newly calculated end_time is still in the past.
>> When advance_sched() returns HRTIMER_RESTART, the hrtimer subsystem sees
>> the timer is already expired and executes it again immediately. The
>> timer never catches up to the current time, trapping the CPU in an
>> infinite hrtimer interrupt loop and causing an RCU stall.
>> 
>> Fix this by introducing a two-fold solution. First, in advance_sched(),
>> introduce a loop to advance the schedule until the calculated end_time
>> is strictly in the future. This ensures that if the hrtimer fires late,
>> it will skip over schedule entries that are already in the past instead
>> of blindly advancing by a single entry. Second, in fill_sched_entry(),
>> enforce a minimum interval of 1 microsecond (NSEC_PER_USEC) when
>> software scheduling is used. This prevents users from configuring
>> schedules that the software cannot physically keep up with, avoiding
>> excessive CPU time spent in the interrupt handler.
>> 
>> Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
>> Assisted-by: Gemini:gemini-3.1-pro-preview Gemini:gemini-3-flash-preview syzbot
>> Reported-by: syzbot+2e90866706ad999df132@syzkaller.appspotmail.com
>> Closes: https://syzkaller.appspot.com/bug?extid=2e90866706ad999df132
>> Link: https://syzkaller.appspot.com/ai_job?id=a76df798-c9cc-4943-937d-81102e228a11
>> To: "David S. Miller" <davem@davemloft.net>
>> To: "Eric Dumazet" <edumazet@google.com>
>> To: "Jamal Hadi Salim" <jhs@mojatatu.com>
>> To: "Jiri Pirko" <jiri@resnulli.us>
>> To: "Jakub Kicinski" <kuba@kernel.org>
>> To: <netdev@vger.kernel.org>
>> To: "Paolo Abeni" <pabeni@redhat.com>
>> To: "Vinicius Costa Gomes" <vinicius.gomes@intel.com>
>> Cc: "Simon Horman" <horms@kernel.org>
>> Cc: <linux-kernel@vger.kernel.org>
>> 
>> ---
>> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
>> index 45245157e..9e298b0cf 100644
>> --- a/net/sched/sch_taprio.c
>> +++ b/net/sched/sch_taprio.c
>> @@ -925,6 +925,7 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>>  	struct sched_entry *entry, *next;
>>  	struct Qdisc *sch = q->root;
>>  	ktime_t end_time;
>> +	ktime_t now;
>>  	int tc;
>>  
>>  	spin_lock(&q->current_entry_lock);
>> @@ -951,36 +952,44 @@ static enum hrtimer_restart advance_sched(struct hrtimer *timer)
>>  		goto first_run;
>>  	}
>>  
>> -	if (should_restart_cycle(oper, entry)) {
>> -		next = list_first_entry(&oper->entries, struct sched_entry,
>> -					list);
>> -		oper->cycle_end_time = ktime_add_ns(oper->cycle_end_time,
>> -						    oper->cycle_time);
>> -	} else {
>> -		next = list_next_entry(entry, list);
>> -	}
>> +	now = taprio_get_time(q);
>>  
>> -	end_time = ktime_add_ns(entry->end_time, next->interval);
>> -	end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
>> +	do {
>> +		if (should_restart_cycle(oper, entry)) {
>> +			next = list_first_entry(&oper->entries,
>> +						struct sched_entry, list);
>> +			oper->cycle_end_time = ktime_add_ns(
>> +				oper->cycle_end_time, oper->cycle_time);
>> +		} else {
>> +			next = list_next_entry(entry, list);
>> +		}
>>  
>> -	for (tc = 0; tc < num_tc; tc++) {
>> -		if (next->gate_duration[tc] == oper->cycle_time)
>> -			next->gate_close_time[tc] = KTIME_MAX;
>> -		else
>> -			next->gate_close_time[tc] = ktime_add_ns(entry->end_time,
>> -								 next->gate_duration[tc]);
>> -	}
>> +		end_time = ktime_add_ns(entry->end_time, next->interval);
>> +		end_time = min_t(ktime_t, end_time, oper->cycle_end_time);
>>  
>> -	if (should_change_schedules(admin, oper, end_time)) {
>> -		switch_schedules(q, &admin, &oper);
>> -		/* After changing schedules, the next entry is the first one
>> -		 * in the new schedule, with a pre-calculated end_time.
>> -		 */
>> -		next = list_first_entry(&oper->entries, struct sched_entry, list);
>> -		end_time = next->end_time;
>> -	}
>> +		for (tc = 0; tc < num_tc; tc++) {
>> +			if (next->gate_duration[tc] == oper->cycle_time)
>> +				next->gate_close_time[tc] = KTIME_MAX;
>> +			else
>> +				next->gate_close_time[tc] =
>> +					ktime_add_ns(entry->end_time,
>> +						     next->gate_duration[tc]);
>> +		}
>> +
>> +		if (should_change_schedules(admin, oper, end_time)) {
>> +			switch_schedules(q, &admin, &oper);
>> +			/* After changing schedules, the next entry is the first one
>> +			 * in the new schedule, with a pre-calculated end_time.
>> +			 */
>> +			next = list_first_entry(&oper->entries,
>> +						struct sched_entry, list);
>> +			end_time = next->end_time;
>> +		}
>> +
>> +		next->end_time = end_time;
>> +		entry = next;
>> +	} while (unlikely(ktime_compare(end_time, now) <= 0));
>>  
>> -	next->end_time = end_time;
>>  	taprio_set_budgets(q, oper, next);
>>  
>>  first_run:
>> @@ -1061,6 +1070,13 @@ static int fill_sched_entry(struct taprio_sched *q, struct nlattr **tb,
>>  		return -EINVAL;
>>  	}
>>  
>> +	/* hrtimers cannot keep up with very small intervals */
>> +	if (!FULL_OFFLOAD_IS_ENABLED(q->flags) && interval < NSEC_PER_USEC) {
>> +		NL_SET_ERR_MSG(extack,
>> +			       "Invalid interval for software schedule entry");
>> +		return -EINVAL;
>> +	}
>> +
>>  	entry->interval = interval;
>>  
>>  	return 0;
>> 
>> 
>> base-commit: 5200f5f493f79f14bbdc349e402a40dfb32f23c8
> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git 7a48731e43e33ee28cb714654e9fb180b19c18ee

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> -- 
> Krystian Kaniewski
>
> -- 
> You received this message because you are subscribed to the Google Groups "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller-upstream-moderation/98324f0c-b0de-46e4-9a0f-88cb22766568%40gmail.com.
