Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052318;
	b=pLC/RB6YHaDW9E1R3pVgTB8ZCtjm/sL3oV2bg3MPo7dzHQkp5DFV368YFZZz9XK2cLF6
	 H78uwm3ztUv1MiH4xX+AzWl0rRp+tfCVHqjkQqahhVm9/5Y0CFaeErVrkP5AHv8K6614U
	 yit8WnSRvNGeXEpOzLeH8Nqrix1loAD5OSYPGc3Peb9Y/zIKRuo0j7vs0Zwfa6Sc3h0ot
	 F/xyBp+JHoHwSSmdDs2FgBFJ6XTfM80VzHoqY5rKUF6jE+KyOZC2GLaoMpxzXyDgD+LIK
	 JCkqXvPCD3Bmuvtezi/7nvk9kmn7HThvCucwqJEZp1PWUCUY7uBR/fHozxPyJC94ENQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=84GxdgTBPU0DZDxs5PrjEzQ3pS7RLbmIAgCdEFL74IA=;
	b=hLIXdFPFVxixcKcWT0JoT5+11kZYt5ZAvCkZkMH4LCxAoH13zirG9OYm9UXuUoWBvJM+
	 dO5ON6a2ucUv6ZTfBBARe4zsJDYw5AKWystNCeN7S1CYwGcq0jI11yzX8Wlmd8bGsF81S
	 T0S7xmwUnF5g5wFM80g2yzfruQm/kiAOBNmHVMM3g3eIHkY9/GqKE+UiNVLNG5C5sSpeY
	 +5Rvz4c7DnIzGBrO8Lmwt14FaVXWOGSo2N8OkMrZxuPdIf8xdMTAVL2cFPmlKhuk3pMx/
	 kWPPrIoZfriDkg3A//HC+dAVnOh50198QDkbJPT6QLwS6GuKRbQ5CJ8dL3EzYQ79jdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MwXDcc4X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD19D606A320
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 15:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD19D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MwXDcc4X
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9214032a2fdso90051546d6.0
        for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 07:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052317; cv=none;
        d=google.com; s=arc-20260327;
        b=jsAdESqR9MKh4z93+6jpWXYsqK3hZ7qML0SNYE3uBsZQBZwqT3DVClA5iqbr1YE3Oc
         Qs5bu9QnoGqtCKe4TleMJ+668H98h/czqv56JrDYoONaYC2ZTz9TzyesCEtGfeQlIqi4
         ngqt5k6Ku03jLVIvGFazNFjEfbfYoVnaLmiJuV02BUEmASHT5d4DYl8+oJz3s4/zhZZF
         ihjbrKc+bMDxaXurgGhUuQ5mfr60liWreUAaM/0zunk0hDt4g31NtwlD+9HaMX61UlfF
         JJg4yF0Gkj3NzC1XIBoVwZ9WLE3QsFTCM5nVsgXTCW8Usf4Plna2dIG3ZkJoIkGfjpVu
         pmmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=84GxdgTBPU0DZDxs5PrjEzQ3pS7RLbmIAgCdEFL74IA=;
        fh=DSskhL1fmtsJZsPxa+J+mS3u3eHj2xLot5QwOcVNz3o=;
        b=IaXG0k5i4PKSAj2+h+5OTha+M70CEQk/6VZU5P4RqMnzy77iV8NrsByGI4EpGtHzEx
         lcFCBEqVju3epADGdteQpUDkZrKae3MLl9tidOIsFMkj+i+fBW3tDU654tZYGxGL0CNt
         D7zRb9Fr6RntG2ffJ3qb9pXtqEZklllrIzWxU5NhdGFaFkiA2997vx9w7Yam6Y1JZ5A6
         2ycRH8htnKbj0BRFBNCWiG+1nfxpdKvsHwhICUVoQzGvksfzVJX8UKaMZenUUfGfmoBi
         W9l0CbwRDAngQvnsi5i3Tlo/rdIhKlPClaWaOebqvxaju+oAaotXw1J98kdJ84LsWaxC
         407g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052317; x=1796657117; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84GxdgTBPU0DZDxs5PrjEzQ3pS7RLbmIAgCdEFL74IA=;
        b=MwXDcc4XEoBJKKSyYEQ9vjKhU7IaZNsHcNg9x3AQNMmjMc/hud355ismbGfplo+ATu
         xbXXrhTHaP753BZVREGAMghyps+SHjLIt6YGRxiLkLfhIIxa8NJ6mty4iFOuxNs8q2SZ
         +5DaCuLLjmySSa8t9jEW5IzAwFAqqiOXdeIkBUWsAVk2lQGUXlgWG/upFHu+hedRn4Jz
         seRZXegbeRB0oUgF3NvjaAsPzf0N3G27ebIiMaPXAhIiCLwX1kvwVFNzIEeSGjxGa6us
         eK3ZBQMaHe90hAOYEWCp1TWrkxvJ5SJdq+D96vuhQMhir1pgp/O1HScXUGEmvIWum4z3
         Asuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052317; x=1796657117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84GxdgTBPU0DZDxs5PrjEzQ3pS7RLbmIAgCdEFL74IA=;
        b=x/1/oGrWDz36TM7/LE1CcI5/VdihcNMpURf5i6eP2uCv1qSYKi6lmEVqG/RdF8Y5Z1
         Amvas8JObndkdsPm3oRK+hU12K7qfkg2u8k63c8i30Qmz9h+xOgoMY+vrPVdr3lUTBrS
         gdFmQuZeFlvY2Nz+EhFX4HjByAFE5Jc3YQr8o8dQOAlM+qPLyfJKrgNoTGxI1RCBqJUy
         kaoV1lfoQIV5I8w7pDKwKv8AYPXrPMPMg4TAfSHzy2qmSlTRfAt1D5y8TTN3cM3YUdDI
         ljAgBHg9ucsaYb/LLj0pr+OGr/UwPeR8XrpynXdtWDpiqmQFxa8Iu1+SndWYr8YpizLI
         44OQ==
