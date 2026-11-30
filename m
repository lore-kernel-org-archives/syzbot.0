Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052359;
	b=Zx1ovwbxknMSKa67l+PhN3lRD8teWAWUk1ocKOJ1jZlfBOb4lJZbdU2iHy79Eg87KwaY
	 QqMzumiJ1Lz+XmyCUIv6NZC4WjoX4n5pXSsfptT26aSUn6z2QwiW0uAMMuXtj7BvxBhlm
	 bxvKbp/iBi3ukeduzgzqM3uMdztRrP2Be0GLOmwm8mtTf94L22jtuDFoxSV0doO8WA858
	 nqmO78kfjLNldcwqCnrmKVryZILsyQ1h628IiplKgwn0YvB4tghnUBpN5U07NtrUov0De
	 uy2rA8GxH51GYIsWNMTdzPhbYV8VskIYdzD5icYzaq1BLUhnIrlW+FvyQn43kurlrHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052359;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d6w8CiJ0mk3BsaNeuCmoWgTzyYSmplJ/b6KODG6TB+U=;
	b=gZGmdvibJ/WD9QGoAeHMaO2X+PbsWU4jS43XuVI7GCdv/vkB/6H43pvy3fpHP1kI3bAc
	 L5wfig97b1BzS8TpyPop1Eg/uezAcuHvC2ura6oaDNWqfbX5yk9+YPqLIZPymUemZqN1P
	 lsPVehWoo3Ct5/a8t0GcbpN5FzGA3U0IEgMU/DkWivY5SvCEd+x+WLKbKUSOMm3E2hFBK
	 j6sNmKdrNh82z2W4t/xBRWn97vD0S9ExownrX0qULnYu2owJ0cEzwNkNtdjdDta1lPk5H
	 ATvjIqgIgfVl0p5AhJmECfLUNkmZY54MgBAhHS9CtjT4zhVobjOkquItN3C3rVveC4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB70B606A320
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 15:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB70B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5713cd0fb42so12294350b6e.0
        for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 07:25:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052358; x=1796657158;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d6w8CiJ0mk3BsaNeuCmoWgTzyYSmplJ/b6KODG6TB+U=;
        b=ZxpEbE4yTyp0ybJPQZ6pPLy6IAtZWg9Dwud53vXvtk0uLWC9x7YmuF4CP81drq6bZz
         jhTtxXza9qy65mtWjuY1DoM7Gn3rrk6iZbrBS6BUEFpn2uXusnBa3QNKWfdbm0DF94wN
         SYqY+BHKhlzZbr7R8S5/ca96UNxUm0TramaJFdZE4hvOPwWdmNQSJXlZGxkW5GiAa1ea
         cebSgY6EYh7agSdFiLX2i/HvIpNJ0GBDhnuRxcWCz7URMwuyIHxsSbG4wGqm/0/fwIMp
         O1T7soJSikWRByhXnbL3KF2WSNPMSzTIK/2xbMemBJHhr/dQUdEhqaRlpjIGjv18Xjkg
         fDOA==
X-Gm-Message-State: APuU4Z8SNXEoPM3farAd4gKe2UszAwH6frIQOhRgS1Vd/lL5NSO6EhmN
	2gHNoZpIJ7M1EnEJU/enXpZtPWeUiBPh6Hfsdx5HX4rbJ97LGk1cTr9Lp4v1htiHHoxDKnuFFJD
	Kai6/oQcP5MdVV/6NV3Gi7OPIs3FqW8uf56nYRHRI0DNGyOiXBqUiOzIXxn4=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:179b:b0:495:ca1b:7865 with SMTP id
 5614622812f47-5797bb9e23cmr27556406b6e.11.1796052357952; Mon, 30 Nov 2026
 07:25:57 -0800 (PST)
Date: Mon, 30 Nov 2026 07:25:57 -0800
In-Reply-To: <20261125061523.1540234-1-irogers@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d9585.3ba11d86.1c9c77.0011.GAE@google.com>
Subject: [syzbot ci] Re: unwind: Minimal DWARF CFI unwinding for user and
 kernel space
