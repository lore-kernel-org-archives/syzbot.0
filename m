Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047162;
	b=yO2UxkhefbMdrAMq2QWAh7lMmc+/TPs/HyYkV528RzEpk2h27Rlu9Wl2dr09wDOgYddG
	 qfio63jQT1BX4s5iu3wsGjycWJ9o8LmnEg50pOSHUuXrzPrZgIdXkP9nT5x0GrZf1I0pU
	 WnCmMxkS24cRluR5t/Y1tOR+mB8j8v+V288fdfpNNsG6Y6CKVEcrFvlUsWCFVKY0Kv85t
	 txQte3hu38rqpB+tITX3b1eiVchmsTvDK4FActlaQeAIiIa9IH2XEVkFX1/bH9Invoq/B
	 L6GVmjphQaGfd5+Ue7D75NEHhUg5FB8j3/5WBsv59/Spr5NnK9rEZRL7yKx5gf5ZQuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047162;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=s7MMj/IEwP6ZPkTW4FZfNu1hU0x2egOuSEzCK1aIoOY=;
	b=GbWiyRiEn7osPi3T10nfGmzglHPR1Jwrf/uJY8ijBLOeFuuUvOnguWZ77+VCS7NYyKUd
	 BteyFWkrW5xQGrSaN8YtWswFw0gO987M4/Jz/e+1KtfYcpU3SnsOKpyUzLaBIyFG0JqmI
	 e+vLGqDQ+dJaLTFSDCSZyRBpQB9UAmUn39GxGleeW6rJASQE98see2wgL4aCJQwqKKoj1
	 hrRkncjSJ2vpffHO1Ad/twF5S0+3//MREIqz9/FhcJsuYA4q9ZL3F9J5nX1ys2axPPEal
	 liSXX4VgrimK77wmKBrfhBkw3c9Rttk3qkIJPAh4B7hYE4qlRg3U+Xjk6s9J/3Ptc9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8096560A3803
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 13:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8096560A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86313f7f4faso10755674a34.1
        for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 05:59:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047161; x=1796651961;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s7MMj/IEwP6ZPkTW4FZfNu1hU0x2egOuSEzCK1aIoOY=;
        b=kqXVSgZAOf1WYh5wtNoV0mUl3aq+wwjjECnJGYtqxZ4oKW5dvpSN8zFdZSXmHeFGW9
         IBZdG2KykrHnqtHvHnFyv7NIDG98WR5EnpuegcY0ZytAompT1Ba1iNoLHQnXmXWP5L2J
         OApOdqvbk7d+eYdEjCYrhKZ7VvK9RQgtLy8XhUAKUSIZByy+DIdJ7IG6GMrp5K2v6Cnk
         U0RVarSsRNhcuMoXdh+Vy/tER6vZnPCYGUxxi/XAiE9MDN8ykkNRc8Y+dc3VSS3ijiCb
         pm7FEgw8y+dpNlg13mk4rboXbrQlX3sjyL1qpFYRUB6TJJpkV/xE0bRwWNPfhpmYePXP
         YLHw==
X-Gm-Message-State: APuU4Z/8ZlYDmXp4qTGsMGwYq2kx27p3xnNRL/32UlhzR4uPnUH3BNd1
	mwYyfORnTmRA9rAvWGCRuGLv7c8X+zcVJXDemakbPSS/Nx/isdIKMaXoXvs2sYnt5hr0uCJuTep
	cvLIQ/AzzAI5sh19/YvsZ65bYnH6fBg4znXDEoTrNEzmaflLdSzzZgrIDW5U=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6711:b0:568:1cc2:96ec with SMTP id
 5614622812f47-57a0c29f7dcmr30343901b6e.46.1796047161491; Mon, 30 Nov 2026
 05:59:21 -0800 (PST)
Date: Mon, 30 Nov 2026 05:59:21 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d8139.8ccee5ca.1045fd.02e7.GAE@google.com>
Subject: [moderation/CI] Re: multiple-filesystems: prepare for changes to VFS locking
From: syzbot ci <syzbot+cie3e09100724a6c6e@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v3] multiple-filesystems: prepare for changes to VFS locking
https://lore.kernel.org/all/20261125034543.4084039-1-neilb@ownmail.net
* [PATCH v3 01/11] coda: don't d_drop() early.
* [PATCH v3 02/11] hostfs: don't d_drop() before d_splice_alias() in hostfs=
_mkdir()
* [PATCH v3 03/11] afs: don't unhash/rehash dentries during unlink/rename
* [PATCH v3 04/11] afs: use d_splice_alias() in afs_vnode_new_inode()
* [PATCH v3 05/11] afs: use d_alloc_trylock in afs_sillyrename()
* [PATCH v3 06/11] afs: use d_duplicate()
* [PATCH v3 07/11] Revert "VFS: Add LOOKUP_SHARED flag."
* [PATCH v3 08/11] VFS: use d_alloc_parallel() in lookup_one_qstr_excl().
* [PATCH v3 09/11] VFS: drop parent lock across d_alloc_parallel() in d_add=
_ci()
* [PATCH v3 10/11] procfs: drop parent lock for d_alloc_parallel() in itera=
te_shared()
* [PATCH v3 11/11] afs: lookup_atsys to drop and reclaim lock.

