Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366901;
	b=Pz8XIqjei17bBxgbr8L+U4hlcdrg/uXL1VVrEs+zQYbbnvSOBZTKsjzKdegkD0A42V8E
	 69tW86TEg+DH2fCYLMsP94DdFQU0SRmtB1yBO9Bd15TDZAtUeVuiBoO4wT/832+cDl/06
	 E3P4+lwXzJ5Kg/erCO65awIvb10VPuIMsfiEkp5+nBxy8cWDACUgikXP+igHzaZkWaKdU
	 dKfVZIGWfr06T6tdTBtY5QgMuM4oA8cN9UBKzO4TV38mYQQQGlWnRRznMswiEshvO9W2C
	 gwPxBb6pxOGq2d0aqpRyG4QOKuvjCihKK+vQKIXbEYvQ8PsGneg8mUq2heJI2ABj4gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366901;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=W2HKS2BQUO45UKl8GyvSvEkqvAZ8Xh7T1rlVZTX0sAw=;
	b=dLYtjucZMrLask1Sev8uonNnLUZzqwyX4NifvnI7AcVJqDZQaENKC9hK72loFaD/oyai
	 mbpLyf97ycL8uTupPwjVsT1cyOpcejoH1B/blg8ZUa2mqKTXzn8vwoZ82//ieJNCMFGzs
	 sfRkzAQn0SZfhgSHlz/EO3MPkQ6TPsvhxJBnu2rqm5ryJ7tNFvmVKzic+THYeRuE3Xanb
	 jGDCqSHF2dFaeZ6nnzAq3xGEcYa1M/ZRQTqcK1jlR5rtLGikbI9ha1ZhaG7j+GYQ4ZMaD
	 hjETmf7wG620N5pzM9lpaI95JVKxHtrg1sEdPDLITqOT6vBngIoklIuvmogKQLsrVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0F0606A322
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 06:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71aefbef495so654311eaf.2
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 22:48:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366899; x=1796971699;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W2HKS2BQUO45UKl8GyvSvEkqvAZ8Xh7T1rlVZTX0sAw=;
        b=2qI1BIHxj44W0+4pSHbA//V1kpj68UPJIDDM2X+NHhGPgHIMhVhkIo4QTx7uORnuSc
         /6lV4I5qRWCRfPBUKyxhnTb6Vhj+h2UPXAFRp+2xKPWJ5uDJUHKaO9BLtYsBev+fcysy
         FKIbH4z5OE/pVhfL14MRpmE5prYhF+b7XVlvh2qv8Ax1EfkDkk+KxgIl87BEwJ8Tybeq
         WJLXCNPpV9J1xBLMPoOlSr+1/HTxiWGDz7SXBZainpdaTKuPUSLi+1vuAufLhQIBQZT/
         VRgTqbZrL13eRJGbuHBwlyLQ258B/LKHgk5HZh/78kmFFidqLXvzB+Gm/Mc+FngyqYgY
         NVaA==
X-Gm-Message-State: APuU4Z9Ha0XPCcOp+VmmsjzkPvNdAgv+rgIyCLbD4dMIA7U2qf2jttgj
	4LQ9AgAgrmF//ADm77AtPrhUxnHlNiUuh0jSmW9Yd5bFKpGDYHou5b5ii+T6B3hNx8l20/sZbjY
	edgvQl3jQ/WBjPOnk8o9YYK/F1BEfvAD+XjzY1xbGBRDEJshTcMnFUiwpaBY=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:350b:20b0:71a:f228:3222 with SMTP id
 006d021491bc7-71bf21c5930mr632209eaf.77.1796366899641; Thu, 03 Dec 2026
 22:48:19 -0800 (PST)
