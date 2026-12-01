Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132776;
	b=fjZPH+gle+0xFnkHGlHKzpo5wQzcQSOMlnns7g9+/UDg50H0Kyc4KI704kKk5FvG2+fU
	 m2X180ZVSfrZQPdTZTQy7V4Zd9xTltRKuosEeanl25+6AzPi/w7HsIMPLhbxpw7+Wm//N
	 jO80lR6zANjEi+lO4pdwOuXX4caVAhOv5ghJ630PaclbgvHXt3V2epHS8xMrhoOWreDr2
	 6+5bGM/E8Gu0cBddexfxcL11wwkvwpkEu7qcowIGax4SylX1FJxsu8dmPSMlHWdu2AXM6
	 +8lbQVAAooEYXNBhm4taf3JW/sar0gYJgQiPlPyH5NFxHHPDxZUyxNYZTCLBYbqB7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132776;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 DKIM-Signature;
	bh=N2pNgMzJd2Dhc7+UfcFuYwTL5ujHX+ceqUx2nelAf6A=;
	b=UTL7uZJml5JSXA9k4KG9rN/73nUAVbXpMY0kEbk62fhA9na0EuPMqGw6V9JPCU9rZm3F
	 zgEcCzJBxrr5uL01e8GuZrYyGh9yRiI4Bj0SbYGs8SpTODj0VmBq59w7IgpqihJAP0Ht/
	 njbQNMNsRecNmTSx2E94Kki4eNCghWg3fKS1/5j+esqRTYddeAf7gvDQIo/4gIfct7QFF
	 Q1KSF+00M7Ihpx3zuiL0xowFk41kQ3cFVA/KosSgMW2nP69/MEeI0vpqig6If/PpAWCy+
	 UweNIJ+RNFqA3Fwm7AHTngnY8LbZDmo0Rm2IRLkFJ6jPbPBOJk/sKqaKOKlsWaMi0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=GPEdR4cF;
	arc=none smtp.remote-ip=217.74.67.49
