Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268563;
	b=o1Brg1tkU2DUllVdVyvglipDCeHfp/EufKH6N+22xp3GJBOVByfYqUqylcjv1i1DMlpq
	 UoLNdOQAgxRZXgHV2rewOejFAogq8wu3451k1JENvuW55xa3MvkppXh9mWGf4l1qdTeI2
	 bmLw2PSNKcN9iBoqM7/Z8zlgxzRXxzylBBdqL18oggsv7Tyq9G0QQfVcA8WM7MQYI0m7P
	 OL91WjXdp2/bhtyQCFXiifr4NqU8pLqPPJTnYo1zcwQ/iT4L4BdhqPBkNUdBxzjcsdXu9
	 uN7Ol3DY/LtneAnihBMdYLmNcukb/75tBlhPExvoq+tglzEYq64hzeu/DNBlvC6itWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268563;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=x93/BK38L4sFie/Leesz0+gf8nbX1hxofQDDf1IxtQE=;
	b=O+6AKJlv5HpxB4RrxQUuI/+myBa7UwVyES9nqcwf8RH71cq7ghIqSUDPVZOlLbkGf6sV
	 Ft0BEK5MhhPaSgw8Q3uZ1fdbzp4lA/F+5j4JI+b03uMPAwMZWPZ013nawpOIw2W0KH/Hw
	 YI6b24o4VrC6P/NGFnLGrJSclf0rbH7ofDxlUiGqDeOHcwUVbNZcRrfrQ24x02DCmDExF
	 71gELzoakd+ZM0AeGcsDWkjsEBa4d7m2IcqQXusTMXT/0pouAQOreaX7plkUTE68ckDEV
	 Lx50w62/aVy12ppww43ohm+0H3WRCmpXixrAPrOU0kxfaMKZY5197xUgBMwv7Vd8p/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B805A606A322
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 03:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B805A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8634b4bb1f7so6662086a34.0
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 19:29:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268562; x=1796873362;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x93/BK38L4sFie/Leesz0+gf8nbX1hxofQDDf1IxtQE=;
        b=J+3cCLlbH7d7uEeOnnr6hZtvK9LOkb7o/PDY7fIgC2TEKIZ5pQyE2fk9QvQegA92Jp
         xME0FeVsKDG2hyffDuszGRbgdQEKL2fcqEJg3VxUIj5o8WSkjCdjIUsJEjhIH268rdBz
         8kSxeanFwg4f0I65loI5nIygzYZwg3w4oZ+RbhmfZb/bVGCk5Ci4Y8Kvb6i8DplfQjJV
         qK8rSphmWaCXat8oojkLXgRfKnKw8iGjzuxut8L04zKCk1A5omLn7OpPWS5Vd1/gu/d+
         B1A6Ps9aEVFz2/VW+T6EqDYiJe0n3HVWi3y7CfGD3lr1yWHOe2MhgWhqhQM9AT21c6zP
         Ykaw==
X-Gm-Message-State: APuU4Z/2j6ox2zXpKcPaM6Roi5Ubtubl8a5bPE1dedc/2YGWFQfM+3YV
	YQODaY+ZHOJvOvoGQwY2IaxKHbOTO5paDoE85Jaic7GyJDi79PQJee6tPIemdgzaIU/4ZKVoI4/
	vNpJUgwaCi5fsZPtSN3GJw1Hre/mdeuEs4o6V5h+/3HX8MuoVakukiJr6aEA=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:61a:b0:71b:7bd3:8a77 with SMTP id
 006d021491bc7-71b7bd39bc9mr22832057eaf.6.1796268561464; Wed, 02 Dec 2026
 19:29:21 -0800 (PST)
Date: Wed, 02 Dec 2026 19:29:21 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b10e211.8744ccba.1c9cf9.00a5.GAE@google.com>
Subject: [moderation/CI] Re: fs/ntfs3: serialize size changes with mapping->invalidate_lock
From: syzbot ci <syzbot+ci23e64e319388c37b@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] fs/ntfs3: serialize size changes with mapping->invalidate_lock
https://lore.kernel.org/all/20261126-fix-krn-ntfs3-inline-read-v1-1-30d32e60a4f5@windriver.com
* [PATCH] fs/ntfs3: serialize size changes with mapping->invalidate_lock

and found the following issue:
WARNING in pagecache_isize_extended

Full report is available here:
https://ci.syzbot.org/series/c16040ba-3e2a-4031-91a3-340e5cd61789

***

WARNING in pagecache_isize_extended

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/fe45e83c-56f0-4dc1-8f7a-8ff7cc57d73a/config
syz repro: https://ci.syzbot.org/findings/ca80e5b5-60f4-449e-97dc-a1df732fb72e/syz_repro

ntfs3(loop0): Failed to load $Extend (-22).
ntfs3(loop0): Failed to initialize $Extend.
------------[ cut here ]------------
to > inode->i_size
WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x42f/0x500 mm/truncate.c:902, CPU#1: syz.0.17/5880
Modules linked in:
CPU: 1 UID: 0 PID: 5880 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:pagecache_isize_extended+0x42f/0x500 mm/truncate.c:902
Code: 5d 41 5e 41 5f 5d e9 20 77 fe ff e8 cb 15 b3 ff 48 83 c4 18 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 b2 15 b3 ff 90 <0f> 0b 90 e9 64 fc ff ff 44 89 e1 80 e1 07 38 c1 0f 8c ff fb ff ff
RSP: 0018:ffffc9000375fad0 EFLAGS: 00010293
RAX: ffffffff82161b7e RBX: 000000000003f000 RCX: ffff8881605e5a00
RDX: 0000000000000000 RSI: 000000000007e000 RDI: 000000000008fff5
RBP: dffffc0000000000 R08: ffffc9000375fa67 R09: 1ffff920006ebf4c
R10: dffffc0000000000 R11: fffff520006ebf4d R12: 000000000000000c
R13: 000000000007e000 R14: 000000000008fff5 R15: ffff8881b8bab3c0
FS:  00007fd5818c86c0(0000) GS:ffff8882a77fc000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2de63fff CR3: 000000010d756000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 ntfs_setattr+0x357/0x660 fs/ntfs3/file.c:745
 notify_change+0xbba/0xea0 fs/attr.c:556
 do_truncate+0x1c2/0x250 fs/open.c:68
 vfs_truncate+0x4b7/0x540 fs/open.c:118
 ksys_truncate+0xf3/0x1c0 fs/open.c:142
 __do_sys_truncate fs/open.c:154 [inline]
 __se_sys_truncate fs/open.c:152 [inline]
 __x64_sys_truncate+0x5b/0x70 fs/open.c:152
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd5809a9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fd5818c8028 EFLAGS: 00000246 ORIG_RAX: 000000000000004c
RAX: ffffffffffffffda RBX: 00007fd580c35fa0 RCX: 00007fd5809a9b59
RDX: 0000000000000000 RSI: 000000000008fff5 RDI: 0000200000022400
RBP: 00007fd580a3a18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fd580c36038 R14: 00007fd580c35fa0 R15: 00007fffd021e188
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[almaz.alexandrovich@paragon-software.com devnull@kernel.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org mostafa.amin@windriver.com ntfs3@lists.linux.dev stable@vger.kernel.org syzbot@syzkaller.appspotmail.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