Date: Thu, 03 Dec 2026 22:48:19 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b126233.dc4039fe.2621a.0b06.GAE@google.com>
Subject: [moderation/CI] Re: x86: Quiesce text_poke() IPIs
From: syzbot ci <syzbot+cifb7a195269e62393@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v10] x86: Quiesce text_poke() IPIs
https://lore.kernel.org/all/20261127201221.434876-1-vschneid@redhat.com
* [PATCH v10 01/10] objtool: Make validate_call() recognize indirect calls =
to pv_ops[]
* [PATCH v10 02/10] objtool: Flesh out warning related to pv_ops[] calls
* [PATCH v10 03/10] objtool: Always pass a section to validate_unwind_hints=
()
* [PATCH v10 04/10] x86/retpoline: Make warn_thunk_thunk .noinstr
* [PATCH v10 05/10] jump_label: Add annotations for validating .entry.text =
key usage
* [PATCH v10 06/10] objtool: Add .entry.text validation for static branches
* [PATCH v10 07/10] x86/jump_label: Add ASM support for static_branch_likel=
y()
* [PATCH v10 08/10] x86/mm/pti: Introduce kernel_cr3_loaded
* [PATCH v10 09/10] x86/mm/pti: Drive kernel_cr3_loaded
* [PATCH v10 10/10] context_tracking,x86: Quiesce kernel text patching IPIs=
 when tracking CR3 switches

and found the following issue:
kernel BUG in __jump_label_patch

Full report is available here:
https://ci.syzbot.org/series/651c9101-68db-46a5-b059-311fa83b60a7

***

kernel BUG in __jump_label_patch

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/li=
nux-next
base:      8f6626bd6594a78f454d02b27b74a580c890cab9
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/01c55802-5740-48e7-808d-688d28aa40a=
0/config
syz repro: https://ci.syzbot.org/findings/a1c67c82-9f1a-4b7e-9892-508e04625=
c0b/syz_repro

jump_label: Fatal kernel bug, unexpected op at ceph_parse_fsid+0x90/0x490 [=
ffffffff8ba66480] (e9 41 03 00 00 !=3D 0f 1f 44 00 00)) size:5 type:1
------------[ cut here ]------------
kernel BUG at arch/x86/kernel/jump_label.c:73!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 5891 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(ful=
l)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca =
4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5=
d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 arch_jump_label_transform_queue+0x69/0x110 arch/x86/kernel/jump_label.c:13=
7
 __jump_label_update+0x189/0x370 kernel/jump_label.c:513
 static_key_enable_cpuslocked+0x128/0x240 kernel/jump_label.c:210
 static_key_enable+0x1a/0x20 kernel/jump_label.c:223
 ddebug_change lib/dynamic_debug.c:255 [inline]
 ddebug_exec_query lib/dynamic_debug.c:561 [inline]
 ddebug_exec_queries+0xfdf/0x1eb0 lib/dynamic_debug.c:587
 ddebug_proc_write+0x50/0xd0 lib/dynamic_debug.c:1022
 full_proxy_write+0x127/0x1f0 fs/debugfs/file.c:389
 vfs_write+0x296/0xba0 fs/read_write.c:685
 ksys_write+0x150/0x270 fs/read_write.c:739
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3721fa9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 =
48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f3722e14028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f3722235fa0 RCX: 00007f3721fa9b59
RDX: 0000000000000012 RSI: 00002000000001c0 RDI: 0000000000000003
RBP: 00007f372203a18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f3722236038 R14: 00007f3722235fa0 R15: 00007fff9559e388
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca =
4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5=
d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[acme@kernel.org akpm@linux-foundation.org ardb@kernel.org arnd@arndb.de bo=
qun.feng@gmail.com bp@alien8.de dan.beimborn@qube-rt.com dan.carpenter@lina=
ro.org dave.hansen@linux.intel.com davem@davemloft.net dwagner@suse.de fred=
eric@kernel.org hpa@zytor.com jannh@google.com jbaron@akamai.com joelagnelf=
@nvidia.com josh@joshtriplett.org jpoimboe@kernel.org juri.lelli@redhat.com=
 linux-kernel@vger.kernel.org linux-mm@kvack.org luto@kernel.org masahiroy@=
kernel.org mathieu.desnoyers@efficios.com mgorman@suse.de mingo@redhat.com =
mtosatti@redhat.com neeraj.upadhyay@kernel.org nsaenzju@redhat.com oleg@red=
hat.com pak-hung.chiu@qube-rt.com paulmck@kernel.org pbonzini@redhat.com pe=
terz@infradead.org ptesarik@suse.com riel@surriel.com rostedt@goodmis.org s=
amitolvanen@google.com shenhan@google.com sshegde@linux.ibm.com tglozar@red=
hat.com tglx@linutronix.de urezki@gmail.com vschneid@redhat.com williams@re=
dhat.com x86@kernel.org ypodemsk@redhat.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

