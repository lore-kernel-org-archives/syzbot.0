Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796370999;
	b=IvEbDW/DivRTEZbIdNmaYchK3l4v3DDsn5FV7Op8Xe7zlUpjjyttCTYa+kBP5TI0CQDV
	 FKPs7cvxCx2CiZW0cip+WPKFV6t4HTI2KW5/Ce6TZYBiO/swrRmjH2pJQvUJd/fDoyVpH
	 Qu6nUPEpA2oUCYTLNT77OrOfHhma7Xs3NnSRVK8hZUQhTYwOj24cXgjLz64Tbg3lOwLse
	 f0JNKjwCJd7ewS/3jMQxUeIi38CRO0L3MYR/O9TIBbeeu66tJ8l1u02kGbLPluWL/oUyx
	 WAX8A3gPXPr2Z4bvoUMBg+obsbNpIXtXW3u2eqbIPRFZQpBlW3++VxmTyFXqALGNt/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZWkrAWdEWL3W+x01qUaGcM2jJl087N/O27ry+psKNXs=;
	b=H9u0psOKSBdMAlBkV33sLLARoxaKNAhFy6TgxkLO0ugA+8HmKXYemlFg0FYf59U786Nb
	 keABpjV2qDSgI1vEIyKqfTLijq21y7fHo6iIHrVDriJIt4lkUCM3xofuGX6qiNMetFKrf
	 klBKWcaFxL5CZ20UhZD8azkx64EbSIHKPVSNroaYVVxHbuuFkiSY96y2mxR/rpbLFMwtw
	 bdJl3ZQ9DkaXM5U8+/EDMlUZASvSQ7Ludh6ZfJQgT/cAYbvSpTFQyo6uvx33G7AD80FRA
	 9LqgFx0ok3BNHionLTafqaXm5hWnSJ9fq1QmkHeZ4MXMkCJzn58ASUj4+EhUW4q5xRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ES4D/qzu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1645A606A322
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 07:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1645A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ES4D/qzu
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716b58a4365so278091eaf.3
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 23:56:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796370998; cv=none;
        d=google.com; s=arc-20260327;
        b=eTxykXFN6PPDYobVoH0Dv7gRv5kHcNK9OmsfxsyC1mn61klpi1ul9yzgsPlinSeBnZ
         P3ZwGPo5Jb9k4C1zB2ioDG6uA+QucjBVUeCkkKqY8nfyCSfDrJh20k/hP1UE1NZPJP1T
         Zt/MJTi4/988hrcYk331ZRTHj6nbAsSspYGRWA2mTw7cMXhVjwwpLtwQqxz6L15N/5z9
         ydgUrrP2L/JQIzhF7N+C9TjGXCpHnoMTt53UILa+OV/wvvlcAGybMjjWteFsRW+7DaDY
         NkjA7OcowGYKLwy0sNFG+Y8Zos3yoJlQsJ5ZJUFlgEW1gvG4xKb27qifree3FDHbAbPB
         twjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZWkrAWdEWL3W+x01qUaGcM2jJl087N/O27ry+psKNXs=;
        fh=6zKYfYSv4jBf9Hotp0i+fQVbVYpKGVWwyPS0XmA2jUU=;
        b=jNX/p0q0sWsDtAQgqXMUj3xOI8Gt/V4z+b4kKc20/up96oVgBY4QkrskiidkSTE4QI
         BCMimne0bLjhzzBlAgYNy61RP7hpL9joPE+ZOFpb6WsgyiLp41COag1ieLbY9oHFaaVt
         MkkVJWSUelxwKw2rhDMms7KJQZDlt3rbKijKBkjw1OcywiQjAj18sxlrGOeDlKt3Wl4l
         WFGKqjj4abLUq/lYF+soXVPhhOxy8kxFfRSw6woT12eO5ugn30NUxAPkl7s10f2cExRD
         am8hEtd3AZTZ0zjMIKfE1jmjKjLZ5v9yurx6vQCii9jGu7NpO3953huro6aCcNJ3qmdy
         rvyg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796370998; x=1796975798; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZWkrAWdEWL3W+x01qUaGcM2jJl087N/O27ry+psKNXs=;
        b=ES4D/qzujYKpqBLIp2Ih4Rh3BhxLU4rOTxiBOEYbrGob5/vC8Kyknem2NWg0fuP80G
         an3MqG9srMqF7/yIS48albCUJ67KtSQvVZqTviO62OleD67UPaVmYRnwqajujac5bGCx
         o8vijD7Yes4cmWHTqAXvfdGQO9QI7ACMahto+yoC9EN04YOlEwYTX1ay59F/f9NcuIBu
         SrbGZfL0vVnuGUz3GIQNsRcsVijsQX1G6Swc8UX7qIFlqMgMCi+sGSxRraVCMYT6KWwZ
         qvYIrmDDdBxAqrnuT7LIt3Frf07mtrR1zMx8Iij6hHCcLr4p7TQakmviErHcOUIgl/TN
         uwNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370998; x=1796975798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWkrAWdEWL3W+x01qUaGcM2jJl087N/O27ry+psKNXs=;
        b=DNQnj3PXFLdRrvU3+IZVqSyvfwE68nrRECCdx/Df9jMZke+kN7D8PWN/tpH+yuNFRG
         pkm4HJwhT/DTeW404FxVmZHHiJRFs7xzbi+8ucodlsL6jhxsHCQEe4HkuFAkHTLePSm3
         NQOUCjDAitDk0hJuqVFvH6Qdf+JXRCqFh9ZGggrHb4FOFJbDro9EmgmTMOEZlRMNsiNK
         mWluzCahC3cV84L34NfUywiUvRyK021K0WMsNh2XRa/pk+eV3PoM7q6lbWdXA8uWeWIW
         geFUMejZwmwbIGcZaXq+vxhJnV4asHO7LuC4A+5mKeMPkkr4aJ4Q86do46ZRQHl/3dZE
         no6Q==