X-Forwarded-Encrypted: i=1; AL+hErGiTOobj83NsJYLpi7jZIYnEpWMI2Nf2OYOE/jwybC/pgtPplmXAtbzTLnYf+2eRZSnGY2iFDM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/rBJzfK1FZNxVIs2XTGu0VKgZLAc485Mkm7RB1PdYgaPeUMEMY
	aouQ7a9TrPQTIjgEj22pBNXVQ4mRRmFKWwI9ZKzPhevh7vqUwBBXY68+gasDUg3IK1hDWdSdP3b
	Xhxsv+hF9uWkivpchGzKAYVeBtAlJEHLfL5i66Vg0
X-Gm-Gg: AZFdTZfG5ameZoU7VpKDevuYQgRGY0CpjVZN7m2EBx4i4mN5mkvU1zjACqLfNtPI9qP
	MMKh396RoUUOzBQP1T78nm9PqXQOVSN1gpL5+CqLT+PMRT5oxKlJYBcwpB6LttDIvE2doxPtaLL
	5M3wU54OfiQot6FyQO595UA8Ht2AL/iPEMAO+5Bu1EXfuKiS0a5F58Oby0kaYjQNQ30tKSV/fEH
	gEy5YrhzZbIQmK7XiTL/avAKnlC3HuYVilrL29UGlYRDR4l4l2vk2jn75UrXKGPNphPXpHBTWwC
	31e8qM6rldPx9jG2a3fkHvVBYZ0EV8vPDeaVsu0T1AlMjOfYwxGgq2crA4zz68tXLW9BBrWTBBa
	EqCkSOSb7FHREpqqj0ClqVNFh/7DgjT5Ee2vHIf+mjwPkwZL1baLxjPtscUknKR1C8gzwNsSU5I
	qiccBBgVhrpVaEE7hSBWww8I0=
X-Received: by 2002:a05:6214:628c:b0:921:1336:761d with SMTP id
 6a1803df08f44-92134b4625dmr480292476d6.51.1796052315480; Mon, 30 Nov 2026
 07:25:15 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b0d8e21.8e3793c5.1bab8b.134e.GAE@google.com>