From: syzbot ci <syzbot+ci03d055af6dd4e81e@syzkaller.appspotmail.com>
To: acme@kernel.org, alex@ghiti.fr, andrii@kernel.org, aou@eecs.berkeley.edu, 
	ardb@kernel.org, ast@kernel.org, bp@alien8.de, bpf@vger.kernel.org, 
	catalin.marinas@arm.com, daniel@iogearbox.net, dave.hansen@linux.intel.com, 
	dylanbhatch@google.com, indu.bhagat@oracle.com, irogers@google.com, 
	jpoimboe@kernel.org, jremus@linux.ibm.com, kvmarm@lists.linux.dev, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-efi@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-trace-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	mark.rutland@arm.com, maz@kernel.org, mhiramat@kernel.org, mingo@redhat.com, 
	namhyung@kernel.org, nathan@kernel.org, nsc@kernel.org, ojeda@kernel.org, 
	oupton@kernel.org, palmer@dabbelt.com, peterz@infradead.org, pjw@kernel.org, 
	rostedt@goodmis.org, rust-for-linux@vger.kernel.org, shuah@kernel.org, 
	tglx@kernel.org, will@kernel.org, wnliu@google.com, x86@kernel.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] unwind: Minimal DWARF CFI unwinding for user and kernel space
https://lore.kernel.org/all/20261125061523.1540234-1-irogers@google.com
* [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
* [RFC PATCH v2 02/30] unwind: Add KUnit tests for Minimal DWARF CFI interpreter
* [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI user-space unwinding
* [RFC PATCH v2 04/30] x86: unwind_user: Support Minimal DWARF CFI user unwinding
* [RFC PATCH v2 05/30] scripts: Add min_eh_frame build-time .eh_frame minifier
* [RFC PATCH v2 06/30] kbuild: Wire up CONFIG_UNWINDER_DWARF_CFI_MINIFY object pass
* [RFC PATCH v2 07/30] objtool/ibt: Ignore .eh_frame relocations during ENDBR validation
* [RFC PATCH v2 08/30] vmlinux.lds.h: Allow architectures to emit custom RO_DATA sections
* [RFC PATCH v2 09/30] efi/libstub: Disable unwind tables in x86 and RISC-V EFI stubs
* [RFC PATCH v2 10/30] tracing: Skip internal ftrace frames under CONFIG_UNWINDER_DWARF_CFI
* [RFC PATCH v2 11/30] x86: Add DWARF CFI annotations to entry, ftrace, frame, and rethook
* [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 13/30] lib/Kconfig.debug: Allow LATENCYTOP and fault-injection filter with DWARF CFI
* [RFC PATCH v2 14/30] arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
* [RFC PATCH v2 15/30] arm64: Add DWARF CFI annotations to entry, ftrace, EFI, BPF, and KASAN
* [RFC PATCH v2 16/30] arm64/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 17/30] riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
* [RFC PATCH v2 18/30] riscv: Add DWARF CFI annotations to entry, ftrace, rethook, and BPF JIT
* [RFC PATCH v2 19/30] riscv/unwind: Add Minimal DWARF CFI kernel unwinder
* [RFC PATCH v2 20/30] selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test
* [RFC PATCH v2 21/30] scripts: Add eh_frame_min.py .eh_frame coverage and size analyzer
* [RFC PATCH v2 22/30] tools headers: Add linux/kmsan-checks.h copy from the kernel sources
* [RFC PATCH v2 23/30] tools headers: Add linux/nospec.h copy from the kernel sources
* [RFC PATCH v2 24/30] tools headers: Add linux/unwind_dwarf_cfi.h copy from the kernel sources
* [RFC PATCH v2 25/30] tools include: Add linux/uaccess.h stub for userspace tools
* [RFC PATCH v2 26/30] tools/unwind: Add standalone libLLVM Minimal DWARF CFI verifier
* [RFC PATCH v2 27/30] tools/unwind: Add multi-arch symbolic instruction lifters for verify_cfi
* [RFC PATCH v2 28/30] tools/unwind: Add CFG instruction abstract execution oracle to verify_cfi
* [RFC PATCH v2 29/30] tools/unwind: Add x86-64 ORC cross-check oracle to verify_cfi
* [RFC PATCH v2 30/30] MAINTAINERS: Add DWARF CFI stack unwinding entry

and found the following issue:
BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinstr

Full report is available here:
https://ci.syzbot.org/series/21f90faa-adfc-458d-898d-a34f6ecd4fbe

***

BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinstr

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/67a74083-5801-4aec-a6a2-681c945a93bd/config

check_preemption_disabled: 878 callbacks suppressed
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is get_stack_info_noinstr+0x45/0x130
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
 </TASK>
BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-hook/5566
caller is in_entry_stack+0x12/0x60
CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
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
Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 08 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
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
