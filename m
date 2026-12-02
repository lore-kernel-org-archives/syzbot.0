Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207041;
	b=qEToO+FanXFfckjE2D+3qODJvbCU2fglxZb7xzSncGXn9Jz79F14jzAomuaOJWdMQnlU
	 /gm/ezZ0cJK/lWjeWw23A0P6okH2JbEcQZqiJ1x0RkTBPw2Z06zr1sHI3J80eRVmSVnTe
	 lDzME8BGq7eEpx+BxpsRSLj+7j060Qwgro9Mk/XUkF4qQjDWLaCwBosNclj7cPHN8hEFg
	 YCwnqQFiLVFPLAUb7ywslYu6oKLD5Yl2jA9thuZ/LG+32K3YxkaMXh2/sTsuQJHAU7GMI
	 wZZSOkMMEgh2vMNHdSMjYO2A88g9+GP9QsodK3qZtSEvdX/o34g8WwJnG4xva/bAhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207041;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tEA+eW3gVSLQ36iUZtqzlfT0FNaM/gCwHhR6PkrSegg=;
	b=M68NFaDjHl5vCJB7pvCd1Eqmqh9u2kwNAgmj79mONRykx0/WFCLj1cYUnfduXCZ1oeVG
	 prjA3yhQgQAUzkWnR3lOg4BzOjG/M0dKoCkpNtkzFB83lvD/+KjVnoqHZtaTjTo/DiiU1
	 PY5eJo0/OhSdlpFi/7x1WF+24BFSpXSruRJyVWd+7MuvmvPA1gtJbw350Z1B4pHcW954N
	 zQN9pLi7LDilwhQOU1LlIS/m/2VmIyVmDEqplK1c2reW+8InFULEgs09vvC7lNgHdYM6t
	 96+C611JCO4NVc7fe8a2edxFpf4dRq/rgHG0Q3MCKOIa1MQte1/BU7DoMTSbOseziOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74639606A323
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74639606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab4f652f9bso8446647b6e.0
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 02:24:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207040; x=1796811840;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tEA+eW3gVSLQ36iUZtqzlfT0FNaM/gCwHhR6PkrSegg=;
        b=RNc8YLOBLi2KJyFvGRpe7p91CwfRedzspPQGPAzVal1ogjCJ5dgVa5QaKK0/CGMhfA
         wbAqjnL22V1+4O68+EjotOp8kltON9joZ5Ce5PtAt9/1S8BKuveOHyHqiaSb/erBCMf/
         ar1ywWYJicrE8Q2JAeghDJj/1n0BMloedvquydegW0ZtS6jQzQmoFpa1wpSG0FMkkUo1
         22ilQZAhf1uwrM9cmS5KDIQnvl0dx6LEFRRyc6AfjxeqHB74m6iyFj1rGDwo8ti5PMBW
         IVRHtxv1sg3b43zdh1VBZjZN5Fq5GNcQbq+tr9BZW0vBW/nqFkCywJiGc5LTSJTZtBcK
         eueQ==
X-Gm-Message-State: APuU4Z9C4mdg7QGAb2yKS1qio369WTIPUZlgX+lkjLZ3tmniDi5mDBVO
	QVkwb3RKC75Doj479uG9Ib9y9/JAqXmiKX5RjN1nSKEtNYv8hfdsGamioYb14k1VdzKAGrayxk4
	1f9G8gAQjmtt1uW7vYGjhBc1m02dzw1KFXa5mgzrIcc/oVgEhvCPdVkH5+Hk=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c211:b0:573:6ee8:23b0 with SMTP id
 5614622812f47-57a0ac32adbmr38884820b6e.34.1796207040577; Wed, 02 Dec 2026
 02:24:00 -0800 (PST)
Date: Wed, 02 Dec 2026 02:24:00 -0800
In-Reply-To: <20261126015731.3254689-1-zhanxusheng1024@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0ff1c0.8744ccba.1c9cf9.004e.GAE@google.com>
Subject: [syzbot ci] Re: ntfs: trim the sizes after a short write
From: syzbot ci <syzbot+ci479ec1d02aa4b42b@syzkaller.appspotmail.com>
To: ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v11] ntfs: trim the sizes after a short write
https://lore.kernel.org/all/20261126015731.3254689-1-zhanxusheng1024@gmail.com
* [PATCH v11] ntfs: trim the sizes after a short write

and found the following issue:
WARNING in iomap_iter

