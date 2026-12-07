Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659211;
	b=1zQMoHYxWI2nvTZALoKHvqTZNILfFaZGHze9YH+MC/Z4dRfoRmlz6wNeEr0GM8UFXOjg
	 6SAS0OlddaLz/PlQhC2BooleFwfnxb2l8ajLMlK/+BiUL9TbYg29W+LtU8opJQzDvl9RJ
	 ROI/sCthXJhZjI0OuZcKIVDH2Q5RZyTQP/kDcbdaiGcWT2nVikyu7HlDl+QGjeDlUlumg
	 ERXRoxaijQ8NhIGl3Ys8OKQPSrSoCNZy9IRU+oCwPRFa1682xDgRZeHog22GOA5xiw92+
	 jK4LdioxnpaFE9OHocDtOXJ+oZ/2kvJPAKrMeniXFsg5l82I20k/CbUnzM6tlvlMl4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bBkjwAvlQpjMEoyo1HFuzXBEGtWTDABjDyuNqIKOA7M=;
	b=uBgr2cenpNOajliBj8RAGowqQuVSwzr6fS0hkC26aePoVUgg3eK4GrO8iNzL1rfo1tOc
	 XktF+sFfmuvjQskda+IC1InLKfd5EkmtiZbhQEPQ9PLaS23PD6n11JQWPivlBdNP+cN78
	 WsC5cipD9pCU5RdpPssfRh+PIOnAIivQzCPxjL7uEzTNXLuEt/5k7i5LRb4rnFJGAam0Z
	 Hme8dafw5Amu+aaJhll3HEpW3FWuoX56XxZqK6g1beKX547bEHGgVpkCYp/P2fJtWLQbS
	 SSpa/4LzDdRNsJqJI7w59xCLYplUJhVyXpnNenMv5IJFixmTROqfmjotluX/TjfCJHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgjBJ4iF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302FE606A339
	for <syzbot@lists.linux.dev>; Mon,  7 Dec 2026 16:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302FE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgjBJ4iF
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-70b875f6f1fso3057360eaf.2
        for <syzbot@lists.linux.dev>; Mon, 07 Dec 2026 08:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659210; cv=none;
        d=google.com; s=arc-20260327;
        b=o82CodAOReOsfswlGUDOEjGjWJmdX2cih5gXJRyphKvpQW54ZXw+oRNBovyBB0XUA4
         1lBjhjR5saLbdU895S7G9AY/k1J1lceZRxs7JsqhNs1x85Hxu6S2h5pwGE3CrCFmC/D9
         j4/JMxdMAb2pNuyI1eELfIRWd1P6UCkjtdrT7t4eU61nbHUzsxmV55btLfvcaygeLGPt
         gYdiBO5RtjDjuvnKsipw9+67HZzcrjz7ZQKk5GNDmkhTfSs840vcMBme5abF3JROlXEy
         iqmkwEAFhihnqqW1iy4teiWL6t0pNIWiNYVJX/3My44c/TgEr3X2WJNuBKKTWAJQ2iR+
         mxEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bBkjwAvlQpjMEoyo1HFuzXBEGtWTDABjDyuNqIKOA7M=;
        fh=qZWcPr4OMCefFcRPM3uN4Zmi358g76qwBGp6jxbnRzM=;
        b=hirBACc+YtQtRB510l2bSGhXMSwZmE3MRhKU6k1nmGSF2z0VO0s2xB/cfscMV2H5GK
         q5KK3MCkCVMv0r67snB8I/nyym3FUZXbz1m1MG9Q3m8cgMvCJWD/gzlQz62zm5YpaVbZ
         fRFY8NYi/vRolmz9pgz3N7HxM0gWsG4nqUAdbBettSjUMgKxNsfAs5B6+7TSVBnt6VVG
         y07XAXfq0jiB3mtEMPVgCMSAStrjHzucrYdi1UNcJPqkRa4o7h7fak8NyJhV6rVBP9Ah
         Iq52tY+ZYUUxh9gMwysFjKg7UjNyuJ8pVE7MIuR1D01grqf9/r9TJ+MrxZObMGBt6MfI
         6QgQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796659210; x=1797264010; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBkjwAvlQpjMEoyo1HFuzXBEGtWTDABjDyuNqIKOA7M=;
        b=IgjBJ4iFkd0pe6jMhk4QoxHQaifuqFDlAIyy17ucAjww1uzGgTeIM5HRqsXtSzsfiu
         oguDX0c3Z8NN88SzrKluPO2xDq7+5IJUy2dtVBgw8OKRV50cjNhJsSAZ2dbstquPypmZ
         IPZ0Q/6FzRKqWxPpwWbm30ybIofcYQDcrRl3oLQEZu6i8VRVMSKY4DDFPXA+ffia7SYp
         2xNd9FnXPqYMXYKUl4CYEzIKmoJyOgGEWgvUZjAGl7O2vBPz1yHfzz/4WhXKzHB5W/ic
         l9sFay6NT6buGrKNsje48JPLaDLxPK27CJGLvIKkOi/qE+V6NZa3U7rDJnelUmZJV9PU
         rc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659210; x=1797264010;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBkjwAvlQpjMEoyo1HFuzXBEGtWTDABjDyuNqIKOA7M=;
        b=fc1cvwP5FVOPkJYjB4pdmaHSspDqUMnn2dOPU2DalDvT/WMyXM/hcXdgPS4hJuiU2A
         KnWX/M2PguV4281jSnpjQMAOqGlW7TarqU595TadnnMMV0lkeSsXfLIonl69EZ4qUt4q
         EpxAwNDSWywrwRG4BcovtzvlZ6blYb3wLDxlvQqSJvL+8enKsTm6YXcm+4M6+aWErNFB
         PZ7YmqMsBnBbiaT7XhIchSRWWQ2XcQTRX0AAPGzs5+97ULgP3m71dxAn4Qr9Q4tZIVbC
         6FcJmyxB9btAB1JO2M4OInUrxchq7GkO26+nAzssU29ZSm+WsVlgo1cRwl+DG0LQa8QN
         Siew==
