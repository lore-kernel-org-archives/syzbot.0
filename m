Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987213;
	b=aAi9FdyUAw0ONScA8hnEdaLy3vXm9oaGoHKYyoapgh1DJ5trBbuo07KcqgBuXe82m/JI
	 aiYOhExHourNL/upmqTWddzlrrMTkXymWjq6b43TNwuKzVAEvZLO4d9/YLjbi1TEUORJq
	 /S7SShyY7k5VVMBj2yv2IPjJJgfqIN/ftTl6kOm/uHEpgkA2Sa/r6AwzLQvAvMTQc7JS2
	 UQLxNThTKmrQ1QMJkkGek8zjYmE+GDftYnXQV0jdf3R7k7VgE6+7KaoWiqVomNztxloks
	 skGCSWIAyWGWT/SJWrjA1mHNvQQ8+jxldG+14E3BIc8MHPDrZrUsVJcgjV9ho7vvMlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dk78Awy1zpQEfLAMyqNTpbQ6LOG9L0NuL+lLKnZbZWU=;
	b=0SMehu+pLyymYQ94TRY80QDd28vWgezLSTYgLh9Ctt6f1pQAZSf8AknjQn+gZjotK4ri
	 ZhGaJEV+VTN86CmCe8hNS6NfbcCRmJeZv3GuMwYLFDJkZH7+ee42UqrnP48KCBdLjcvJw
	 lQbkXwzoWOhORJ3Rv5p+WjfPPqNbjHawBjxqFjvhKrDVGXgkovYVJ04KTkBZsWS0gC/7Z
	 uaubVjd0OlomcpVGgfkg/atCHq2rjLeudDDhW78uvaxbpS5/E4Cm/SRAy6U0bGmp5kI5U
	 3PM3B6G4y0dD7HGUdj6UJxG5+2kp3iEvvCHz0nCyA9S1MfCf6gSSUZMrf03kivCGpaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B+DjPB96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DBE606A31A
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 00:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B+DjPB96
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-731aea7597eso1252035eaf.1
        for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 16:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797987211; cv=none;
        d=google.com; s=arc-20260327;
        b=ZPK7qmEr32adP1d3dGPk0zohd/PLrE2W+9uGHitlAOATHhwnnI5Xfe2PY+Psz97c4M
         Fh3FFRgUscJWuKnFz7VpmyXl9jXhZe9vuEP0erbGUc+tfM6eG54JI5XmTCU55x6806ko
         rH0cp5WwXghQrA2Gfe8KFgz2limDI3dAdog8bNQ3wwEW+tCJKGFSq9Ef9TuB2flPjx9l
         8Aeq8CQxLK5GZYlNKG9B6RDLiPt3cICskONuHHcvCO+ZhiIyyzqY8OU1iT3SvN2QSfuZ
         zmttOIT0DlWI0pw2MNXnbw85CG8kdFlBFR4Dhtgsh714CBrvO5LoM5TJBl+NtjgWtKtR
         vnfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dk78Awy1zpQEfLAMyqNTpbQ6LOG9L0NuL+lLKnZbZWU=;
        fh=B47RGbmeFjt1pgF+YVuAqczWC0du1ImU7oRLzdig+bg=;
        b=bonwYKttZXohzPosxDH0O5a7l71IPjKKGWI5t8Sams1wErt9YVT0T6tHgR7Q31eAAb
         iiQcRHTDCZm8N/RBjffKoLycU+PdE9+gUyoTRuylBMpQRPe2+ZHIDEzEKHUdeIe0h/yr
         3TzINlrFPRxQc67PkXQohZnRfa1XSHzXdHSea7G7cl6Dv155Xp0fd/7yt2Gd4j6SBhc/
         GdbWrvJB30CC99XMQU+2nUFUQ57Od4BA1EfGMBiuG+Shv+NT7dCTrdV968yAGrszloni
         zsn7EMKfyDKINzMpYklCsCu64QUiwrn93v5xVQ0hS3yZ+QsYmA1wjif4p+b1WEKVQwLt
         1wsw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797987211; x=1798592011; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dk78Awy1zpQEfLAMyqNTpbQ6LOG9L0NuL+lLKnZbZWU=;
        b=B+DjPB9644oOZLzEp0auul9qKk+32e72btUOZ3bWVUzSHtEYQcYCqEllFDzenfKYcF
         JyPP83cUC3cNtN0d0QEZJwgGJWZVbnUPYma1fUmsRxFPo+mF5q496WvAP5xlR65YKKA4
         mKMeCIFH+LDExZ/dU2mSjzfSWleteylUtYUZv+mFo2fF3xGHzKCYZAKs4v/uLavkQWJo
         8w7+P2MbrPKcb9/jZ7cFBDXOSTJHN6Za7Lzir9hohKK4NGsr440edxq8Zq9PVwnoH6F4
         3GmylsO6+6RUS/FnjTc03SAfOcUhBmkNUs05PoCM5QkYbhQ3V2oOda5KGyzuuzxhLjOF
         KN7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987211; x=1798592011;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dk78Awy1zpQEfLAMyqNTpbQ6LOG9L0NuL+lLKnZbZWU=;
        b=AqAD3CBFbaZNmeVSrqFOlAnKX29lQ8A7JN7bF61wJDK7LigQijvgmqUji+cjsy6g8w
         xUwHOut5xrA++C1wAY2aYj/SbQ2V8tJ7bms3DLHc0+qG0nliptkZHYF7SZvaoLqIqi87
         ypeiojHO7ZtJ0Tqx4VtHTweoTUypgi/qiBUvKXRlEsanNSEL0njSm8aaLS9PBRh4yv2P
         AuDVpeQY/sFtilHpXustzXS4Ey3kbbDKYNDS+vMXaIS0FgylPE/IEYf96MWX9vXo4Mle
         39vKBjnSUUnvM+nYDVqgcpgDXDpNGjMXI8+WpQnKgITlYvDDVwUgxPLqa/WpHHMQ0SM0
         wjfg==