Full report is available here:
https://ci.syzbot.org/series/9c5fb049-3646-4d3b-8f57-43553c5c1bb0

***

WARNING in iomap_iter

tree:      torvalds
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux
base:      19cc08c1a6a650f8e54c0461ff198be6448f425d
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c617b8a1-6f04-404b-85b6-53eb0e161813/config
syz repro: https://ci.syzbot.org/findings/5863f4a6-1cfa-469e-8697-d53ff6fdaaa3/syz_repro

------------[ cut here ]------------
iter->iomap.offset + iter->iomap.length <= iter->pos
WARNING: fs/iomap/iter.c:39 at iomap_iter_done fs/iomap/iter.c:39 [inline], CPU#1: syz.1.18/5890
WARNING: fs/iomap/iter.c:39 at iomap_iter+0x541/0xa80 fs/iomap/iter.c:125, CPU#1: syz.1.18/5890
Modules linked in:
CPU: 1 UID: 0 PID: 5890 Comm: syz.1.18 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:iomap_iter_done fs/iomap/iter.c:39 [inline]
RIP: 0010:iomap_iter+0x541/0xa80 fs/iomap/iter.c:125
Code: 0f 0b 90 e9 3b fb ff ff e8 1c 2c 4f ff 90 0f 0b 90 e9 30 fc ff ff e8 0e 2c 4f ff 90 0f 0b 90 e9 61 fc ff ff e8 00 2c 4f ff 90 <0f> 0b 90 e9 c9 fc ff ff e8 f2 2b 4f ff 90 0f 0b 90 e9 fb fc ff ff
RSP: 0018:ffffc90003e7efd8 EFLAGS: 00010293
RAX: ffffffff827a33b0 RBX: ffffc90003e7f0c8 RCX: ffff88816a550000
RDX: 0000000000000000 RSI: 0000000000390000 RDI: 000000000013e000
RBP: 000000000013e000 R08: ffff8881a84e908f R09: 1ffff1103509d211
R10: dffffc0000000000 R11: ffffed103509d212 R12: 1ffff920007cfe1f
R13: 1ffff920007cfe19 R14: ffffc90003e7f0c0 R15: 0000000000390000
FS:  00007f8c116016c0(0000) GS:ffff8882a77ed000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f5d4f7c8440 CR3: 0000000110226000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 iomap_readahead+0x3e9/0xf20 fs/iomap/buffered-io.c:751
 ntfs_readahead+0x202/0x270 fs/ntfs/aops.c:251
 read_pages+0x193/0x5a0 mm/readahead.c:174
 page_cache_ra_unbounded+0x754/0x9d0 mm/readahead.c:315
 do_page_cache_ra mm/readahead.c:348 [inline]
 page_cache_ra_order+0xb47/0xee0 mm/readahead.c:558
 do_async_mmap_readahead mm/filemap.c:3507 [inline]
 filemap_fault+0x606/0x12c0 mm/filemap.c:3606
 __do_fault+0x138/0x2a0 mm/memory.c:5693
 do_cow_fault mm/memory.c:6174 [inline]
 do_fault mm/memory.c:6280 [inline]
 do_pte_missing+0xfc9/0x3570 mm/memory.c:4800
 handle_pte_fault mm/memory.c:6697 [inline]
 __handle_mm_fault mm/memory.c:6849 [inline]
 handle_mm_fault+0x1807/0x2f80 mm/memory.c:7016
 faultin_page mm/gup.c:1140 [inline]
 __get_user_pages+0x102b/0x1e90 mm/gup.c:1442
 populate_vma_page_range+0x311/0x3f0 mm/gup.c:1878
 __mm_populate+0x25f/0x390 mm/gup.c:1981
 mm_populate include/linux/mm.h:4513 [inline]
 vm_mmap_pgoff+0x36e/0x520 mm/util.c:586
 ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f8c107a9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f8c11601028 EFLAGS: 00000246 ORIG_RAX: 0000000000000009
RAX: ffffffffffffffda RBX: 00007f8c10a35fa0 RCX: 00007f8c107a9b59
RDX: 000000000000000b RSI: 0000000000b36000 RDI: 0000200000000000
RBP: 00007f8c1083a18b R08: 0000000000000005 R09: 0000000000000000
R10: 0000000000022852 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f8c10a36038 R14: 00007f8c10a35fa0 R15: 00007ffd0fb14638
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
