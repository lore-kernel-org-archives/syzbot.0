Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582842;
	b=042sOqAQH5/Yek2WDNJd505/qD/mrVe7dNv1QxxpKOrNI3CJeofnRKjla4TPY3I+kriL
	 5K1xwBd35aSQHwQ8huZht/mrfd27i3c+XRTLff066BbLdUiRD1XuAzOY/sp9qW36wfX2d
	 2bAqwAiiGEX2WV2Uwmv1OqAnNvoGvO2tm6bSzC3bzZdnkTeJmdxF1dX/rfqvCXFmQqpqX
	 JvkR0mKB0SR/NbuDCzk+MnG4VuEYA6lDtExNoeXSTKq3N8P0KaHtyBhMJSoiUx/Z1mix2
	 yzRdQ565kmMkSccOZnHSoPQNA0Z1iRgHZ8JsC5odubm4mXis5m6bfOxrSO8kO0bKyaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jDQJGTlnZP+wEIFO6jQoBbFDGs2vB1HMKl26ADhSTdc=;
	b=tIEmfDx/5vyDv+nmAVbb3dxS2njuRv+W6Fj9Lze0Hbf8hU1bihtCKNFath0Z3w620Xzm
	 tZ0GI15Odn2xP8MeBFaKsGAN7pOkVWS05y1rSyOLpazU5yJzIj/FjVJOk//yHV/X8pfDb
	 bPPBcwFkSJBVY5NiKM5J6aSiX05o2rdx78Yjb1Fm9mUD/7e4C55zC1ecKJyK0sB2m19az
	 x8go/kWgp/9rDOsLz/1ok28zn0aJqyyjUo07+pm7Txx6ROOHy/YgprkVfUF0tMniuSqhQ
	 ghqZYd2DdnXxink4PE8srmt/v/kzuYKSD8guvDq22DOnC0Zi2f/Gu9K0VxJ3HjpVNNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7ED606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 22:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86656b46b0cso3926894a34.3
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 14:20:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582841; x=1799187641;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDQJGTlnZP+wEIFO6jQoBbFDGs2vB1HMKl26ADhSTdc=;
        b=IYkO99Sl77nEfG8QOpu/1+sTb86Ts/FnldFk2Le+OVYsOjTb1pg+Vb/e3DzUbVihI9
         xchnFQU3xmenBWFUgdpOCSn8TbbfzlpKsQNaCH5umW4lHBe4l9ZPlkgeZ0eXbGC57SaB
         wFTn1KrBwj388BnKCsiCIHZhb8t2PLiHJ5lz3+6CcT07qMfnZFNdC5V0ihBUrdzo+F5Q
         YQWVHVpJJjvFtmYXQgOHQVP4bXPkvV1ZweGrDUpArj3hzjdmbGMT64WykP2N3jEXC10N
         Rss7TKL2685xl7QRuRvKZhnNCHc9aCOiyvurEVC4ykr6UOHB766IhcaZkSDhC+RU+6MV
         BZiA==
X-Gm-Message-State: AB4q+uHaQnh/UY1i4CvD1bTarZrRZK3EQUplbQmFny2a8Txd8JL4Bi+p
	SaDngiROMTXghyF+jk5K0QkaccKyHl9mcUQoNrTDBPTwqUOaTMbjkMRAx/2u2H3U2giPzNI6MaB
	MrXtuof2DnNo+YhW+DDq+MxDFkKcF3y9sk+KyQhWp7P5tARGgs8k5MyK9qXo=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:150c:b0:585:78c:61da with SMTP id
 5614622812f47-5899dccf07bmr19160306b6e.24.1798582841200; Tue, 29 Dec 2026
 14:20:41 -0800 (PST)
Date: Tue, 29 Dec 2026 14:20:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b343239.00b9346b.be1cf.076c.GAE@google.com>
Subject: [moderation/CI] Re: io_uring/net: pass on the wakeup when a polled
 accept fails
From: syzbot ci <syzbot+ci2ad68b24812dd230@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] io_uring/net: pass on the wakeup when a polled accept fails
https://lore.kernel.org/all/20ebd96a-e82f-4643-a3fe-79bf3a64df1f@kernel.dk
* [PATCH] io_uring/net: pass on the wakeup when a polled accept fails

and found the following issue:
general protection fault in sock_from_file

Full report is available here:
https://ci.syzbot.org/series/0ed69de2-363f-4c2d-8f22-7a56c57aa8f9

***

general protection fault in sock_from_file

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      3ef2b935f9cb583f7d01718962dcb6e136f76335
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/061caca4-4fec-491f-af27-3032b12cae5c/config
AI triage: https://ci.syzbot.org/findings/632b5dcc-61e1-4dd3-bd01-d27b85867747/triage_trajectory

Oops: general protection fault, probably for non-canonical address 0xdffffc000000000b: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
CPU: 0 UID: 0 PID: 10156 Comm: syz.2.1102 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:sock_from_file+0x26/0x70
Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 00 fc ff df e8 25 04 e1 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 74 05 e8 be 1a 6c f8 4c 8b 73 58 48 83 c3 48 48 89
RSP: 0018:ffffc9000ffdf520 EFLAGS: 00010202
RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
RBP: ffffc9000ffdf5c8 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff11020dbe580
R13: 1ffff92001ffbea8 R14: ffff888106df2c00 R15: dffffc0000000000
FS:  00007f340047d6c0(0000) GS:ffff88818bb36000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000110c39085b CR3: 000000010edb6000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 io_accept_fail+0xf2/0x210
 io_req_defer_failed+0x1fd/0x410
 tctx_task_work_run+0x853/0xd10
 tctx_task_work+0x3f/0x60
 task_work_run+0x1d9/0x260
 __io_run_task_work+0x368/0x4d0
 io_uring_try_cancel_requests+0x584/0x640
 io_uring_cancel_generic+0x769/0xd20
 do_exit+0x390/0x2430
 do_group_exit+0x22d/0x2f0
 get_signal+0x1214/0x12d0
 arch_do_signal_or_restart+0xbb/0x860
 exit_to_user_mode_loop+0x10e/0x770
 do_syscall_64+0x336/0x540
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f33ff5a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f340047d0e8 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
RAX: 0000000000000001 RBX: 00007f33ff835fa8 RCX: 00007f33ff5a9c99
RDX: 00000000000f4240 RSI: 0000000000000081 RDI: 00007f33ff835fac
RBP: 00007f33ff835fa0 R08: 3fffffffffffffff R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f33ff836038 R14: 00007ffe795a7e20 R15: 00007ffe795a7f08
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:sock_from_file+0x26/0x70
Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 00 fc ff df e8 25 04 e1 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 74 05 e8 be 1a 6c f8 4c 8b 73 58 48 83 c3 48 48 89
RSP: 0018:ffffc9000ffdf520 EFLAGS: 00010202
RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
RBP: ffffc9000ffdf5c8 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff11020dbe580
R13: 1ffff92001ffbea8 R14: ffff888106df2c00 R15: dffffc0000000000
FS:  00007f340047d6c0(0000) GS:ffff88818bb36000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f26a23fe2f8 CR3: 000000010edb6000 CR4: 00000000000006f0


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[axboe@kernel.dk io-uring@vger.kernel.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