X-Forwarded-Encrypted: i=1; AL+hErGoCvb0bjd+bcoLA8ZOTmpnf+SHtXWUo07VbSNbQrDZ1ZHYhi7WHfsUlqK+ows3PWTwKoXN5vM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9se5+wy97V8y6KhFnnamVoAA30W8pUE5OR403S3aSs253Mlnnd
	hC2qE51fKE9/O/ABbWXgiBFrqZ/LyeJzXMenDQUVXQr33TeMsHo2zh+97s8wECVPDqObGPh0zGd
	Amr7famQnDwUBeb2xjVcchBcJoZpnwqdT25J/3+er
X-Gm-Gg: AZFdTZfIW5tQloBqqSO725BjDlb1PGdNW4RNawSbzWopte5BndSbZWSobwuRxUlX1Kb
	bPx2SHRcuSo1o9e0SrkQtG3GygeP6W3MNZcxgXhfE7M+Iwsfah4ambM5AAnM2SWl+v2afoIYIZ7
	kKNLiBTCyNjhEhGDJbV1SvMIlWu3lVoe2RmaiZNXTvJ0VWgtUhLiXy2Zhew9YAN3ePFtWu/60w1
	/qGLeDp+f2guKc/kevK5JJ2y9TnX3VBMMyRLHswMqHXNa1F1/h4xbZj1x1X423FJgUfvQxcT9Vo
	/aD57G9o6OdnVyDv4SaXq5YmUYh92iirZH5rjS5HOKLr2/R5H0Heo1556vX+OrNcRw9Ctl3Wb4S
	SzrRYxnrlve1LpnQ89mXp3xq7js9ZAYdIyJfivzfFFY5phKAWxhq+eV+NSVIaV4JIBZjjNtLO5/
	72QOzEOSdtr9QzgqH7CfBsBFw4jTIt98kFGL21YSDoHffn9AQJSxBWpWT6z5+FZv8utE2LgWstH
	togjRVA
X-Received: by 2002:a05:6820:83db:20b0:71a:fd4d:d61b with SMTP id
 006d021491bc7-71bf208f1ccmr696835eaf.46.1796370997369; Thu, 03 Dec 2026
 23:56:37 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b126233.dc4039fe.2621a.0b06.GAE@google.com>