Received: from smtpo49.interia.pl (smtpo49.interia.pl [217.74.67.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D056A606A327
	for <syzbot@lists.linux.dev>; Tue,  1 Dec 2026 13:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D056A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=GPEdR4cF
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Tue,  1 Dec 2026 14:46:05 +0100 (CET)
Date: Tue, 1 Dec 2026 14:46:02 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC] bpf: Reject rhtab delete and insert in NMI context
Message-ID: <aw7PmhU-5eiRgTMK@nr200>
References: <68c1799b-9c2c-4566-94d3-1adbeb27a73c@mail.kernel.org>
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
In-Reply-To: <68c1799b-9c2c-4566-94d3-1adbeb27a73c@mail.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1796132766; bh=N2pNgMzJd2Dhc7+UfcFuYwTL5ujHX+ceqUx2nelAf6A=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=GPEdR4cFDaSaxiYNUGyh2nAyjCdDQU7/u4aRl0FuZpLQgVlle7Uw6Gg9qeBck4CVi
	 9CIa3qn3j+Pp7q0c8yA/jyyJKnl703khGkNoqCr8L0Eg1hXKDuWXnVVdjKPiAZ5j7m
	 q9f+R9KecRry3iIxfDFFm0NJFfbPJVd0BAPfOhgA=

I would reject this:

1. There is an existing idea (proposed by maintainer) on lore that is better and also fixes one
additional issue (livelock during lookup):
https://lore.kernel.org/all/20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu/.
2. The idea from point 1 is missing one fix for memory allocation in NMI, but I guess it would be
done as follow up and reusing the new trylock_irqsoff.

So, for now:

#syz reject

On lis 29, 2026 01:48, 'syzbot' via syzkaller-upstream-moderation wrote:
> BPF_MAP_TYPE_RHASH operations that remove or insert elements
> (rhtab_delete_elem() and the new-element insertion path in
> rhtab_map_update_elem()) acquire rhashtable bucket bit-spinlocks via
> rht_lock() / rht_lock_nested(). Those functions disable local IRQs and take
> an unconditional spinning lock (trylock = 0). Currently,
> rhtab_delete_elem() and rhtab_map_update_elem() only wrap
> rhashtable_remove_fast() and rhashtable_lookup_get_insert_fast() with
> bpf_disable_instrumentation() / bpf_enable_instrumentation(). While that
> suppresses perf, kprobe, and tracepoint BPF programs during the critical
> section, it does not prevent a BPF program from running in NMI context when
> bpf_prog_active is zero and calling into these mutation paths.
> 
> When a BPF_MAP_TYPE_RHASH bucket lock ("rhashtable_bucket") is first
> acquired in normal task context (for instance via bpf(BPF_MAP_UPDATE_ELEM)
> -> rhtab_map_update_elem() -> rhashtable_lookup_get_insert_fast()) and
> later acquired in NMI context (for instance when a hardware breakpoint perf
> event raises #DB during a syscall and invokes bpf_overflow_handler() ->
> rhtab_map_delete_elem() -> rhtab_delete_elem() ->
> rhashtable_remove_fast()), lockdep reports an inconsistent {INITIAL USE} ->
> {IN-NMI} lock usage:
> 
>   WARNING: inconsistent lock state
>   inconsistent {INITIAL USE} -> {IN-NMI} usage.
>   ... takes:
>   ffff88801fe8b838 (rhashtable_bucket#14){....}-{0:0}, at:
>   rht_lock+0x8b/0x180
>   {INITIAL USE} state was registered at:
>     lock_acquire+0x115/0x350
>     rht_lock+0xa3/0x180
>     rhashtable_lookup_get_insert_fast
>     rhtab_map_update_elem+0x9e4/0x1e70
>   ...
>   Call Trace:
>    <#DB>
>    print_usage_bug+0x28c/0x2e0
>    lock_acquire+0x1dd/0x350
>    rht_lock+0xa3/0x180
>    rhashtable_remove_fast
>    rhtab_delete_elem+0x407/0x1b00
>    rhtab_map_delete_elem+0xe2/0x190
>    bpf_overflow_handler
>    perf_bp_event+0x318/0x430
>    exc_debug_kernel+0xb1/0x140
> 
> This is a real deadlock and safety hazard rather than a lockdep false
> positive. Generic rhashtable maintenance such as rht_deferred_worker()
> acquires rht_lock() without calling bpf_disable_instrumentation(), so an
> NMI interrupting that worker on the same CPU can spin forever in
> bit_spin_lock() if the NMI BPF program accesses the same bucket; NMI
> tracing programs also ignore bpf_prog_active. In addition,
> rhashtable_lookup_get_insert_fast() can allocate nested or resized bucket
> tables with GFP_ATOMIC (nested_table_alloc() and bucket_table_alloc()),
> which is not safe in NMI context.
> 
> Reject NMI callers with -EOPNOTSUPP in rhtab_delete_elem() before calling
> bpf_disable_instrumentation() / rhashtable_remove_fast(), and in
> rhtab_map_update_elem() after the lockless existing-element update path and
> BPF_EXIST check but before allocating or inserting a new element. Lockless
> RCU lookups, iteration, and in-place updates of existing keys via
> rhtab_map_update_existing() do not acquire rht_lock() or allocate bucket
> tables and remain permitted in NMI context. Also update the comments above
> bpf_disable_instrumentation() in both functions to clarify that it guards
> against same-CPU instrumentation re-entrancy for non-NMI callers rather
> than making NMI execution safe.
> 
> Fixes: 16b4d3e2fb24 ("bpf: Implement resizable hashmap basic functions")
> 
> Fixes: 16b4d3e2fb24 ("bpf: Implement resizable hashmap basic functions")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+2fb31ade2d0e920fea9a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=2fb31ade2d0e920fea9a
> Link: https://syzkaller.appspot.com/ai_job?id=9dd3a058-bbe2-4008-9614-1906bedd8a73
> To: "Andrii Nakryiko" <andrii@kernel.org>
> To: "Alexei Starovoitov" <ast@kernel.org>
> To: <bpf@vger.kernel.org>
> To: "Daniel Borkmann" <daniel@iogearbox.net>
> To: "Eduard Zingerman" <eddyz87@gmail.com>
> To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
> To: "Mykyta Yatsenko" <yatsenko@meta.com>
> Cc: "Emil Tsalapatis" <emil@etsalapatis.com>
> Cc: "Ihor Solodrai" <ihor.solodrai@linux.dev>
> Cc: "Jiri Olsa" <jolsa@kernel.org>
> Cc: "Martin KaFai Lau" <martin.lau@linux.dev>
> Cc: "Song Liu" <song@kernel.org>
> Cc: "Yonghong Song" <yonghong.song@linux.dev>
> 
> ---
> diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
> index 6e2115477..a330f0ee1 100644
> --- a/kernel/bpf/hashtab.c
> +++ b/kernel/bpf/hashtab.c
> @@ -3143,11 +3143,15 @@ static int rhtab_delete_elem(struct bpf_rhtab *rhtab, struct rhtab_elem *elem, v
>  {
>  	int err;
>  
> +	if (in_nmi())
> +		return -EOPNOTSUPP;
> +
>  	/*
> -	 * disable_instrumentation() mitigates the deadlock for programs running in NMI context.
> -	 * rhashtable locks bucket with local_irq_save(). Only NMI programs may reenter
> -	 * rhashtable code, bpf_disable_instrumentation() disables programs running in NMI, except
> -	 * raw tracepoints, which we don't have in rhashtable.
> +	 * rhashtable bucket bit-spinlocks are not NMI-safe (can deadlock with
> +	 * rht_deferred_worker() or NMI tracing progs that ignore bpf_prog_active),
> +	 * so NMI callers are rejected above. Disable instrumentation to prevent
> +	 * same-CPU kprobe/tracepoint/perf BPF re-entrancy while holding the
> +	 * bucket lock.
>  	 */
>  	bpf_disable_instrumentation();
>  
> @@ -3249,6 +3253,15 @@ static long rhtab_map_update_elem(struct bpf_map *map, void *key, void *value, u
>  	if (map_flags & BPF_EXIST)
>  		return -ENOENT;
>  
> +	/*
> +	 * Inserting a new element acquires rhashtable bucket bit-spinlocks and
> +	 * may allocate bucket tables with GFP_ATOMIC, neither of which is safe
> +	 * in NMI context. Updating an existing element above is lockless under
> +	 * RCU and remains allowed in NMI.
> +	 */
> +	if (in_nmi())
> +		return -EOPNOTSUPP;
> +
>  	/*
>  	 * Reject new insertions while map_release_uref cleanup walks the
>  	 * table. Without this, new elements could keep triggering rehash
> @@ -3268,7 +3281,7 @@ static long rhtab_map_update_elem(struct bpf_map *map, void *key, void *value, u
>  	memcpy(elem->data, key, map->key_size);
>  	copy_map_value(map, rhtab_elem_value(elem, map->key_size), value);
>  
> -	/* Prevent deadlock for NMI programs attempting to take bucket lock */
> +	/* Prevent instrumentation re-entrancy while holding bucket lock */
>  	bpf_disable_instrumentation();
>  
>  	if (map->key_size == sizeof(long))
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

-- 
Slawomir Stepien