X-Forwarded-Encrypted: i=1; AL+hErH7NpkonmcAHp01wlCxLLgoekJpVktD7h8/K8NW4FcnBqutB+BghzW+FqwtDKXLii/kUIVe+OM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9kpqK31k/ltrn2sbgyYgZfMTY3iO3Qyp8z/uXe4sQXg0VjAa73
	HvAZTDfhT7cAiF+BNvuthlxESoyHFMJSAjBpCjDDbQnyYYjUtr+zkxqfLqPdIoSbWkkr+iTdam1
	KIwpR5eOTEPyGzekfvlNrsQVh46AlOVMzGRbuaRIhp1xoZKxD0+IvuIKv
X-Gm-Gg: AZFdTZekwTZwann0Ynmv/49QKLPD6fTZN0+s2BTzbdidY0N+ne4Wsd234AbGB1ySja5
	bFFHl9+Fm+XjlxuStySfcTKdakYXlSgkS5UzGCJBlFd5B6kv8kgcwb+iHZUDyjpIxaVv5bObqQ/
	K4S2cBRPDe5KfNxGvBqKww0FvP+Mx2r8d/DnKnGXyoZW1Y9/000uj3CVPnS2UtWiDdi1hkPWFyP
	u6pJMR2Lttdv4L6lq/K3yuGEgPqu8B82zPE79VtxQPnhpV0LVQ6dHgU9h9Kbj15XvcYIAALY9Jm
	u8oJuW1IkYcn17aXDFpKal8PHhqQRXOFFX/43sev9EjnyczCbFTbfKHg3Gs1AT0Ry3c1l298zi2
	yngWRvPVUjOIRaHpc1pOKSpoWsZCdLR8YBeacOx37DTrWQcv00ixQGLfOFJuKdrD+f9JCwmHat3
	Rgl9NwQ+kET5/BLZVMkVT7+PCWhyKS0KZfJVYVaDvMHJNNQ4Pp/49c
X-Received: by 2002:a05:6820:c5d1:10b0:70d:53f5:e5e1 with SMTP id
 006d021491bc7-71bf2060eb1mr5588002eaf.42.1796659208001; Mon, 07 Dec 2026
 08:00:08 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b16d6a1.8e7d6985.3a952.0170.GAE@google.com>