In-Reply-To: <6b0d8e21.8e3793c5.1bab8b.134e.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Mon, 30 Nov 2026 16:25:04 +0100
X-Gm-Features: Aa3M54rM1YNsAsq91rk9eZxplGTrYI-hJHWght5ljk-Pe7HlLfjB6FGwqEjAi68
Message-ID: <CAJWNTGzVgutjCiTOj46gyMw5Vz5TQ=Xap5ZLY7qGYfsadKYhPg@mail.gmail.com>
Subject: Re: [moderation/CI] Re: unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: syzbot ci <syzbot+cib59c24c82eab0aa1@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Mon, Nov 30, 2026 at 3:54=E2=80=AFPM syzbot ci
<syzbot+cib59c24c82eab0aa1@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v2] unwind: Minimal DWARF CFI unwinding for user and kernel space
> https://lore.kernel.org/all/20261125061523.1540234-1-irogers@google.com
> * [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
> * [RFC PATCH v2 02/30] unwind: Add KUnit tests for Minimal DWARF CFI inte=
rpreter
> * [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI user-space =
unwinding
> * [RFC PATCH v2 04/30] x86: unwind_user: Support Minimal DWARF CFI user u=
nwinding
> * [RFC PATCH v2 05/30] scripts: Add min_eh_frame build-time .eh_frame min=
ifier
> * [RFC PATCH v2 06/30] kbuild: Wire up CONFIG_UNWINDER_DWARF_CFI_MINIFY o=
bject pass
> * [RFC PATCH v2 07/30] objtool/ibt: Ignore .eh_frame relocations during E=
NDBR validation
> * [RFC PATCH v2 08/30] vmlinux.lds.h: Allow architectures to emit custom =
RO_DATA sections
> * [RFC PATCH v2 09/30] efi/libstub: Disable unwind tables in x86 and RISC=
-V EFI stubs
> * [RFC PATCH v2 10/30] tracing: Skip internal ftrace frames under CONFIG_=
UNWINDER_DWARF_CFI
> * [RFC PATCH v2 11/30] x86: Add DWARF CFI annotations to entry, ftrace, f=
rame, and rethook
> * [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
> * [RFC PATCH v2 13/30] lib/Kconfig.debug: Allow LATENCYTOP and fault-inje=
ction filter with DWARF CFI
> * [RFC PATCH v2 14/30] arm64: unwind_user: Support Minimal DWARF CFI and =
FP user unwinding
> * [RFC PATCH v2 15/30] arm64: Add DWARF CFI annotations to entry, ftrace,=
 EFI, BPF, and KASAN
> * [RFC PATCH v2 16/30] arm64/unwind: Add Minimal DWARF CFI kernel unwinde=
r
> * [RFC PATCH v2 17/30] riscv: unwind_user: Support Minimal DWARF CFI and =
FP user unwinding
> * [RFC PATCH v2 18/30] riscv: Add DWARF CFI annotations to entry, ftrace,=
 rethook, and BPF JIT
> * [RFC PATCH v2 19/30] riscv/unwind: Add Minimal DWARF CFI kernel unwinde=
r
> * [RFC PATCH v2 20/30] selftests/perf_events: Add Minimal DWARF CFI defer=
red user unwind test
> * [RFC PATCH v2 21/30] scripts: Add eh_frame_min.py .eh_frame coverage an=
d size analyzer
> * [RFC PATCH v2 22/30] tools headers: Add linux/kmsan-checks.h copy from =
the kernel sources
> * [RFC PATCH v2 23/30] tools headers: Add linux/nospec.h copy from the ke=
rnel sources
> * [RFC PATCH v2 24/30] tools headers: Add linux/unwind_dwarf_cfi.h copy f=
rom the kernel sources
> * [RFC PATCH v2 25/30] tools include: Add linux/uaccess.h stub for usersp=
ace tools
> * [RFC PATCH v2 26/30] tools/unwind: Add standalone libLLVM Minimal DWARF=
 CFI verifier
> * [RFC PATCH v2 27/30] tools/unwind: Add multi-arch symbolic instruction =
lifters for verify_cfi
> * [RFC PATCH v2 28/30] tools/unwind: Add CFG instruction abstract executi=
on oracle to verify_cfi
> * [RFC PATCH v2 29/30] tools/unwind: Add x86-64 ORC cross-check oracle to=
 verify_cfi
> * [RFC PATCH v2 30/30] MAINTAINERS: Add DWARF CFI stack unwinding entry
>
> and found the following issue:
> BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinst=
r
>
> Full report is available here:
> https://ci.syzbot.org/series/21f90faa-adfc-458d-898d-a34f6ecd4fbe
>
> ***
>
> BUG: using __this_cpu_read() in preemptible code in get_stack_info_noinst=
r
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/67a74083-5801-4aec-a6a2-681c945a9=
3bd/config
>
> check_preemption_disabled: 878 callbacks suppressed
> BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-h=
ook/5566
> caller is get_stack_info_noinstr+0x45/0x130
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  get_stack_info_noinstr+0x45/0x130
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  save_stack+0x122/0x230
>  __set_page_owner+0x8d/0x4c0
>  post_alloc_hook+0x1f9/0x250
>  prep_new_page+0x22/0xb0
>  get_page_from_freelist+0x22a1/0x22e0
>  __alloc_frozen_pages_noprof+0x211/0x450
>  alloc_pages_mpol+0x21e/0x390
>  alloc_pages_noprof+0xb1/0x2b0
>  __pud_alloc+0x3a/0x460
>  handle_mm_fault+0x203b/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-=
hook/5566
> caller is in_entry_stack+0x12/0x60
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  in_entry_stack+0x12/0x60
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  save_stack+0x122/0x230
>  __set_page_owner+0x8d/0x4c0
>  post_alloc_hook+0x1f9/0x250
>  prep_new_page+0x22/0xb0
>  get_page_from_freelist+0x22a1/0x22e0
>  __alloc_frozen_pages_noprof+0x211/0x450
>  alloc_pages_mpol+0x21e/0x390
>  alloc_pages_noprof+0xb1/0x2b0
>  __pud_alloc+0x3a/0x460
>  handle_mm_fault+0x203b/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-h=
ook/5566
> caller is get_stack_info_noinstr+0x45/0x130
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  get_stack_info_noinstr+0x45/0x130
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  save_stack+0x122/0x230
>  __set_page_owner+0x8d/0x4c0
>  post_alloc_hook+0x1f9/0x250
>  prep_new_page+0x22/0xb0
>  get_page_from_freelist+0x22a1/0x22e0
>  __alloc_frozen_pages_noprof+0x211/0x450
>  alloc_pages_mpol+0x21e/0x390
>  alloc_pages_noprof+0xb1/0x2b0
>  __pmd_alloc+0x3a/0x630
>  handle_mm_fault+0xe8b/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-=
hook/5566
> caller is in_entry_stack+0x12/0x60
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  in_entry_stack+0x12/0x60
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  save_stack+0x122/0x230
>  __set_page_owner+0x8d/0x4c0
>  post_alloc_hook+0x1f9/0x250
>  prep_new_page+0x22/0xb0
>  get_page_from_freelist+0x22a1/0x22e0
>  __alloc_frozen_pages_noprof+0x211/0x450
>  alloc_pages_mpol+0x21e/0x390
>  alloc_pages_noprof+0xb1/0x2b0
>  __pmd_alloc+0x3a/0x630
>  handle_mm_fault+0xe8b/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-h=
ook/5566
> caller is get_stack_info_noinstr+0x45/0x130
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  get_stack_info_noinstr+0x45/0x130
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  kasan_save_track+0x3f/0x90
>  __kasan_slab_alloc+0x6c/0x80
>  kmem_cache_alloc_noprof+0x2b4/0x600
>  __pmd_alloc+0xc1/0x630
>  handle_mm_fault+0xe8b/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-=
hook/5566
> caller is in_entry_stack+0x12/0x60
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  in_entry_stack+0x12/0x60
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  kasan_save_track+0x3f/0x90
>  __kasan_slab_alloc+0x6c/0x80
>  kmem_cache_alloc_noprof+0x2b4/0x600
>  __pmd_alloc+0xc1/0x630
>  handle_mm_fault+0xe8b/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-h=
ook/5566
> caller is get_stack_info_noinstr+0x45/0x130
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  get_stack_info_noinstr+0x45/0x130
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  kasan_save_track+0x3f/0x90
>  __kasan_slab_alloc+0x6c/0x80
>  kmem_cache_alloc_noprof+0x2b4/0x600
>  __anon_vma_prepare+0xbe/0x4a0
>  do_pte_missing+0x30a2/0x3570
>  handle_mm_fault+0x1807/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-=
hook/5566
> caller is in_entry_stack+0x12/0x60
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  in_entry_stack+0x12/0x60
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  kasan_save_track+0x3f/0x90
>  __kasan_slab_alloc+0x6c/0x80
>  kmem_cache_alloc_noprof+0x2b4/0x600
>  __anon_vma_prepare+0xbe/0x4a0
>  do_pte_missing+0x30a2/0x3570
>  handle_mm_fault+0x1807/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using __this_cpu_read() in preemptible [00000000] code: dhcpcd-run-h=
ook/5566
> caller is get_stack_info_noinstr+0x45/0x130
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  get_stack_info_noinstr+0x45/0x130
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  kasan_save_track+0x3f/0x90
>  __kasan_slab_alloc+0x6c/0x80
>  kmem_cache_alloc_noprof+0x2b4/0x600
>  __anon_vma_prepare+0x109/0x4a0
>  do_pte_missing+0x30a2/0x3570
>  handle_mm_fault+0x1807/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
> BUG: using smp_processor_id() in preemptible [00000000] code: dhcpcd-run-=
hook/5566
> caller is in_entry_stack+0x12/0x60
> CPU: 1 UID: 0 PID: 5566 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PR=
EEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  check_preemption_disabled+0xcd/0xd0
>  in_entry_stack+0x12/0x60
>  get_stack_info+0x3a/0xf0
>  deref_stack_reg+0x5b/0xc0
>  unwind_next_frame+0x3ea/0x5a0
>  arch_stack_walk+0x11b/0x150
>  stack_trace_save+0xa9/0x100
>  kasan_save_track+0x3f/0x90
>  __kasan_slab_alloc+0x6c/0x80
>  kmem_cache_alloc_noprof+0x2b4/0x600
>  __anon_vma_prepare+0x109/0x4a0
>  do_pte_missing+0x30a2/0x3570
>  handle_mm_fault+0x1807/0x2f80
>  do_user_addr_fault+0x7f6/0x1480
>  exc_page_fault+0x6a/0xc0
>  asm_exc_page_fault+0x2b/0x30
> RIP: 0010:rep_stos_alternative+0x40/0x80
> Code: c9 75 f6 e9 82 e0 04 00 48 89 07 48 83 c7 08 83 e9 08 74 ef 83 f9 0=
8 73 ef eb de 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 <48> 89 07 48 89=
 47 08 48 89 47 10 48 89 47 18 48 89 47 20 48 89 47
> RSP: 0018:ffffc900040afa80 EFLAGS: 00010206
> RAX: 0000000000000000 RBX: 000055e35e899018 RCX: 0000000000000ff8
> RDX: 000000000851d6bd RSI: ffffffff8e937422 RDI: 000055e35e899008
> RBP: dffffc0000000000 R08: ffffffff8227b6bf R09: 0000000000000000
> R10: dffffc0000000000 R11: ffffed102e7a0b41 R12: 000055e35e899008
> R13: 0000000000000008 R14: 0000000000000ff8 R15: ffff8881bd4cb918
>  </TASK>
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
> [acme@kernel.org alex@ghiti.fr andrii@kernel.org aou@eecs.berkeley.edu ar=
db@kernel.org ast@kernel.org bp@alien8.de bpf@vger.kernel.org catalin.marin=
as@arm.com daniel@iogearbox.net dave.hansen@linux.intel.com dylanbhatch@goo=
gle.com indu.bhagat@oracle.com irogers@google.com jpoimboe@kernel.org jremu=
s@linux.ibm.com kvmarm@lists.linux.dev linux-arch@vger.kernel.org linux-arm=
-kernel@lists.infradead.org linux-efi@vger.kernel.org linux-kbuild@vger.ker=
nel.org linux-kernel@vger.kernel.org linux-kselftest@vger.kernel.org linux-=
perf-users@vger.kernel.org linux-riscv@lists.infradead.org linux-trace-kern=
el@vger.kernel.org llvm@lists.linux.dev mark.rutland@arm.com maz@kernel.org=
 mhiramat@kernel.org mingo@redhat.com namhyung@kernel.org nathan@kernel.org=
 nsc@kernel.org ojeda@kernel.org oupton@kernel.org palmer@dabbelt.com peter=
z@infradead.org pjw@kernel.org rostedt@goodmis.org rust-for-linux@vger.kern=
el.org shuah@kernel.org tglx@kernel.org will@kernel.org wnliu@google.com x8=
6@kernel.org]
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
-upstream-moderation/6b0d8e21.8e3793c5.1bab8b.134e.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
