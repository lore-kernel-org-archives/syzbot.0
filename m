Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371105;
	b=rabkwWakW5iJovbPEpI26CmJscV6DBkQ9MXJLfLD9D2r40UYLXzXc+arxbFxvsg251Ek
	 zoJh92sMboblp0aZWdbfW5k1SJ51aZB3PMmH0bbqD7VRFsFXDL/8icjyJnTWtYJfJHzIx
	 Bvi5bd0xUJsuQv/xJMTiucAaz1Lo21QoPem6IyEZBr4E6Xr7JRlR36x7ib74v+DlUa6Mf
	 4ZNfokakuLTz7If5790l/Wq16dZFiJCJaZXBYNea7//fhs4ywmXGHg1xYk4bTywznv8FQ
	 isYRBHejG0EU1ui5A/QY5Vzv5jeEkD8i8DdoMlLfKmqDTJQurPYvggtBiLvEtAd9Afw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371105;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jtJnaJi+IZQ7xH0JNBYH5eO+q21EK8JYn3cUc3XdF/s=;
	b=ELNZ/Sc4nDGMAtF2SItm19RrcdoamyMb4DsA+3wlEniS2UVLVLtAuBLgplE4c5BAqTJO
	 +SUrB5AZ3RwqFJuREx6o3raXJ9co1/nHd/tGIceRgWsTHfJ6GtbNp3kFrwAvR0UVwA2AS
	 YhMQrDwip0L4gXIbWcCj1OP5GscVC0267Im1UkCWXRE4EhMRYS7GJJvilSQD7VeXgiuQe
	 8j99fXx4314KuE6FbmnOMNLUqrCOCqGeSRh8CL7aQzcJlgEGXofvipwzCYX02YTylurZI
	 ZatmyDp0777pjWSJGjmFbdf6G17tFa0KpHzGHGy+k9d1EQ6/3AQ6KwKJ2KS9mW7IKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF43E606A32F
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 07:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF43E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade585746so422859eaf.0
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 23:58:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371104; x=1796975904;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jtJnaJi+IZQ7xH0JNBYH5eO+q21EK8JYn3cUc3XdF/s=;
        b=ePmdV0eY92ugB2wb5Uc4LVrLjFay3LKtI9Yjt+12kAW24nclKy0v9eszZRII8dV1GT
         vlQS2GgegR/Mk4mV1rC1p39MvlvCc8PIxZSBXwNOHeKTPMdT2CogAGcJ7c0OyPbOzLd1
         uq+0X+BZL1+MZLqs0RXKKkGTjRsG4t2irjAO+YZCranONQO88+TiaejH/UZSjx3Era6w
         dnY4jqWbc//55Y7eASp8MUNdW/8YYvavR/CZhpqpquIaX5/eKezktWoF4KCtbJjhvWUz
         oHEYt9Aarv1u26IXVILYCnoH3c74Ib6zpfMVKWKqkSxrUj0fNMXXrP2Ic9L4JTlzjo6o
         1qOA==
X-Gm-Message-State: APuU4Z/1P4mca9ddP+ql4nufbS+iiScbVuFR7BImMNwPKkajSAxtLzEa
	KV7HOO2807ppC67lGKa2Z/6PFgG3Szb9oZWAJo333NZpYooInSOvHM63kgTGsmMJWeBY8cROTx5
	XsVZy+QgIdF5UYnX8948SsNcSGX4dXQkdF+ea9lrnemTCFih+Vys9LI7T6ks=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1355:b0:71a:e9eb:6b9b with SMTP id
 006d021491bc7-71bf20389cdmr889288eaf.21.1796371103795; Thu, 03 Dec 2026
 23:58:23 -0800 (PST)
Date: Thu, 03 Dec 2026 23:58:23 -0800
In-Reply-To: <20261127201221.434876-1-vschneid@redhat.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b12729f.22b41460.29d412.0206.GAE@google.com>
Subject: [syzbot ci] Re: x86: Quiesce text_poke() IPIs
From: syzbot ci <syzbot+cia4131912edb0a737@syzkaller.appspotmail.com>
To: acme@kernel.org, akpm@linux-foundation.org, ardb@kernel.org, arnd@arndb.de, 
	boqun.feng@gmail.com, bp@alien8.de, dan.beimborn@qube-rt.com, 
	dan.carpenter@linaro.org, dave.hansen@linux.intel.com, davem@davemloft.net, 
	dwagner@suse.de, frederic@kernel.org, hpa@zytor.com, jannh@google.com, 
	jbaron@akamai.com, joelagnelf@nvidia.com, josh@joshtriplett.org, 
	jpoimboe@kernel.org, juri.lelli@redhat.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, luto@kernel.org, masahiroy@kernel.org, 
	mathieu.desnoyers@efficios.com, mgorman@suse.de, mingo@redhat.com, 
	mtosatti@redhat.com, neeraj.upadhyay@kernel.org, nsaenzju@redhat.com, 
	oleg@redhat.com, pak-hung.chiu@qube-rt.com, paulmck@kernel.org, 
	pbonzini@redhat.com, peterz@infradead.org, ptesarik@suse.com, 
	riel@surriel.com, rostedt@goodmis.org, samitolvanen@google.com, 
	shenhan@google.com, sshegde@linux.ibm.com, tglozar@redhat.com, 
	tglx@linutronix.de, urezki@gmail.com, vschneid@redhat.com, 
	williams@redhat.com, x86@kernel.org, ypodemsk@redhat.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v10] x86: Quiesce text_poke() IPIs
https://lore.kernel.org/all/20261127201221.434876-1-vschneid@redhat.com
* [PATCH v10 01/10] objtool: Make validate_call() recognize indirect calls to pv_ops[]
* [PATCH v10 02/10] objtool: Flesh out warning related to pv_ops[] calls
* [PATCH v10 03/10] objtool: Always pass a section to validate_unwind_hints()
* [PATCH v10 04/10] x86/retpoline: Make warn_thunk_thunk .noinstr
* [PATCH v10 05/10] jump_label: Add annotations for validating .entry.text key usage
* [PATCH v10 06/10] objtool: Add .entry.text validation for static branches
* [PATCH v10 07/10] x86/jump_label: Add ASM support for static_branch_likely()
* [PATCH v10 08/10] x86/mm/pti: Introduce kernel_cr3_loaded
* [PATCH v10 09/10] x86/mm/pti: Drive kernel_cr3_loaded
* [PATCH v10 10/10] context_tracking,x86: Quiesce kernel text patching IPIs when tracking CR3 switches

and found the following issue:
kernel BUG in __jump_label_patch

Full report is available here:
https://ci.syzbot.org/series/651c9101-68db-46a5-b059-311fa83b60a7

***

kernel BUG in __jump_label_patch

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      8f6626bd6594a78f454d02b27b74a580c890cab9
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/01c55802-5740-48e7-808d-688d28aa40a0/config
syz repro: https://ci.syzbot.org/findings/a1c67c82-9f1a-4b7e-9892-508e04625c0b/syz_repro

jump_label: Fatal kernel bug, unexpected op at ceph_parse_fsid+0x90/0x490 [ffffffff8ba66480] (e9 41 03 00 00 != 0f 1f 44 00 00)) size:5 type:1
------------[ cut here ]------------
kernel BUG at arch/x86/kernel/jump_label.c:73!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 5891 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 arch_jump_label_transform_queue+0x69/0x110 arch/x86/kernel/jump_label.c:137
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
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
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
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
