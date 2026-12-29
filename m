Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556858;
	b=mNA3cz1Ik5r9I/fcOSnc7hxOlPOFpXcsIAcWOG8jGcbky8hhxY7cKAucWC3OFT+1cKWk
	 qSFxcCsyaiD15/9K4e3f300XrNtwBB7kTZb21rJO5ZH5LIZur281qeE2jcF4bPU3K88U7
	 WcWMDbpXodtgR6UJuMfGk0zrWgxH8RpvAKbFm6MXnhiPB3yJf3MIhJKUGxKZwDVQW+JUj
	 iv9GSWZvvXWpObxQBiLLvBCT9lJbSOlkhPGXesxOHsZcjvCHec5HjwzcxE7UDrYKnAO+h
	 xN26kUYhXKRJh74pvjIRLjQ9HkfTPofDBO7baq/PAso4JqF0CCSyfiq7tfPZgamsM4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rCEL3aKs7HUQQ/MORUMwuPcjDO73O7YtdJgtW/7h06Q=;
	b=weLFqSh+v0rBv0nvcI3/S7sisxwogu5uZ7M8Vyf7K08J2JeIcqZDdE0VP7mDG5an0NSj
	 Z11CgSi5vF0/Qck7WqMkzJToeNhV8mfsWmqsEc3Hvs4YhoKhBphfxLHsm6zS/Dxeke3IR
	 CPhz8GxRl5o5s366O+qsUrPiPDIvlB0o7OkOjgwHxYdK94JrhF09QR9jv4AVE9d46yX8v
	 95wFSaj3pS9iyHmh/s1rggViAiErsTOJzAr/AQAnlhrrMlSkYSBCqZjFiPnh24MQuzoyX
	 YATqminzjbPgUneUiyu8ZgEriqO0vbFSvxVNLIfQHMzyo4m6ZKaUqaxUhHSb/lh6wAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJEspwek;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F5C606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 15:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJEspwek
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so850014966b.1
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 07:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556856; x=1799161656; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rCEL3aKs7HUQQ/MORUMwuPcjDO73O7YtdJgtW/7h06Q=;
        b=HJEspweky5wQMbrjCr7RsGhjKhHgNj4gtxyD+feovLzHTdt5oEFpY/e0Y4iV2HfsNy
         R/qcIms4VDrtY1CIa0H2w04IarA8NZ8UxTrL1+T/m61waEmokll+w81ZLDt8X3ixtzIj
         i9xlT4YqICefNX+0JxR6Vd400BvFs0VFKCVYRtiC1efAO9q46rij8gAguxTye4hWMSO3
         Oe7LLmb7nAbl+o+hnhHNHIoNzEB/adE5L2rS9/zwJRLfsJSTh4TvuTBuI5LyRmyzPcRC
         jLU+Jz4lhhbCAPZfpX6+Wcmj60WOaHc5iNj9JapculWmiT9NdIbhrXb3JReblm6EZ7kH
         yB/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556856; x=1799161656;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCEL3aKs7HUQQ/MORUMwuPcjDO73O7YtdJgtW/7h06Q=;
        b=wzrnOWU/HWwYKvZ5Nla+9X2L1rzqoiKX7jK8PW3gAWgA/HH3N8SmZof41g8OZqjsAv
         k1ciMIdbq0HI+Jq5fGjHkREsqiahduXn0bKLZZ50PNAiWfeOkEszMsAAickg8JhPjL80
         PVSF6QvZqjq0DMgFupNRT5jY289vtcq8yQmw5KuOCS2ZKXB2kRv7QAiaXy9YgLJAM3Dc
         iv/NYTBySVIrdMrVtyY0SIfmPTKp6g1ZI2n+d+kqGZ553Ovcn1Wk7SsQ6b2dio/9XUu4
         J+4ztxMqZ4ByOKrPLrkseYo/2vljfzJqnByTEtTdcgfhGRv7t9gVCCbYLI+QX384EKQ/
         rjNQ==