X-Forwarded-Encrypted: i=1; AL+hErHxWqHkYyxxITjckZFhHQ/opxGfjWYN7QPfJzpFjTz4Lo9C5plqm2tFkOaGF5jrTLAiEJHLv6E=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7JPdrprOF177W7T1xdINx8A4ynw+/WL6CeJtayrS4Kj+FomWx
	+lN3lDQs3ttmqZTpD9f8h4j6HZqHTYDMqZSO4RFKy+gEL9cGseQNABYJB7JTtQDaA43CidEMgup
	DUsMZzIufy12JWrPYCEQi+XcMb13M3PVfZgZLT9an
X-Gm-Gg: AZFdTZeVyGlfi+kSYkvtomClGhFpTwpIJJtfEtSusOwbE+pdCpU+3IkiCg1ek0LIy+J
	/j0IpLnYZINnD//hGgSmlpVU1C0C1FtGcoHf80sSsGDVSX9fnVj34zGdyi0b0Ko5RqIdn5mSKrt
	lS7OgcCWZOoyo+C+YWvrUroYQ99C0ohkj7oZtZF1FyNThpYyXIVE0N1qp+D53DXVjlB0+o4PsZL
	TOcRIbYk9z3dSZynr2oKMyCCc7bGaxEQKe5/S/rOfjtqnIAhrS7PdoC4MwYhCuzU0pOc14Xg/4C
	HX1ZEI90x4+9rEv1CKp9/hlX+YqU8hVWqPfvI6ixVJwSttAYZXKpSIaUz10d+dR6neYyglpiiFm
	q3pesxUsad+ypkfuSUn0DzTrvA1XZ9iV+8IcFuICQ3blS6c3f0jz7HvLISMgSNOq75i6AryWfv9
	qqYLrLX9cSp5ZlZBRNKTNOcfDIDzfu0jJb13094gCln87wn9g9b6a9uT92LsOa0EYPQDIZBYaG
X-Received: by 2002:a05:6820:807:b0:71b:cf2c:76a5 with SMTP id
 006d021491bc7-73ac524ad80mr2138079eaf.30.1797987210944; Tue, 22 Dec 2026
 16:53:30 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b2b1202.730ae3bf.1c51ce.002b.GAE@google.com>
In-Reply-To: <6b2b1202.730ae3bf.1c51ce.002b.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 23 Dec 2026 01:53:19 +0100
X-Gm-Features: Aa3M54q6picWciDqipFbpwXpxteMOYkbeCGmIGFNAZQnCct1EUqKbbp7r1KLuvg
Message-ID: <CANp29Y7ESLK-VsCH-JrLfHqPmuPtV8e=PGt2wQ6ut2W_=Dpwjw@mail.gmail.com>
Subject: Re: [moderation/CI] Re: taskstats: complete TGID accounting and a
 lifetime task counter, v18
