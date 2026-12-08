Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726110;
	b=d0JGoo4317Vuc5UuuCC6GIQdgibsmfSDjM8mlVN/SZ/cswxaUHjkTcQl/SY4/fDQXD86
	 jXrHGGSPBDgWnOjoNuLdrIBIiy9xROWLdSURk6l8biZMzfme1LYzUEvh4RuODbOiLmtcd
	 oBb+g8niHq4MimwuX+KZmWjjf/YB2F4BgCOwr6XTMmoidmKzlJJRw1+GDeH6tKBG028aB
	 oUMSWlsgV6Hg5zaCotnkuTxOYyU4c65MNidZKWAKslzRgKxUyXYFiVWWtGnk6t5V9cBCE
	 dU9p6FNC1lBGWT1LEFVHkHVpJkyfKpDMwEVBLh5uxkPRE7NM315vvBCR3OX10qjcSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726110;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nTYZWJYjeQSiu7Hu5CQlRw6UcFPtgxtJj2bmZiqNTgs=;
	b=UJb+nZ1Nj8dlgdR/+ZI+suv9GrqSiAE7qtBPH4Tvf9+B4ueAc8Rft/D+9+nmxkUV6olP
	 suCLC/97UAB2kwHKFotfrKN+JtcfNhQH4WwlXDag8igcGo5+dtLG28tI4EN2BWjglfqiw
	 vze9LqcmzAAzkHaXI18YuD4RYy+dBceqSnk8xYykOfCDStqUhHziLnKAmx9rl/6+nhzIF
	 aE7uWHzKKNX7AbtODkADMfh2v7laqqMa1/GPnRITlI1uFiaZNVmsRXfkATjPsGJq46orw
	 2NjR7Ow79ztlUnejwr981lrlOwSkHou7FuwppWQxgFbmT2Ijpcc91p6uwu/hZAn8tFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59988606A333
	for <syzbot@lists.linux.dev>; Tue,  8 Dec 2026 10:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59988606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-448d51840c4so2524406fac.1
        for <syzbot@lists.linux.dev>; Tue, 08 Dec 2026 02:35:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726109; x=1797330909;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTYZWJYjeQSiu7Hu5CQlRw6UcFPtgxtJj2bmZiqNTgs=;
        b=rNDFHonomAg+5UJ5PlShXo0FD5Xns555JDb2hpu1qL2jdP9fbWcA9uTJi78mS4Ei/K
         c7FJeOHCC/fiqoW1RE7E7m4IkSo/oc6Hufa/jmNvJ+S7AkgO/TY1qfCJoFaUbVL3y9HJ
         P7x2Mzy8RB1LlXj04n3wgU8oRf5wOIPWHp8XYOTDLEE2XN+lkYQIX3ZNzO9YEKocXNQ7
         S0dadVZp/Q/mQTHVpWE0K3kN+RxYxyZXIaVSkBJjezxZOOmKYmLolxOy5vNjG/9ONR/x
         +O4xjVDrVB79VJoeZU6ezjlCIWgt+pkl07LBZZ/TCCEyDokGQ3rXKwhNU3uHfWETfkEz
         ikvQ==
X-Gm-Message-State: APuU4Z+KKDdeYIhmU8qluy+UqQ2M4Z/3oRpjYcq1bfqt1K/RyL8PImaW
	87JLl8RFyB1hl9fq60P9s2DihVjPaodQ3+h+xEFKEhgXYbnxJXHO5qvplDkZQ5yeEfFZTzv0ObT
	yNoKRbTSSwSrvu/beiSTjEApP6lwcZbLAoB2Vwnr703ezh7DpsSs+VZCXkOY=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:bd1:b0:567:cbf5:bb96 with SMTP id
 5614622812f47-57f207be077mr10842146b6e.44.1796726109047; Tue, 08 Dec 2026
 02:35:09 -0800 (PST)
Date: Tue, 08 Dec 2026 02:35:09 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17dd5d.fe9f304b.d2479.0220.GAE@google.com>
Subject: [moderation/CI] Re: loop: retry short writes
From: syzbot ci <syzbot+ci46c0d0336a255a4e@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v3] loop: retry short writes
https://lore.kernel.org/all/20261201204920.2835539-1-ville@vmb-tech.com
* [PATCH v3] loop: retry short writes

and found the following issue:
WARNING in lo_complete_rq

Full report is available here:
https://ci.syzbot.org/series/1a1857f9-8b9e-456f-81c9-74349d0cb105

***

WARNING in lo_complete_rq

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      e85a061b9d58c0d3b4d00d15362e07882475d19d
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/860e42ea-6464-489c-aae1-1e76b01148e9/config
syz repro: https://ci.syzbot.org/findings/7270bfb5-8a5b-465d-aa34-06fefb182ae1/syz_repro

------------[ cut here ]------------
!IS_ALIGNED(cmd->ret, SECTOR_SIZE)
WARNING: drivers/block/loop.c:297 at lo_handle_short_io drivers/block/loop.c:297 [inline], CPU#1: ksoftirqd/1/24
WARNING: drivers/block/loop.c:297 at lo_complete_rq+0x24a/0x2c0 drivers/block/loop.c:328, CPU#1: ksoftirqd/1/24
Modules linked in:
CPU: 1 UID: 0 PID: 24 Comm: ksoftirqd/1 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:lo_handle_short_io drivers/block/loop.c:297 [inline]
RIP: 0010:lo_complete_rq+0x24a/0x2c0 drivers/block/loop.c:328
Code: 85 f6 75 d5 e8 47 e8 76 fb 48 89 df be 0a 00 00 00 e9 a0 fe ff ff e8 35 e8 76 fb 90 0f 0b 90 e9 57 ff ff ff e8 27 e8 76 fb 90 <0f> 0b 90 e9 49 ff ff ff 44 89 e1 80 e1 07 80 c1 03 38 c1 0f 8c 05
RSP: 0018:ffffc900001e7c70 EFLAGS: 00010246
RAX: ffffffff86523909 RBX: ffff888109279000 RCX: ffff888160475a00
RDX: 8000000000000100 RSI: 0000000000000100 RDI: 0000000000000000
RBP: ffff888109279128 R08: 0000000000000100 R09: 1ffff110478c6e84
R10: dffffc0000000000 R11: ffffffff865236c0 R12: 0000000000001000
R13: 0000000000000002 R14: 1ffff1102124f225 R15: 1ffff1102124f203
FS:  0000000000000000(0000) GS:ffff8882a780a000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000561ca6ab8950 CR3: 000000017326c000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 blk_complete_reqs block/blk-mq.c:1242 [inline]
 blk_done_softirq+0x10a/0x160 block/blk-mq.c:1247
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133
 smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[axboe@kernel.dk bvanassche@acm.org christian@brauner.io hch@infradead.org linux-block@vger.kernel.org ville@vmb-tech.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