In-Reply-To: <6b16d6a1.8e7d6985.3a952.0170.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Mon, 7 Dec 2026 16:59:56 +0100
X-Gm-Features: Aa3M54qEu8-1A5Xpk3V3bvnfgoOU622gHyCmM6JkLYHf9RtKjFee-Tt7-sw7pIU
Message-ID: <CANp29Y725mTz0aWvkYyz=YXpvFPGT_hm=MjKvH07jOAE4p-Z_g@mail.gmail.com>
Subject: Re: [moderation/CI] Re: netfilter: conntrack: serialize helper
 extension allocation
To: syzbot ci <syzbot+ci4cee0af2ad2c79a5@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Mon, Dec 7, 2026 at 4:54=E2=80=AFPM syzbot ci
<syzbot+ci4cee0af2ad2c79a5@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] netfilter: conntrack: serialize helper extension allocation
> https://lore.kernel.org/all/20261201085814.82573-1-alex000young@gmail.com
> * [PATCH net] netfilter: conntrack: serialize helper extension allocation
>
> and found the following issue:
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> Full report is available here:
> https://ci.syzbot.org/series/6761df87-b76d-4b3c-80ff-3b3a54bb4242
>
> ***
>
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> tree:      net
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netde=
v/net.git
> base:      229a3df3965f65d673a40b89433518812091eee5
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/ac38eb7b-80da-4211-9d9f-aff64c934=
cfe/config
> syz repro: https://ci.syzbot.org/findings/10737bbe-8ad3-46bd-b701-be3b829=
48430/syz_repro
>
> INFO: trying to register non-static key.
> The code is fine but needs lockdep annotation, or maybe
> you didn't initialize this object before use?
> turning off the locking correctness validator.
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
>  register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
>  __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5162
>  lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
>  __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
>  _raw_spin_lock_bh+0x36/0x50 kernel/locking/spinlock.c:205
>  spin_lock_bh include/linux/spinlock.h:353 [inline]
>  nf_ct_helper_ext_add+0x23/0xb0 net/netfilter/nf_conntrack_helper.c:187
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> BUG: sleeping function called from invalid context at ./include/linux/sch=
ed/mm.h:322
> in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 5897, name: syz.0.=
17
> preempt_count: 201, expected: 0
> RCU nest depth: 0, expected: 0
> INFO: lockdep is turned off.
> Preemption disabled at:
> [<0000000000000000>] 0x0
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  __might_resched+0x36a/0x4c0 kernel/sched/core.c:9250
>  might_alloc include/linux/sched/mm.h:322 [inline]
>  slab_pre_alloc_hook mm/slub.c:4673 [inline]
>  slab_alloc_node mm/slub.c:5011 [inline]
>  __do_kmalloc_node mm/slub.c:5530 [inline]
>  __kmalloc_node_track_caller_noprof+0xec/0x720 mm/slub.c:5662
>  __do_krealloc mm/slub.c:7075 [inline]
>  krealloc_node_align_noprof+0x19a/0x390 mm/slub.c:7096
>  nf_ct_ext_add+0x1f3/0x4a0 net/netfilter/nf_conntrack_extend.c:126
>  nf_ct_helper_ext_add+0x2f/0xb0 net/netfilter/nf_conntrack_helper.c:188
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> ip_tables: iptables: counters copy to user failed while replacing table
>
>
> ***
>
> If these findings have caused you to resend the series or submit a
> separate fix, please add the following tag to your commit message:
>   Tested-by: syzbot@syzkaller.appspotmail.com
>
> ---
> This report is generated by a bot. It may contain errors.
> syzbot ci engineers can be reached at syzkaller@googlegroups.com.
>
> The email will later be sent to:
> [alex000young@gmail.com coreteam@netfilter.org davem@davemloft.net edumaz=
et@kernel.org fw@strlen.de kuba@kernel.org netdev@vger.kernel.org netfilter=
-devel@vger.kernel.org pabeni@redhat.com pablo@netfilter.org willemb@google=
.com]
>
> If the report looks fine to you, reply with:
> #syz upstream
>
> If the report is a false positive, reply with
> #syz invalid
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/6b16d6a1.8e7d6985.3a952.0170.GAE%40google.com.