To: syzbot ci <syzbot+cib92ac720ad7f8c1e@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Wed, Dec 23, 2026 at 1:12=E2=80=AFAM syzbot ci
<syzbot+cib92ac720ad7f8c1e@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v2] taskstats: complete TGID accounting and a lifetime task counter, v18
> https://lore.kernel.org/all/20261215112109.2101048-1-bradley.morgan@linux=
.dev
> * [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter, version 1=
8
> * [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID accounting
> * [RFC PATCH v2 3/3] selftests/acct: cover TGID v18 fields in the retenti=
on test
>
> and found the following issue:
> BUG: sleeping function called from invalid context in mmput
>
> Full report is available here:
> https://ci.syzbot.org/series/243246ab-a2b7-463c-9e7c-bdaa8247f0f6
>
> ***
>
> BUG: sleeping function called from invalid context in mmput
>
> tree:      mm-new
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/=
mm.git
> base:      14b95caa99603d7d1c5554485075c7363a5d50f8
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/c2bdc63f-8ddc-41b7-a35e-6c9380488=
e37/config
> syz repro: https://ci.syzbot.org/findings/f8bf14da-3f54-41d1-bee0-54d2e80=
cf803/syz_repro
>
> netlink: 'syz.0.17': attribute type 2 has an invalid length.
> netlink: 12 bytes leftover after parsing attributes in process `syz.0.17'=
.
> BUG: sleeping function called from invalid context at kernel/fork.c:1196
> in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 5882, name: syz.0.=
17
> preempt_count: 0, expected: 0
> RCU nest depth: 1, expected: 0
> locks held by syz.0.17/5882: 3, on CPU#0:
>  #0: ffffffff916fddc8 (cb_lock){++++}-{4:4}, at: genl_rcv+0x19/0x40 net/n=
etlink/genetlink.c:1219
>  #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_lock net/netlink=
/genetlink.c:35 [inline]
>  #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_op_lock net/netl=
ink/genetlink.c:60 [inline]
>  #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_rcv_msg+0x10b/0x=
7a0 net/netlink/genetlink.c:1210
>  #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire i=
nclude/linux/rcupdate.h:309 [inline]
>  #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock incl=
ude/linux/rcupdate.h:849 [inline]
>  #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: fill_stats_for_tgi=
d+0xab/0x810 kernel/taskstats.c:323
> CPU: 0 UID: 0 PID: 5882 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  __might_resched+0x36a/0x4c0 kernel/sched/core.c:9241
>  mmput+0x1f/0x70 kernel/fork.c:1196
>  sample_tgid_mm+0x1d4/0x350 kernel/taskstats.c:283
>  fill_stats_for_tgid+0x4af/0x810 kernel/taskstats.c:348
>  cmd_attr_pid_tgid kernel/taskstats.c:587 [inline]
>  taskstats_user_cmd+0x36b/0x5f0 kernel/taskstats.c:610
>  genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
>  genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
>  genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
>  netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
>  genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
>  netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
>  netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
>  netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
>  sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
>  __sock_sendmsg net/socket.c:818 [inline]
>  ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
>  ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
>  __sys_sendmsg net/socket.c:2802 [inline]
>  __do_sys_sendmsg net/socket.c:2807 [inline]
>  __se_sys_sendmsg net/socket.c:2805 [inline]
>  __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fafe53a9c99
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fafe6340028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
> RAX: ffffffffffffffda RBX: 00007fafe5635fa0 RCX: 00007fafe53a9c99
> RDX: 0000000000000000 RSI: 0000200000000280 RDI: 0000000000000003
> RBP: 00007fafe543b203 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fafe5636038 R14: 00007fafe5635fa0 R15: 00007ffc9ab42128
>  </TASK>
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
> [akpm@linux-foundation.org balbirs@nvidia.com bradley.morgan@linux.dev bs=
ingharora@gmail.com cyyzero16@gmail.com linux-kernel@vger.kernel.org linux-=
kselftest@vger.kernel.org linux-mm@kvack.org oleg@redhat.com shuah@kernel.o=
rg thomas.orgis@uni-hamburg.de]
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
-upstream-moderation/6b2b1202.730ae3bf.1c51ce.002b.GAE%40google.com.