X-Gm-Message-State: AB4q+uFbLHn9QrKvucKoiShy8mjNjm+QcAXbcL3qZ4QC+tA1fJR+yGoH
	mVrQ5pV634f3qrAGE9/Gv+LwtVHx89u1aZSB1ciHewuxxLl7y1ptgYBG3Mbcbkyr1do=
X-Gm-Gg: AZFdTZd4KZbvyGN8dHPcfbH4kXB+3GDf890SHrimyTKPiIwnRo74vgxh+2NW8JzoeiC
	sp1wNUwI+irWJUb1Y7M4BlGR0l1XgXSBrfvyDqKp3hk7SjP0V8svhT8sA84c16UwI+eZE73D793
	z/0YBFqPkntJwHi6ICz0XIlmI2BajfJQgaIffBQqDuClR8OYP90hEAz5TjIxk+/96f4259g0jjg
	sZqqrB23jk2P/m9ELReD3pwqz4trt2Xr1blRQzCPpnP/KJ+OL9f+OcFZeHAGnnrISVTuylPDhSb
	uSJ9skl92yiPNEviOVWy6zd2KI+wmxygxkFuOLzcayIjHOhvFAqdnPU6LmdeYO9dkaCAmMR+xnT
	Ic2EuGYGI0SGiAfr1DMprwuH4EUb0qjFbrGgHQkitoDE6564tHtkD/zwNaxD0mU/+QG1n8s8bnC
	CTlYaPie7sK7gG+/W058fsqEFY04bhyZrXbYTL+5CUH3FRUMr1IKTwQm0u9zBTv6b/oF87n4kpe
	V3PQ9smpKFgGVU9FyZ3jM+mbJffAAmM4pV+1j7K9bF7diqlenJEzddiKjG9V8SGyqyKAq5qH7yH
	7fJhKWD6Lw72lqubtvBljP7/6nvBrG1tYjYAvdn7weqCSnOvU/TBPoB+JfexOxzuhinBuegJHai
	QTDVP/GJ+Nqo18gZgDrJqxLkH33I58NunPCgRMqK6Spjd825RumuhAkU3faFA9Aye+kyb6q0gJu
	zZqgIHp5xAIM6uGrZfdEzGCje7+97p5fd/vK2jPtuEm56OxmgVvQgDSKBsPoXHQZzm7FUhdxkl7
	FEzSnrO79L3
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id a640c23a62f3a-c59ea5ff396mr1322092566b.1.1798556856077;
        Tue, 29 Dec 2026 07:07:36 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632746sm874834266b.49.2026.12.29.07.07.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:07:35 -0800 (PST)
