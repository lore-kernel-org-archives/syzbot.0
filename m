Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658850;
	b=V3hIiEnGJPCXnPcS5b7BNaIWcmh7jXvm16P2WK/M/AnMZqwUMeN2ecS7wKQIUsrN2Hm9
	 7Fh5rnOgowhYHg3WGr36WrtmbDcviRN/HUnmhTd+UBqBxkhOsWVUYZ6zyMMpIVYBZpedE
	 J6JqIhYNEb1L9NFScd2QAz1n0Rsrk8dQlgwzckwPOtYTTlekmipFTDfE+LTsufcfv2fdo
	 HQHuBsI52X7iLqdVXF/OmA9vC47OFuGop3V4RsYdFuTXdqU3VkP5wfBGr8dtpgEUjWAYX
	 Ct2C4leUgag5UpOTG2SwfriXAVHqJcRiGhUVY2pr8pdDgPUXFGjSAYuwfEcr24yVZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658850;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=X2tV1Wy+mP3oSfC8gzeJ/58+nD8DYrRr9C6PvPXQu2g=;
	b=DWL0ZjI2qFBDaFB3doNtQ8fhHMmM42vRUbIDCz767bSP3QW30IyHqCbw/LLix9Gxp3PD
	 0McBXUqNvhAx8uhD6q0c4GhSev1skFJhgjbroinaWGrtcStpVV/cNBhRtzjyjrhO+PEpF
	 npmks1mYVYiL5PS8X3BbB/nM0H9r6+u9gOHL0cheWMAnWuAs78gLmeWfJkDmJLzRu0c6y
	 7f4Qu8MBs2lTZnSu3FxyPMQD40UP3kzCgzFxFHWlldL7UIXLfhTcgf/od6W6hIUzWGZzP
	 E5PL8JgVL1hVVJhCnPb2jGhOhjMVevShluo9UXq3UcOQcrBIbS6HmpEyaZIzbjLM76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088BB606A31F
	for <syzbot@lists.linux.dev>; Mon,  7 Dec 2026 15:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-574f8578e48so3249303b6e.2
        for <syzbot@lists.linux.dev>; Mon, 07 Dec 2026 07:54:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658849; x=1797263649;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X2tV1Wy+mP3oSfC8gzeJ/58+nD8DYrRr9C6PvPXQu2g=;
        b=yz+ifTFwei8A1gdIXLXJyG0jbV3tIGexNJvSw4tIGCXdxuynvzHf8H/eDBcGH36bN3
         qqt6Kk6pWwBMz/w6WJpuFDBXLfYByh+W9SmoUd/XFKuIglpS0ROlKC9z2+f47s6eOr4Z
         1pI4qUW/lg23ahEdBsHXvunlUSwUtDhR8vH71R4lMRINbOcgj+R/FP1nRHXdLop1eWyo
         LKS9oSv47wGiHC1AguVbsvBFP0MKgihppE2yrlDDSRAZfri2pwBvF8wfG3FBmYRwxFHh
         9/+D9yCTnC5VSYeq+o1T1jhQRJ4VVUMCkzlP/+isaEutZ/lrqwKB0kIar0jyC2kXnvb4
         84ng==
X-Gm-Message-State: APuU4Z8riEk0S3tOZHLkfG1DDp0Pm/QwXIyFRJ5gzFK1XrMc/rTG91lN
	w/eCt/bZRO5HrurbsCKZoOP8xeQ07WHC3MhvCq+DLr5DKit+pcNjhh39d7xUR3XYM+LJjHJkZvn
	ItVvIG2OjFz3/66wkkGMRLDm2edJRhg9BxGdnhDiU7FZCq88W9uMPFdxYWfw=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1301:b0:56c:c450:7a6f with SMTP id
 5614622812f47-57f20752055mr10575795b6e.21.1796658849144; Mon, 07 Dec 2026
 07:54:09 -0800 (PST)
Date: Mon, 07 Dec 2026 07:54:09 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16d6a1.8e7d6985.3a952.0170.GAE@google.com>
Subject: [moderation/CI] Re: netfilter: conntrack: serialize helper extension allocation
From: syzbot ci <syzbot+ci4cee0af2ad2c79a5@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] netfilter: conntrack: serialize helper extension allocation
https://lore.kernel.org/all/20261201085814.82573-1-alex000young@gmail.com
* [PATCH net] netfilter: conntrack: serialize helper extension allocation

and found the following issue:
INFO: trying to register non-static key in nf_ct_helper_ext_add

Full report is available here:
https://ci.syzbot.org/series/6761df87-b76d-4b3c-80ff-3b3a54bb4242

***

INFO: trying to register non-static key in nf_ct_helper_ext_add

tree:      net
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netdev/net.git
base:      229a3df3965f65d673a40b89433518812091eee5
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/ac38eb7b-80da-4211-9d9f-aff64c934cfe/config
syz repro: https://ci.syzbot.org/findings/10737bbe-8ad3-46bd-b701-be3b82948430/syz_repro

INFO: trying to register non-static key.
The code is fine but needs lockdep annotation, or maybe
you didn't initialize this object before use?
turning off the locking correctness validator.
CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
 register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
 __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5162
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
 _raw_spin_lock_bh+0x36/0x50 kernel/locking/spinlock.c:205
 spin_lock_bh include/linux/spinlock.h:353 [inline]
 nf_ct_helper_ext_add+0x23/0xb0 net/netfilter/nf_conntrack_helper.c:187
 xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
 xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
 xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
 xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
 xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
 check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
 find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
 translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
 do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
 do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
 nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
 do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
 __sys_setsockopt net/socket.c:2424 [inline]
 __do_sys_setsockopt net/socket.c:2430 [inline]
 __se_sys_setsockopt net/socket.c:2427 [inline]
 __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f0941da9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
 </TASK>
BUG: sleeping function called from invalid context at ./include/linux/sched/mm.h:322
in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 5897, name: syz.0.17
preempt_count: 201, expected: 0
RCU nest depth: 0, expected: 0
INFO: lockdep is turned off.
Preemption disabled at:
[<0000000000000000>] 0x0
CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 __might_resched+0x36a/0x4c0 kernel/sched/core.c:9250
 might_alloc include/linux/sched/mm.h:322 [inline]
 slab_pre_alloc_hook mm/slub.c:4673 [inline]
 slab_alloc_node mm/slub.c:5011 [inline]
 __do_kmalloc_node mm/slub.c:5530 [inline]
 __kmalloc_node_track_caller_noprof+0xec/0x720 mm/slub.c:5662
 __do_krealloc mm/slub.c:7075 [inline]
 krealloc_node_align_noprof+0x19a/0x390 mm/slub.c:7096
 nf_ct_ext_add+0x1f3/0x4a0 net/netfilter/nf_conntrack_extend.c:126
 nf_ct_helper_ext_add+0x2f/0xb0 net/netfilter/nf_conntrack_helper.c:188
 xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
 xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
 xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
 xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
 xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
 check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
 find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
 translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
 do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
 do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
 nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
 do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
 __sys_setsockopt net/socket.c:2424 [inline]
 __do_sys_setsockopt net/socket.c:2430 [inline]
 __se_sys_setsockopt net/socket.c:2427 [inline]
 __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f0941da9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
 </TASK>
ip_tables: iptables: counters copy to user failed while replacing table


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[alex000young@gmail.com coreteam@netfilter.org davem@davemloft.net edumazet@kernel.org fw@strlen.de kuba@kernel.org netdev@vger.kernel.org netfilter-devel@vger.kernel.org pabeni@redhat.com pablo@netfilter.org willemb@google.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