and found the following issue:
WARNING in __d_instantiate

Full report is available here:
https://ci.syzbot.org/series/40059ff9-f889-41eb-a302-2ab5cd7cd35d

***

WARNING in __d_instantiate

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/l=
inux.git
base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/1d6773c5-8ff3-4a0a-b3eb-badd244c608=
4/config
syz repro: https://ci.syzbot.org/findings/f0199f29-199e-4349-9992-9ba3c3f1f=
339/syz_repro

EXT4-fs (loop0): mounted filesystem 00000000-0000-0000-0000-000000000000 r/=
w with ordered data mode. Quota mode: journalled.
fscrypt: AES-256-CBC-CTS using implementation "cts-cbc-aes-lib"
------------[ cut here ]------------
d_in_lookup(dentry)
WARNING: fs/dcache.c:2261 at __d_instantiate+0x3f4/0x700 fs/dcache.c:2261, =
CPU#0: syz.0.17/5910
Modules linked in:
CPU: 0 UID: 0 PID: 5910 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(ful=
l)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
RIP: 0010:__d_instantiate+0x3f4/0x700 fs/dcache.c:2261
Code: 03 41 80 f6 01 41 0f b6 ce c1 e1 0d 09 c1 89 0b 48 83 c4 10 5b 41 5c =
41 5d 41 5e 41 5f 5d e9 13 0b b2 09 cc e8 ed f8 6c ff 90 <0f> 0b 90 e9 7f f=
d ff ff e8 df f8 6c ff 41 81 cc 00 00 01 00 e9 34
RSP: 0018:ffffc90003ae7bc0 EFLAGS: 00010293
RAX: ffffffff825c4293 RBX: ffff888118881a00 RCX: ffff88816df90000
RDX: 0000000000000000 RSI: 0000000001000000 RDI: 0000000000000000
RBP: 0000000001000000 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff5200075cf70 R12: 0000000000100000
R13: dffffc0000000000 R14: ffff88811e3341b0 R15: ffff88811e3341b4
FS:  00007ffa59ce46c0(0000) GS:ffff88818bdec000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000000000000000 CR3: 0000000118096000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 d_instantiate_new+0x8c/0x270 fs/dcache.c:2319
 ext4_mkdir+0x92a/0xce0 fs/ext4/namei.c:3048
 vfs_mkdir+0x452/0x6d0 fs/namei.c:5443
 filename_mkdirat+0x284/0x5b0 fs/namei.c:5476
 __do_sys_mkdirat fs/namei.c:5497 [inline]
 __se_sys_mkdirat+0x35/0x150 fs/namei.c:5494
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ffa58da89c7
Code: 00 66 90 48 89 f2 b9 00 01 00 00 48 89 fe bf 9c ff ff ff e9 db f7 ff =
ff 66 2e 0f 1f 84 00 00 00 00 00 90 b8 02 01 00 00 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffa59ce3e58 EFLAGS: 00000246 ORIG_RAX: 0000000000000102
RAX: ffffffffffffffda RBX: 00007ffa59ce3ee0 RCX: 00007ffa58da89c7
RDX: 00000000000001ff RSI: 0000200000003740 RDI: 00000000ffffff9c
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000200000003740
R13: 00007ffa59ce3ea0 R14: 0000000000000000 R15: 0000000000000000
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[amir73il@gmail.com anton.ivanov@cambridgegreys.com brauner@kernel.org coda=
@cs.cmu.edu codalist@coda.cs.cmu.edu dhowells@redhat.com jack@suse.cz jahar=
kes@cs.cmu.edu jlayton@kernel.org johannes@sipsolutions.net linux-afs@lists=
.infradead.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org l=
inux-um@lists.infradead.org marc.dionne@auristor.com neilb@ownmail.net rich=
ard@nod.at viro@zeniv.linux.org.uk]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

