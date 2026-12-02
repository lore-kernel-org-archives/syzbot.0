Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206919;
	b=ikgzBmf2W0k+qUz26nbHaOPtZIPfdMJTRBj6D8xx1E7hIrVGlYDWRAKCE2fp2KPgmg1P
	 z/6UHFDJQmaNbZYd0Jnw2WZKyy1ELY8DQCDYzUb/e4b0+RVwaF8Zaq7fN6L2uqofwDDot
	 vae2O4tgTJfOx1dMslEL+ponRp/l0TOTWWTV2zByfXd+HC1SWs7sAf3IUZY8tWhBlFn0I
	 DAtGps7AhsKlT+lepEo11lj9oYM8zkhxYcAakjHoqnfq3iNbfYRG6RbDI9wsBSeDiIkFt
	 ekUni9Y+jOoD9esU6e4zDvJJM8w14W/ImJCTwKFdHs/bqVNTsNMrvwTPJFV+XBPzdDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YL1QYY4ZKQmx2gvf3fJMlVNb9162mvxGQ+L1hZdudoM=;
	b=TbkQ/OMK+TdPX6jdRRz2JuWaDG/+R34LAn9enG3hFA7eGxra0IQ3ZPgDTFlnyCp6WY60
	 e89iBSGae2UvADU8RsMyzfYCM6J6CNoI/2f82Q6j02xFqmzHq2lTqHzTO+5A3dHwiIb8A
	 YwRJlYeGyrIPERhvsKAZPJnlIvu54PIl58N5ntwj7Xom2aJSRg3C5KYLoxhS8EXxosV51
	 qqytOlE2mMw7LRKAcZ6QUoJ3dJxYfda92wOiP8uHDC0DoYiRdYcjm9gkOKeUasC43lSkH
	 T99IAI5uYHtHLLF6yFqGHC48TbxSGf1TinuYmRh0/w/+mK3Kaf1SFiRInPFtSI0PORQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cZaCElQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CA8606A31A
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 10:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cZaCElQI
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921318b2eb8so160096816d6.1
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 02:21:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206918; cv=none;
        d=google.com; s=arc-20260327;
        b=YFbrtRSq/CzOV68008h4r0BtZkX8nWizhPvmbviFVmjfcjQkmNxuQx4u7uMGUD0NpK
         tzpp2h5TXqx2EVXr4zr/2lweLbN1GAHr9QtYJ0CStrI3cKO8A+7FfvRM1hOu6qi1j8T3
         hq53HKA9ZubX4wgVv8JqHrtbVdohlb80EYgeYF7oq041/MI3K67DTo6aOdeUoYaeK7AY
         N/ymKmeZNVVUDaRFSYM0v2QB02IoOYw+FyVmiPpl6tv95Drm+/bNWTbc4t2qz+YF019/
         zWoVwFMzznuqAQWwoFpBHg6deMHMd/FDADpXteGzK9yS5sTDSIQ4EXX0YbvJWXjDURFz
         8RZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YL1QYY4ZKQmx2gvf3fJMlVNb9162mvxGQ+L1hZdudoM=;
        fh=4SC0vz59n946InsMNJyafj/iezUrDgbRz0ucutRgHcE=;
        b=n9fvlm1XjdWsEcZnDyZ1Ema2LA0leZcDe85oJwUIHzvy5+l8kX/JhH64lso0ScoYCS
         8QIclekAlj/p/Bi3xBW8vNDZSeew7pU3WJK/aGbhdbD3PX56VpHlapeLS81fEv+2Rznl
         Q+ex/oE6nTGqdzz4SnCYgs4GXcdxuMV1em9ZkOVLxRF6PuCiY8iZ+Bf/gaOw1QUTIEXA
         Ah0C/1KLHGrGsPwwSXuN1Nw8T+SEfhJuUqAhQxKB2b3Y7vxWX4SwSmX6nuKYpBX2rikc
         FwbxDVWbw/d6MbT6mq2BXrdvbtu5FueUVA1cyIVfNXZyIkXFjZlIbFjxbN/rAaH+FbQ7
         pp5A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796206918; x=1796811718; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YL1QYY4ZKQmx2gvf3fJMlVNb9162mvxGQ+L1hZdudoM=;
        b=cZaCElQI1hfw6z9snRSfIzLqR88tgqax3GOAvc7w/rcSXEuHKijwzO+teUdPDbkrZ5
         pgdZes1ULndA9p1q5VTEpBmcqmYn1ZmCo8jYJoJWpypEAjSIdyZ4NmgNWK8Aj4lm6fb4
         9bGbfISMzEhYcCM0K7PoI42inPTf8hKIiorAmrh+TuThqRud/kasjme7kUJ7E2e+9TUK
         nkTOrtGvbQ1iODEASsf1nlwk+C1kizjmsE8jDNjpwm6lQDAaKlt5uT1XN1qfxHkUZf6B
         2od+ADW+jbI7GlRREcpxOc+yVp+CVWgo6wH7StRsjFI4ee9XjvvbA4hD2Xo3JXho5jXS
         tbsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206918; x=1796811718;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YL1QYY4ZKQmx2gvf3fJMlVNb9162mvxGQ+L1hZdudoM=;
        b=keGOgjmFCMOSQAq6vK7n0mmv4xnzUa7jGknbO+ScxIllICpzruoqhgSnoR1OZONj5M
         wfzksBbgB8peB5Z7G+07IFOYnzMintwAA4vn+bDNPz+jRAHsL74Zv+7GinVHtLoNhG3P
         X/6GqD3RmGsltT7WWwmK6DX3vjpTz5RY7IWzSAfL4JjlQLI8suxnHypI8ayQznTQi7SE
         OSk6EibC97eBTamhNqC0RD/zAHFaZ6Z5IS44M/zBV7+ahWBPP9enEdut2KZ725IieXSQ
         xs1RWVTACqEOxgqV6LMIAHpx8SJ2n928G3ez8kyW/osjklLRU7LMROYHDxSfn1nZYSUr
         viGA==
