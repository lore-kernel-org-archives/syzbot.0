Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050467;
	b=geDP+Eb8Zu4JBS08yknaZMfVYsDVHCMYKqMwU/l+tw51jsmwnNvL0q44//WTANVdO4Q+
	 wRWy0aQPxZIPF1FZBJBrJwa0bHt5rqeLB4hQh9W5E+3oY+Ol7WdaUW+pqWT7RfgikBscw
	 YlLH4X0TLQvGDNxk07YmUT/XIPA9qnYANKqTkmHKpedrZRmelZ3xxW0w4vnAgs0hHFTun
	 y5of7wP5ebMjMV64qaoPiCPAfxAZpELXmVisj29Rla3vrCisLO454jsHyjZj3bQTqVJ1X
	 B5ncn01YtZTMN5FgstqjDDeYdS1RegRy2e5r2n8+lBy6OQGy8ycofq3+jW9it0xm+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UOBLg24c0GqZSKM6EcVmB7/HCcah5DCaGYUKC8mrbb4=;
	b=XvEOPKl5j5AacWzZsWtsdokVKw7WiNVNK3wxiufp/3809QcPB869CBuyqCF4kIonK9oh
	 BrN3mkpAXis0ENTvora4KRlrVaNY8AlfYMPgVhgWwvqXxQDTpoJUIFGL1Dp3iBXv6/Vt4
	 82h3AiO8gIDmQxtsgR9X7v3pPkmYzkDD3zT0V9U23xlIcGgaML7HRrwGFkedkoIZQxkAR
	 vxUu1bGDbLG/Hy7Pyb4YNrXkQ3ZrbWOWF2UqEA0fB1ybIBUXmZ4Y8+5y+1bJxit3CARzZ
	 WSKOdCk6M9Ej3/33QkFIA0Fppzbok5jgdE8EpPqAAGfvylcoEi9CF3GC2WtSiXlYmoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02EB606A31C
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 14:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02EB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ea2c058e67so11024184b6e.1
        for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 06:54:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050465; x=1796655265;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOBLg24c0GqZSKM6EcVmB7/HCcah5DCaGYUKC8mrbb4=;
        b=TvTknaPKjQ3ZVByfxik0vLGbZSIfBcuv14ZLbKlPFZcqZ+MUT4XhJMPjcz16xwoA63
         +gIuxMFvIigBFMjHvkXe9ASDh32Y53TqEg3yp5mIotPFobCIjvxEvhM7LmtDHqDkMsA7
         NsSg/cc+iuZegL5isYJgK60muQLX0BjdLJWkLkzGNLYNp5SJAWrtxJK3ubaapjnLVCCd
         h0QBgU3ZWWVyHnYSJRmyuSOJcwj2aSEiLgdBg38W+cEF6Fib7RPB1p6sEOtVOKxAKA5Q
         8oR/pubOIQqmSYWRxEoHEPHlmpIzF345RgyZ4n6qzVwKGmEoKo9U8eXZYEqy75EWJilk
         ydeA==
X-Gm-Message-State: APuU4Z/SDUVObE/0d6Rsdm/MVtHvfJ3PngO9rZQ6UUDTdPe0mOXqyJeo
	GHWtQ8kkfjPRVJu+FnLCVFiK/pltPJSY+KSb6LutUwUi5cmleXo9e+aVh0qzp30AQ63ChTrUtSz
	08SP2wzgxksCIFTFRSYfhlrqOcSlfNXVO74SqWzAZStlVDWLA6lY8cbAy6y0=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:13d3:b0:4af:5d69:1cb4 with SMTP id
 5614622812f47-57a09c0fbf4mr35828846b6e.15.1796050465626; Mon, 30 Nov 2026
 06:54:25 -0800 (PST)
Date: Mon, 30 Nov 2026 06:54:25 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d8e21.8e3793c5.1bab8b.134e.GAE@google.com>
Subject: [moderation/CI] Re: unwind: Minimal DWARF CFI unwinding for user and
 kernel space