Message-ID: <543bb2fc-cd0c-4813-9e86-99959e915ea6@gmail.com>
Date: Tue, 29 Dec 2026 16:07:34 +0100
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
Subject: Re: [PATCH RFC] mm/mglru: serialize capability updates in
 enabled_store()
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <b26918fa-7319-44e0-b776-82f5e259611c@mail.kernel.org>
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Content-Language: en-US
In-Reply-To: <b26918fa-7319-44e0-b776-82f5e259611c@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 21:50, syzbot wrote:
> Concurrent writes to /sys/kernel/mm/lru_gen/enabled through separate open
> file descriptors can run enabled_store() simultaneously because
> kernfs_fop_write_iter() only serializes writes per open file via of->mutex.
> In enabled_store(), only updates to lru_gen_caps[LRU_GEN_CORE] are
> protected by state_mutex inside lru_gen_change_state(), while
> lru_gen_caps[LRU_GEN_MM_WALK] and lru_gen_caps[LRU_GEN_NONLEAF_YOUNG] are
> toggled with static_branch_enable() and static_branch_disable() without any
> common lock. Both static_key_enable() and static_key_disable() only acquire
> cpus_read_lock(), so an enable and a disable call on the same key can race.
> While static_key_enable_cpuslocked() holds jump_label_lock() and runs
> jump_label_update(), it temporarily sets key->enabled to -1; a concurrent
> static_key_disable_cpuslocked() reads that -1 before taking
> jump_label_lock(), triggers the WARNING at kernel/jump_label.c:234
> ("atomic_read(&key->enabled) != 0"), and returns early without disabling
> the key. Concurrent writers can also interleave across the loop and leave
> lru_gen_caps[] in a state matching neither write.
> 
> Move state_mutex out of lru_gen_change_state() to file scope as
> lru_gen_state_mutex, include linux/cleanup.h, and hold
> guard(mutex)(&lru_gen_state_mutex) in enabled_store() after input parsing
> across the entire NR_LRU_GEN_CAPS loop. In lru_gen_change_state(), replace
> the inner lock and unlock calls with
> lockdep_assert_held(&lru_gen_state_mutex), and move the enabled ==
> lru_gen_enabled() early return ahead of cgroup_lock(), cpus_read_lock(),
> and get_online_mems() so those locks are skipped when LRU_GEN_CORE is
> unchanged.
> 
> Removing the inner lock from lru_gen_change_state() ensures
> lru_gen_state_mutex always nests outside cgroup_lock(), cpus_read_lock(),
> and get_online_mems(), avoiding a lock-ordering inversion with the static
> branch helpers that acquire cpus_read_lock() and jump_label_lock().
> enabled_store() is the only caller of lru_gen_change_state(), and no other
> code modifies lru_gen_caps[].
> 
> Fixes: 354ed5974429 ("mm: multi-gen LRU: kill switch")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+01c0f0a7b806c3afd3c2@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=01c0f0a7b806c3afd3c2
> Link: https://syzkaller.appspot.com/ai_job?id=25412355-e61d-429f-8f51-8754aec100a9
> To: "Andrew Morton" <akpm@linux-foundation.org>
> To: "Johannes Weiner" <hannes@cmpxchg.org>
> To: "Kairui Song" <kasong@tencent.com>
> To: <linux-mm@kvack.org>
> To: "Yu Zhao" <yuzhao@google.com>
> Cc: "Axel Rasmussen" <axelrasmussen@google.com>
> Cc: "Barry Song" <baohua@kernel.org>
> Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>
> Cc: "Baoquan He" <baoquan.he@linux.dev>
> Cc: "Michal Hocko" <mhocko@kernel.org>
> Cc: "Qi Zheng" <qi.zheng@linux.dev>
> Cc: "Shakeel Butt" <shakeel.butt@linux.dev>
> Cc: "Wei Xu" <weixugc@google.com>
> Cc: "Yuanchu Xie" <yuanchu@google.com>
> 
> ---
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30..ca2860ccb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -59,6 +59,7 @@
>  #include <linux/mmu_notifier.h>
>  #include <linux/parser.h>
>  #include <linux/swap_ops.h>
> +#include <linux/cleanup.h>
>  
>  #include <asm/tlbflush.h>
>  #include <asm/div64.h>
> @@ -5577,19 +5578,20 @@ static bool drain_evictable(struct lruvec *lruvec)
>  	return true;
>  }
>  
> +static DEFINE_MUTEX(lru_gen_state_mutex);
> +
>  static void lru_gen_change_state(bool enabled)
>  {
> -	static DEFINE_MUTEX(state_mutex);
> -
>  	struct mem_cgroup *memcg;
>  
> +	lockdep_assert_held(&lru_gen_state_mutex);
> +
> +	if (enabled == lru_gen_enabled())
> +		return;
> +
>  	cgroup_lock();
>  	cpus_read_lock();
>  	get_online_mems();
> -	mutex_lock(&state_mutex);
> -
> -	if (enabled == lru_gen_enabled())
> -		goto unlock;
>  
>  	static_branch_enable_cpuslocked(&lru_switch);
>  
> @@ -5626,8 +5628,6 @@ static void lru_gen_change_state(bool enabled)
>  
>  	static_branch_disable_cpuslocked(&lru_switch);
>  
> -unlock:
> -	mutex_unlock(&state_mutex);
>  	put_online_mems();
>  	cpus_read_unlock();
>  	cgroup_unlock();
> @@ -5688,6 +5688,8 @@ static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
>  	else if (kstrtouint(buf, 0, &caps))
>  		return -EINVAL;
>  
> +	guard(mutex)(&lru_gen_state_mutex);
> +
>  	for (i = 0; i < NR_LRU_GEN_CAPS; i++) {
>  		bool enabled = caps & BIT(i);
>  
> 
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

Please rewrite the description so that it matches the jump label code of
the trees this patch goes to, and add a __must_hold() annotation to
lru_gen_change_state(). Keep the rest of the code diff as it is, and
keep 354ed5974429 as the commit this fixes.

Commit 09d9c14d8428 ("jump_label: Add static_key_batch API"), merged
into mainline on 2026-12-21, changed the disable path. A disable that
reads the transient -1 no longer warns and returns. It takes
jump_label_mutex, waits for the enable to finish and then switches the
key off. Mainline, mm-new, mm-unstable and mm-stable all contain that
commit. The description still presents the WARNING at
kernel/jump_label.c:234 and the lost disable as current behaviour, so in
those trees it describes code that no longer exists.

What remains there is the mixed capability state. Two writers through
different open files run the loop at the same time, and each key ends in
the state of the writer that switched it last, so for example "y" and
"1" can leave 0x0005. That is what the patch fixes in current kernels.
Kernels without 09d9c14d8428, which includes 7.4 and the stable trees
with MGLRU, still hit the WARNING and lose the disable, and the
description should say that as well.

The annotation is needed because the patch adds
lockdep_assert_held(&lru_gen_state_mutex) to lru_gen_change_state(). The
same trees carry scripts/coccinelle/locks/must_hold.cocci, added in the
7.5 merge window, which reports a function that asserts a lock without
the matching __must_hold() annotation. Put the annotation on its own
line after the parameter list, indented with one tab, as mm/hugetlb.c
does for gather_surplus_pages():

    static void lru_gen_change_state(bool enabled)
    	__must_hold(&lru_gen_state_mutex)
    {

The macro expands to nothing unless the compiler's context analysis is
enabled, so the generated code does not change.

While rewriting the description, please also leave out the second
paragraph, which retells the diff: the rename of the mutex, the include,
the guard, the assertion and the moved check. The diff shows all of
that, and the third paragraph already explains why the new lock order is
safe. Please also drop the statement that static_key_enable() and
static_key_disable() "only acquire cpus_read_lock()". Both take
jump_label_lock() on their slow path. The point is that their quick
checks of key->enabled run without it.

The same warning was reported on the lists in March 2024 by Yue Sun and
xingwei lee. In that thread Jason Baron suggested extending state_mutex
in mm/vmscan.c, which is what this patch does. Please mention that
report in the description with a link to it, as in the text below, so
that the earlier discussion can be found.

09d9c14d8428 is not marked for stable, so in the stable trees with MGLRU
this patch is the fix for both the WARNING from enabled_store() and the
mixed state. Please add

    Cc: stable@vger.kernel.org

after the Fixes tag.

A description along these lines would be enough:

    mm/mglru: serialize capability updates in enabled_store()

    Writes to /sys/kernel/mm/lru_gen/enabled through different open
    files can run enabled_store() concurrently. Only the LRU_GEN_CORE
    switch is serialized, by state_mutex in lru_gen_change_state(). The
    other capability keys are switched without a common lock, so
    concurrent writers can leave lru_gen_caps[] in a state that none of
    them wrote.

    Before commit 09d9c14d8428 ("jump_label: Add static_key_batch API"),
    the race could also lose a disable. A disable that ran while an
    enable of the same key was still patching code saw
    key->enabled == -1, hit the WARN_ON_ONCE() in
    static_key_disable_cpuslocked() and returned without disabling the
    key. syzbot reported this warning, and it had already been reported
    on the lists in March 2024 [1].

    Make state_mutex a file scope lru_gen_state_mutex and hold it in
    enabled_store() across the whole update, so that two writes cannot
    interleave and the keys end in the state of one of them. Only
    enabled_store() takes the mutex now, so it nests outside
    cgroup_lock(), cpus_read_lock() and get_online_mems().
    lru_gen_change_state() asserts it and checks for an unchanged core
    state before taking those locks.

    [1] https://lore.kernel.org/all/CAEkJfYNNZftjpYBpnH4tEnm82orKtQ6SQn9i3sg7YNO-Df3tSQ@mail.gmail.com/

Thanks,
Krystian