X-Forwarded-Encrypted: i=1; AL+hErHSrOvRoPlVPPHgh0Z+rrdG6cN4Neyf9s0DT4n2m3FHLVYDLTDXhVEilVHczsAb25VIvU6Kzck=@lists.linux.dev
X-Gm-Message-State: APuU4Z+I1ZVLOsMbFoPMf/CdvCZdCR+1KhTfw/N8hYgbKixRpkxX+DLP
	Y6A7F31Ja2l1sr3det5L80yXXezFTQ8FUqlmPvGxFe0eJbEeb/E715YHb0QT9G+GsHE1dwWJWNl
	uFJLgjBjt3LlfHcIATd62fau2aB0a2CYFmiLXCsJP
X-Gm-Gg: AZFdTZfQZQX1RyUCEkG2q+y1x7ijMMuYIC7XrxTAxNGCIeHPfL2hE+ZR3CFGcx6UdMc
	K8i9sZWMkW2jvj6lg7gsAgjsFLSnZ8hhIJz8YReQclQ0kQmU1el2LIzbOOPgWiH9SKBQ3jHZTIE
	noPY946Z08jrlWQ7LEpKwIIkQ4BMC81J/ot5YrxaQMxfIDX/w+kUigCbk+vCXVo8T3zt0ENO7e6
	k40l08w7EC5p9xWtD2aVdC+v7ItVkYzCRzDWeViO3RIhMsmuqtUmjVanHzldjF63qhxOiUIeUJ1
	wN/UZfsdTJ4xLT/Aht/wwNh1/28qeC/EEuT06Bxqja3Igrh3ETL3gjuh4eLvR6V3Iadd6lyHVJt
	cFGzXgG+HbGRQEpQLAEIl7RiRyT7wkzQ94QUsoo+MZRBMU47nKOrhBCRNyMKHL4le1/Z/RlUl90
	SXbOXWZXKSSXMgBvI1b4kZj2M=
X-Received: by 2002:a05:6214:e8f:b0:921:1523:527a with SMTP id
 6a1803df08f44-92134a8efe4mr703483116d6.39.1796206917478; Wed, 02 Dec 2026
 02:21:57 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b0f73ad.8e3793c5.1bab8b.1365.GAE@google.com>
