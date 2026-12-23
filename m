Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987354;
	b=QDs5aR4uOWdT5BRfqTcaE1F6eHzTp1/jacR9/Mbz3HNEpq6fFaB7t+N0nOv2ChHTO5+W
	 DGg93i7w1a9qOLj38YEEEGH0yELMPY/ejQCaAAQJdMLajKK3PHEJH6/XRGumK5TWaa/O/
	 BEOrB1tiDauJNocZEmByXQP935EPMhETdrZBH2VFhU2ip25FaX9oyB+ob1pM80IkvSs+M
	 n9Fgx+BAmfjpLDsMf3Fl+esZq4uNtWZLLaHJgIM4ps2bQ/72xYWqn5Pmd03YyeynJs59Q
	 OAh3et6JJpVm7Tzm3IOnT7C9ke1gLr3v0q4cUOWXEXLqVVGGJGDcRrehkDdVIAGElvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987354;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=e5fOfD3fouXvm+xH4WXi/I4YMseCskvv0/2D57paMWE=;
	b=WLbSjenm6y8QQ5NN+4GetxV2fu/XNZP9RUeOJ+lDTF/RbIc56hHaFXXKJcRlzI1HkAGy
	 KOXIz37eEL+2pSbMOwa700fWkwEgBOgA1o9x2a4wmINt2DMqbu16hUlA+ao+Ab+FCUNtv
	 N+UfCdlvW0cg+umhsW3U3FYF8RZHpWsARqKa5rJJaXmts0sPt9GEaPmLQHAqeRJemgeAA
	 Kmj1Mz4ZEFmj/fVQfL4AqbUT7nAMjMF2cNSzN8zE5lJxTh/RgALlqax8XGPa1Z+NiDU7+
	 sD9J/vn7QIvtKw9IPXYgVspalvOVBIFbFe8gwpFt5+llnZy2+7aQwUSYTh5lic/6Qrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D98C606A334
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 00:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D98C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5824dae3648so1649467b6e.0
        for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 16:55:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987353; x=1798592153;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e5fOfD3fouXvm+xH4WXi/I4YMseCskvv0/2D57paMWE=;
        b=Ew7y5mRNE1/4DNam37cW1YLi8T1pG+AEt7SHLizb7QJEseLC0lNsQ5rUSq5P4U16yw
         Z+cLhTRk9x6S45zAAAQ9Ef1O5oELmjmigBiADzFAXHt15zN53tDazCT8naNZizIUF5PL
         2Fnq1pjlCVz1qqDSwpuu/0BVOg5FgQwqNdXEFLpmDh2JXkOq8tsW0/WoOSGMeIqgOEAo
         FXZzTrosaucXM54FyesZNzeQa/EQhupJEkZEOIHVHDn9qfSKJrje8Nio5eRSZqKVR1Em
         Os8aok5R0oBmMBcu635qt28VGQtN2N5GxWuoVgdTvGdqZLtm9hEBNrwzmJVW5MR/XjZA
         wyGA==
X-Gm-Message-State: AB4q+uGKPbJuhwAOxHEZFlh3gEknHW2z+qk6R5yQHo9vN5wDbPvdrCw+
	FwWWsdd8hDQzA5gtrcO9BVqVszgCtA5v9t3WFUj/RVHX5MWaO6IJEZzLGEop19bpc+r/SoGr0y1
	xGGY9+4OOSkhKF/pecgFfMlBTQSuOnq5wAdGzARKYEvI+rVFlk+RU2PC32aY=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b0d:b0:4af:aaca:7be3 with SMTP id
 5614622812f47-5892cb85d9fmr3449932b6e.12.1797987353373; Tue, 22 Dec 2026
 16:55:53 -0800 (PST)
Date: Tue, 22 Dec 2026 16:55:53 -0800
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2b1c19.730ae3bf.1c51ce.002c.GAE@google.com>
Subject: [syzbot ci] Re: taskstats: complete TGID accounting and a lifetime
 task counter, v18
From: syzbot ci <syzbot+ciaaaf0b0df6df3cca@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, balbirs@nvidia.com, bradley.morgan@linux.dev, 
	bsingharora@gmail.com, cyyzero16@gmail.com, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, oleg@redhat.com, 
	shuah@kernel.org, thomas.orgis@uni-hamburg.de
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] taskstats: complete TGID accounting and a lifetime task counter, v18
https://lore.kernel.org/all/20261215112109.2101048-1-bradley.morgan@linux.dev
* [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter, version 18
* [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID accounting
* [RFC PATCH v2 3/3] selftests/acct: cover TGID v18 fields in the retention test

and found the following issue:
BUG: sleeping function called from invalid context in mmput

Full report is available here:
https://ci.syzbot.org/series/243246ab-a2b7-463c-9e7c-bdaa8247f0f6

***

BUG: sleeping function called from invalid context in mmput

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      14b95caa99603d7d1c5554485075c7363a5d50f8
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c2bdc63f-8ddc-41b7-a35e-6c9380488e37/config
syz repro: https://ci.syzbot.org/findings/f8bf14da-3f54-41d1-bee0-54d2e80cf803/syz_repro

netlink: 'syz.0.17': attribute type 2 has an invalid length.
netlink: 12 bytes leftover after parsing attributes in process `syz.0.17'.
BUG: sleeping function called from invalid context at kernel/fork.c:1196
in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 5882, name: syz.0.17
preempt_count: 0, expected: 0
RCU nest depth: 1, expected: 0
locks held by syz.0.17/5882: 3, on CPU#0:
 #0: ffffffff916fddc8 (cb_lock){++++}-{4:4}, at: genl_rcv+0x19/0x40 net/netlink/genetlink.c:1219
 #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_lock net/netlink/genetlink.c:35 [inline]
 #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_op_lock net/netlink/genetlink.c:60 [inline]
 #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_rcv_msg+0x10b/0x7a0 net/netlink/genetlink.c:1210
 #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: fill_stats_for_tgid+0xab/0x810 kernel/taskstats.c:323
CPU: 0 UID: 0 PID: 5882 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 __might_resched+0x36a/0x4c0 kernel/sched/core.c:9241
 mmput+0x1f/0x70 kernel/fork.c:1196
 sample_tgid_mm+0x1d4/0x350 kernel/taskstats.c:283
 fill_stats_for_tgid+0x4af/0x810 kernel/taskstats.c:348
 cmd_attr_pid_tgid kernel/taskstats.c:587 [inline]
 taskstats_user_cmd+0x36b/0x5f0 kernel/taskstats.c:610
 genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
 genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
 genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
 __sock_sendmsg net/socket.c:818 [inline]
 ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
 ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
 __sys_sendmsg net/socket.c:2802 [inline]
 __do_sys_sendmsg net/socket.c:2807 [inline]
 __se_sys_sendmsg net/socket.c:2805 [inline]
 __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fafe53a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fafe6340028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 00007fafe5635fa0 RCX: 00007fafe53a9c99
RDX: 0000000000000000 RSI: 0000200000000280 RDI: 0000000000000003
RBP: 00007fafe543b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fafe5636038 R14: 00007fafe5635fa0 R15: 00007ffc9ab42128
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