In-Reply-To: <6b126233.dc4039fe.2621a.0b06.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Fri, 4 Dec 2026 08:56:25 +0100
X-Gm-Features: Aa3M54q7HKLxwkaA1T1lcwqlG3o2d5W3A0sjixBNLE4U2oOwIWa38mfjfe0JGX4
Message-ID: <CANp29Y7wjfw6wzHHu-7iNmY759+nTguzScpA2EwTzCkgUFaf4g@mail.gmail.com>
Subject: Re: [moderation/CI] Re: x86: Quiesce text_poke() IPIs
To: syzbot ci <syzbot+cifb7a195269e62393@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Fri, Dec 4, 2026 at 7:48=E2=80=AFAM syzbot ci
<syzbot+cifb7a195269e62393@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v10] x86: Quiesce text_poke() IPIs
> https://lore.kernel.org/all/20261127201221.434876-1-vschneid@redhat.com
> * [PATCH v10 01/10] objtool: Make validate_call() recognize indirect call=
s to pv_ops[]
> * [PATCH v10 02/10] objtool: Flesh out warning related to pv_ops[] calls
> * [PATCH v10 03/10] objtool: Always pass a section to validate_unwind_hin=
ts()
> * [PATCH v10 04/10] x86/retpoline: Make warn_thunk_thunk .noinstr
> * [PATCH v10 05/10] jump_label: Add annotations for validating .entry.tex=
t key usage
> * [PATCH v10 06/10] objtool: Add .entry.text validation for static branch=
es
> * [PATCH v10 07/10] x86/jump_label: Add ASM support for static_branch_lik=
ely()
> * [PATCH v10 08/10] x86/mm/pti: Introduce kernel_cr3_loaded
> * [PATCH v10 09/10] x86/mm/pti: Drive kernel_cr3_loaded
> * [PATCH v10 10/10] context_tracking,x86: Quiesce kernel text patching IP=
Is when tracking CR3 switches
>
> and found the following issue:
> kernel BUG in __jump_label_patch
>
> Full report is available here:
> https://ci.syzbot.org/series/651c9101-68db-46a5-b059-311fa83b60a7
>
> ***
>
> kernel BUG in __jump_label_patch
>
> tree:      linux-next
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/=
linux-next
> base:      8f6626bd6594a78f454d02b27b74a580c890cab9
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/01c55802-5740-48e7-808d-688d28aa4=
0a0/config
> syz repro: https://ci.syzbot.org/findings/a1c67c82-9f1a-4b7e-9892-508e046=
25c0b/syz_repro
>
> jump_label: Fatal kernel bug, unexpected op at ceph_parse_fsid+0x90/0x490=
 [ffffffff8ba66480] (e9 41 03 00 00 !=3D 0f 1f 44 00 00)) size:5 type:1
> ------------[ cut here ]------------
> kernel BUG at arch/x86/kernel/jump_label.c:73!
> Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
> CPU: 1 UID: 0 PID: 5891 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
> Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 c=
a 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8=
 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
> RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
> RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
> RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
> RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
> R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
> R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
> FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  arch_jump_label_transform_queue+0x69/0x110 arch/x86/kernel/jump_label.c:=
137
>  __jump_label_update+0x189/0x370 kernel/jump_label.c:513
>  static_key_enable_cpuslocked+0x128/0x240 kernel/jump_label.c:210
>  static_key_enable+0x1a/0x20 kernel/jump_label.c:223
>  ddebug_change lib/dynamic_debug.c:255 [inline]
>  ddebug_exec_query lib/dynamic_debug.c:561 [inline]
>  ddebug_exec_queries+0xfdf/0x1eb0 lib/dynamic_debug.c:587
>  ddebug_proc_write+0x50/0xd0 lib/dynamic_debug.c:1022
>  full_proxy_write+0x127/0x1f0 fs/debugfs/file.c:389
>  vfs_write+0x296/0xba0 fs/read_write.c:685
>  ksys_write+0x150/0x270 fs/read_write.c:739
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f3721fa9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f3722e14028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
> RAX: ffffffffffffffda RBX: 00007f3722235fa0 RCX: 00007f3721fa9b59
> RDX: 0000000000000012 RSI: 00002000000001c0 RDI: 0000000000000003
> RBP: 00007f372203a18b R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f3722236038 R14: 00007f3722235fa0 R15: 00007fff9559e388
>  </TASK>
> Modules linked in:
> ---[ end trace 0000000000000000 ]---
> RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
> Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 c=
a 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8=
 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
> RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
> RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
> RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
> RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
> R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
> R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
> FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0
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
> [acme@kernel.org akpm@linux-foundation.org ardb@kernel.org arnd@arndb.de =
boqun.feng@gmail.com bp@alien8.de dan.beimborn@qube-rt.com dan.carpenter@li=
naro.org dave.hansen@linux.intel.com davem@davemloft.net dwagner@suse.de fr=
ederic@kernel.org hpa@zytor.com jannh@google.com jbaron@akamai.com joelagne=
lf@nvidia.com josh@joshtriplett.org jpoimboe@kernel.org juri.lelli@redhat.c=
om linux-kernel@vger.kernel.org linux-mm@kvack.org luto@kernel.org masahiro=
y@kernel.org mathieu.desnoyers@efficios.com mgorman@suse.de mingo@redhat.co=
m mtosatti@redhat.com neeraj.upadhyay@kernel.org nsaenzju@redhat.com oleg@r=
edhat.com pak-hung.chiu@qube-rt.com paulmck@kernel.org pbonzini@redhat.com =
peterz@infradead.org ptesarik@suse.com riel@surriel.com rostedt@goodmis.org=
 samitolvanen@google.com shenhan@google.com sshegde@linux.ibm.com tglozar@r=
edhat.com tglx@linutronix.de urezki@gmail.com vschneid@redhat.com williams@=
redhat.com x86@kernel.org ypodemsk@redhat.com]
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
-upstream-moderation/6b126233.dc4039fe.2621a.0b06.GAE%40google.com.