In-Reply-To: <6b0f73ad.8e3793c5.1bab8b.1365.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Wed, 2 Dec 2026 11:21:45 +0100
X-Gm-Features: Aa3M54rFB2vRXxyFC8cf4f-fzURj73hLeYAWPJJx23n9CBsZruDIXiW6FmTTzqg
Message-ID: <CAJWNTGxzyGiK1TFGTt4pfp-AG7jZ8rJdOTsdULdA6fC9+5MBDg@mail.gmail.com>
Subject: Re: [moderation/CI] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci1698f4d2209bc14c@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Wed, Dec 2, 2026 at 2:26=E2=80=AFAM syzbot ci
<syzbot+ci1698f4d2209bc14c@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v11] ntfs: trim the sizes after a short write
> https://lore.kernel.org/all/20261126015731.3254689-1-zhanxusheng1024@gmai=
l.com
> * [PATCH v11] ntfs: trim the sizes after a short write
>
> and found the following issue:
> WARNING in iomap_iter
>
> Full report is available here:
> https://ci.syzbot.org/series/9c5fb049-3646-4d3b-8f57-43553c5c1bb0
>
> ***
>
> WARNING in iomap_iter
>
> tree:      torvalds
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torva=
lds/linux
> base:      19cc08c1a6a650f8e54c0461ff198be6448f425d
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/c617b8a1-6f04-404b-85b6-53eb0e161=
813/config
> syz repro: https://ci.syzbot.org/findings/5863f4a6-1cfa-469e-8697-d53ff6f=
daaa3/syz_repro
>
> ------------[ cut here ]------------
> iter->iomap.offset + iter->iomap.length <=3D iter->pos
> WARNING: fs/iomap/iter.c:39 at iomap_iter_done fs/iomap/iter.c:39 [inline=
], CPU#1: syz.1.18/5890
> WARNING: fs/iomap/iter.c:39 at iomap_iter+0x541/0xa80 fs/iomap/iter.c:125=
, CPU#1: syz.1.18/5890
> Modules linked in:
> CPU: 1 UID: 0 PID: 5890 Comm: syz.1.18 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:iomap_iter_done fs/iomap/iter.c:39 [inline]
> RIP: 0010:iomap_iter+0x541/0xa80 fs/iomap/iter.c:125
> Code: 0f 0b 90 e9 3b fb ff ff e8 1c 2c 4f ff 90 0f 0b 90 e9 30 fc ff ff e=
8 0e 2c 4f ff 90 0f 0b 90 e9 61 fc ff ff e8 00 2c 4f ff 90 <0f> 0b 90 e9 c9=
 fc ff ff e8 f2 2b 4f ff 90 0f 0b 90 e9 fb fc ff ff
> RSP: 0018:ffffc90003e7efd8 EFLAGS: 00010293
> RAX: ffffffff827a33b0 RBX: ffffc90003e7f0c8 RCX: ffff88816a550000
> RDX: 0000000000000000 RSI: 0000000000390000 RDI: 000000000013e000
> RBP: 000000000013e000 R08: ffff8881a84e908f R09: 1ffff1103509d211
> R10: dffffc0000000000 R11: ffffed103509d212 R12: 1ffff920007cfe1f
> R13: 1ffff920007cfe19 R14: ffffc90003e7f0c0 R15: 0000000000390000
> FS:  00007f8c116016c0(0000) GS:ffff8882a77ed000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007f5d4f7c8440 CR3: 0000000110226000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  iomap_readahead+0x3e9/0xf20 fs/iomap/buffered-io.c:751
>  ntfs_readahead+0x202/0x270 fs/ntfs/aops.c:251
>  read_pages+0x193/0x5a0 mm/readahead.c:174
>  page_cache_ra_unbounded+0x754/0x9d0 mm/readahead.c:315
>  do_page_cache_ra mm/readahead.c:348 [inline]
>  page_cache_ra_order+0xb47/0xee0 mm/readahead.c:558
>  do_async_mmap_readahead mm/filemap.c:3507 [inline]
>  filemap_fault+0x606/0x12c0 mm/filemap.c:3606
>  __do_fault+0x138/0x2a0 mm/memory.c:5693
>  do_cow_fault mm/memory.c:6174 [inline]
>  do_fault mm/memory.c:6280 [inline]
>  do_pte_missing+0xfc9/0x3570 mm/memory.c:4800
>  handle_pte_fault mm/memory.c:6697 [inline]
>  __handle_mm_fault mm/memory.c:6849 [inline]
>  handle_mm_fault+0x1807/0x2f80 mm/memory.c:7016
>  faultin_page mm/gup.c:1140 [inline]
>  __get_user_pages+0x102b/0x1e90 mm/gup.c:1442
>  populate_vma_page_range+0x311/0x3f0 mm/gup.c:1878
>  __mm_populate+0x25f/0x390 mm/gup.c:1981
>  mm_populate include/linux/mm.h:4513 [inline]
>  vm_mmap_pgoff+0x36e/0x520 mm/util.c:586
>  ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f8c107a9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f8c11601028 EFLAGS: 00000246 ORIG_RAX: 0000000000000009
> RAX: ffffffffffffffda RBX: 00007f8c10a35fa0 RCX: 00007f8c107a9b59
> RDX: 000000000000000b RSI: 0000000000b36000 RDI: 0000200000000000
> RBP: 00007f8c1083a18b R08: 0000000000000005 R09: 0000000000000000
> R10: 0000000000022852 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f8c10a36038 R14: 00007f8c10a35fa0 R15: 00007ffd0fb14638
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
> [ernest.borowski.git@proton.me hyc.lee@gmail.com linkinjeon@kernel.org li=
nux-kernel@vger.kernel.org liubaolin12138@163.com ntfs@lists.linux.dev stab=
le@vger.kernel.org zhanxusheng1024@gmail.com zhanxusheng@xiaomi.com]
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
-upstream-moderation/6b0f73ad.8e3793c5.1bab8b.1365.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