From: syzbot ci <syzbot+cib59c24c82eab0aa1@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v2] unwind: Minimal DWARF CFI unwinding for user and kernel space
https://lore.kernel.org/all/20261125061523.1540234-1-irogers@google.com
* [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
* [RFC PATCH v2 02/30] unwind: Add KUnit tests for Minimal DWARF CFI interp=
reter
* [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI user-space un=
winding
* [RFC PATCH v2 04/30] x86: unwind_user: Support Minimal DWARF CFI user unw=
inding
* [RFC PATCH v2 05/30] scripts: Add min_eh_frame build-time .eh_frame minif=
ier
* [RFC PATCH v2 06/30] kbuild: Wire up CONFIG_UNWINDER_DWARF_CFI_MINIFY obj=
ect pass
* [RFC PATCH v2 07/30] objtool/ibt: Ignore .eh_frame relocations during END=
BR validation
* [RFC PATCH v2 08/30] vmlinux.lds.h: Allow architectures to emit custom RO=
_DATA sections
* [RFC PATCH v2 09/30] efi/libstub: Disable unwind tables in x86 and RISC-V=
 EFI stubs
* [RFC PATCH v2 10/30] tracing: Skip internal ftrace frames under CONFIG_UN=
WINDER_DWARF_CFI
* [RFC PATCH v2 11/30] x86: Add DWARF CFI annotations to entry, ftrace, fra=
me, and rethook
* [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 13/30] lib/Kconfig.debug: Allow LATENCYTOP and fault-inject=
ion filter with DWARF CFI
* [RFC PATCH v2 14/30] arm64: unwind_user: Support Minimal DWARF CFI and FP=
 user unwinding
* [RFC PATCH v2 15/30] arm64: Add DWARF CFI annotations to entry, ftrace, E=
FI, BPF, and KASAN
* [RFC PATCH v2 16/30] arm64/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 17/30] riscv: unwind_user: Support Minimal DWARF CFI and FP=
 user unwinding
* [RFC PATCH v2 18/30] riscv: Add DWARF CFI annotations to entry, ftrace, r=
ethook, and BPF JIT
* [RFC PATCH v2 19/30] riscv/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 20/30] selftests/perf_events: Add Minimal DWARF CFI deferre=
d user unwind test
* [RFC PATCH v2 21/30] scripts: Add eh_frame_min.py .eh_frame coverage and =
size analyzer
* [RFC PATCH v2 22/30] tools headers: Add linux/kmsan-checks.h copy from th=
e kernel sources
* [RFC PATCH v2 23/30] tools headers: Add linux/nospec.h copy from the kern=
el sources
* [RFC PATCH v2 24/30] tools headers: Add linux/unwind_dwarf_cfi.h copy fro=
m the kernel sources
* [RFC PATCH v2 25/30] tools include: Add linux/uaccess.h stub for userspac=
e tools
* [RFC PATCH v2 26/30] tools/unwind: Add standalone libLLVM Minimal DWARF C=
FI verifier
* [RFC PATCH v2 27/30] tools/unwind: Add multi-arch symbolic instruction li=
fters for verify_cfi
* [RFC PATCH v2 28/30] tools/unwind: Add CFG instruction abstract execution=
 oracle to verify_cfi
* [RFC PATCH v2 29/30] tools/unwind: Add x86-64 ORC cross-check oracle to v=
erify_cfi
* [RFC PATCH v2 30/30] MAINTAINERS: Add DWARF CFI stack unwinding entry

and found the following issue:
BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinstr

Full report is available here:
https://ci.syzbot.org/series/21f90faa-adfc-458d-898d-a34f6ecd4fbe

***

BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinstr

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/l=
inux.git
base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/67a74083-5801-4aec-a6a2-681c945a93b=
d/config

check_preemption_disabled: 878 callbacks suppressed
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hoo=
k/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pud_alloc+0x3a/0x460
 handle_mm_fault+0x203b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-ho=
ok/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pud_alloc+0x3a/0x460
 handle_mm_fault+0x203b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hoo=
k/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pmd_alloc+0x3a/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-ho=
ok/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 save_stack+0x122/0x230
 __set_page_owner+0x8d/0x4c0
 post_alloc_hook+0x1f9/0x250
 prep_new_page+0x22/0xb0
 get_page_from_freelist+0x22a1/0x22e0
 __alloc_frozen_pages_noprof+0x211/0x450
 alloc_pages_mpol+0x21e/0x390
 alloc_pages_noprof+0xb1/0x2b0
 __pmd_alloc+0x3a/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hoo=
k/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __pmd_alloc+0xc1/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-ho=
ok/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __pmd_alloc+0xc1/0x630
 handle_mm_fault+0xe8b/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hoo=
k/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0xbe/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-ho=
ok/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0xbe/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hoo=
k/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 get_stack_info_noinstr+0x45/0x130
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0x109/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-ho=
ok/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 check_preemption_disabled+0xcd/0xd0
 in_entry_stack+0x12/0x60
 get_stack_info+0x3a/0xf0
 deref_stack_reg+0x5b/0xc0
 unwind_next_frame+0x3ea/0x5a0
 arch_stack_walk+0x11b/0x150
 stack_trace_save+0xa9/0x100
 kasan_save_track+0x3f/0x90
 __kasan_slab_alloc+0x6c/0x80
 kmem_cache_alloc_noprof+0x2b4/0x600
 __anon_vma_prepare+0x109/0x4a0
 do_pte_missing+0x30a2/0x3570
 handle_mm_fault+0x1807/0x2f80
 do_user_addr_fault+0x7f6/0x1480
 exc_page_fault+0x6a/0xc0
 asm_exc_page_fault+0x2b/0x30
RIP: 0010:rep_stos_alternative+0x40/0x80
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 =
73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 4=
7 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[acme@kernel.org alex@ghiti.fr andrii@kernel.org aou@eecs.berkeley.edu ardb=
@kernel.org ast@kernel.org bp@alien8.de bpf@vger.kernel.org catalin.marinas=
@arm.com daniel@iogearbox.net dave.hansen@linux.intel.com dylanbhatch@googl=
e.com indu.bhagat@oracle.com irogers@google.com jpoimboe@kernel.org jremus@=
linux.ibm.com kvmarm@lists.linux.dev linux-arch@vger.kernel.org linux-arm-k=
ernel@lists.infradead.org linux-efi@vger.kernel.org linux-kbuild@vger.kerne=
l.org linux-kernel@vger.kernel.org linux-kselftest@vger.kernel.org linux-pe=
rf-users@vger.kernel.org linux-riscv@lists.infradead.org linux-trace-kernel=
@vger.kernel.org llvm@lists.linux.dev mark.rutland@arm.com maz@kernel.org m=
hiramat@kernel.org mingo@redhat.com namhyung@kernel.org nathan@kernel.org n=
sc@kernel.org ojeda@kernel.org oupton@kernel.org palmer@dabbelt.com peterz@=
infradead.org pjw@kernel.org rostedt@goodmis.org rust-for-linux@vger.kernel=
.org shuah@kernel.org tglx@kernel.org will@kernel.org wnliu@google.com x86@=
kernel.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

